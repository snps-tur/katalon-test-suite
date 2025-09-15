# Base image
FROM ubuntu:20.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget unzip xvfb libgconf-2-4 libnss3 libxss1 libasound2 libatk1.0-0 libatk-bridge2.0-0 libgtk-3-0 openjdk-11-jdk curl

# Set environment variables
ENV KATALON_VERSION=10.3.1
ENV KATALON_API_KEY=e5eb35a4-143e-416e-ae7d-ad28c1e2daf1

# Download and extract Katalon Studio Engine
RUN wget https://download.katalon.com/${KATALON_VERSION}/Katalon_Studio_Engine_Linux_${KATALON_VERSION}.tar.gz -O katalon.tar.gz \
    && mkdir /katalon \
    && tar -xvzf katalon.tar.gz -C /katalon

# Copy your Katalon project into the container
COPY . /katalon/project

# Set working directory
WORKDIR /katalon

# Run the test suite
CMD xvfb-run /katalon/Katalon_Studio_Engine_Linux_${KATALON_VERSION}/katalonc \
    -noSplash \
    -runMode=console \
    -projectPath="/katalon/project/My First Web UI Project.prj" \
    -retry=0 \
    -testSuitePath="Test Suites/Demo Test Suite" \
    -browserType="Chrome (headless)" \
    -executionProfile="default" \
    -apiKey=$KATALON_API_KEY \
    --config -proxy.auth.option=NO_PROXY \
    -proxy.system.option=NO_PROXY \
    -proxy.system.applyToDesiredCapabilities=true \
    -webui.autoUpdateDrivers=true

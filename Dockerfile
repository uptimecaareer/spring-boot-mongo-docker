FROM eclipse-temurin:21-jre-alpine

ENV PROJECT_HOME=/opt/app
RUN mkdir -p $PROJECT_HOME

COPY target/spring-boot-mongo-1.0.jar $PROJECT_HOME/spring-boot-mongo.jar

WORKDIR $PROJECT_HOME
EXPOSE 8080
CMD ["java", "-jar", "./spring-boot-mongo.jar"]

# FROM openjdk:java-21

# # Required for starting application up.
# RUN apk update && apk add /bin/sh

# RUN mkdir -p /opt/app
# ENV PROJECT_HOME /opt/app

# COPY target/spring-boot-mongo-1.0.jar $PROJECT_HOME/spring-boot-mongo.jar

# WORKDIR $PROJECT_HOME
# EXPOSE 8080
# CMD ["java" ,"-jar","./spring-boot-mongo.jar"]


FROM eclipse-temurin:21-jre
WORKDIR /app
RUN useradd --system --uid 10001 appuser
RUN pwd
RUN ls
COPY target/*.jar app.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar", "app.jar"]

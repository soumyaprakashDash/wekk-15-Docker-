FROM node:20 // Use the official Node.js 20 image as the base image

WORKDIR /app // Set the working directory inside the container

COPY . . // COPY the entire project files into the container

RUN npm install // Install project dependencies

RUN npm run build // Build the project

RUN npx prisma generate // Generate Prisma client

EXPOSE 3000 // Expose port 3000 for the application

CMD ["node", "dist/index.js"] // Command to run the application
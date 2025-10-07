ARG NODE_VERSION=22.20.0

FROM node:${NODE_VERSION}-alpine 

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm install

COPY . .

EXPOSE 3000

RUN npm run build

CMD [ "npm", "run", "start" ]

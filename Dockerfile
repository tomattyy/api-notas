# STAGE 1 - Dependências
FROM node:24-alpine AS dependencies

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

# STAGE 2 - Produção
FROM node:24-alpine

WORKDIR /app

ENV NODE_ENV=production

COPY --from=dependencies /app/node_modules ./node_modules
COPY . .

USER node

EXPOSE 3000

CMD ["npm", "start", "index.js"]
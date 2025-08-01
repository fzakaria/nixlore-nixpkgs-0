From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homarr: init at 1.31.0
Date: Fri, 01 Aug 2025 22:46:40 +0000
Message-ID: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
In-Reply-To: <430235@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235/commits/714bda6a2b3719096c6777903d2a0c1aeb730ffa
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...eplace-remote-google-font-with-local.patch |  35 ++++
 ...ariable-ports-for-web-and-websockets.patch | 105 ++++++++++
 .../homarr/0003-redis-allow-custom-db.patch   |  36 ++++
 .../0004-nodejs-relax-dep-to-22.17.patch      |  33 ++++
 pkgs/by-name/ho/homarr/package.nix            | 186 ++++++++++++++++++
 5 files changed, 395 insertions(+)
 create mode 100644 pkgs/by-name/ho/homarr/0001-font-replace-remote-google-font-with-local.patch
 create mode 100644 pkgs/by-name/ho/homarr/0002-ports-allow-variable-ports-for-web-and-websockets.patch
 create mode 100644 pkgs/by-name/ho/homarr/0003-redis-allow-custom-db.patch
 create mode 100644 pkgs/by-name/ho/homarr/0004-nodejs-relax-dep-to-22.17.patch
 create mode 100644 pkgs/by-name/ho/homarr/package.nix

diff --git a/pkgs/by-name/ho/homarr/0001-font-replace-remote-google-font-with-local.patch b/pkgs/by-name/ho/homarr/0001-font-replace-remote-google-font-with-local.patch
new file mode 100644
index 000000000000..47d3de1f4d5f
--- /dev/null
+++ b/pkgs/by-name/ho/homarr/0001-font-replace-remote-google-font-with-local.patch
@@ -0,0 +1,35 @@
+From 389deca03ef429a0624e38549f9c536c30bb6c1c Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <821688+tebriel@users.noreply.github.com>
+Date: Fri, 1 Aug 2025 16:34:43 -0400
+Subject: [PATCH] font: replace remote google font with local
+
+---
+ apps/nextjs/src/app/[locale]/layout.tsx | 7 ++-----
+ 1 file changed, 2 insertions(+), 5 deletions(-)
+
+diff --git a/apps/nextjs/src/app/[locale]/layout.tsx b/apps/nextjs/src/app/[locale]/layout.tsx
+index afb773f7..e6be37a7 100644
+--- a/apps/nextjs/src/app/[locale]/layout.tsx
++++ b/apps/nextjs/src/app/[locale]/layout.tsx
+@@ -1,5 +1,5 @@
+ import type { Metadata, Viewport } from "next";
+-import { Inter } from "next/font/google";
++import localFont from "next/font/local";
+ 
+ import "@homarr/notifications/styles.css";
+ import "@homarr/spotlight/styles.css";
+@@ -32,10 +32,7 @@ import { AuthProvider } from "./_client-providers/session";
+ import { TRPCReactProvider } from "./_client-providers/trpc";
+ import { composeWrappers } from "./compose";
+ 
+-const fontSans = Inter({
+-  subsets: ["latin"],
+-  variable: "--font-sans",
+-});
++const fontSans = localFont({ src: '../Inter.ttf' });
+ 
+ // eslint-disable-next-line no-restricted-syntax
+ export const generateMetadata = async (): Promise<Metadata> => ({
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/ho/homarr/0002-ports-allow-variable-ports-for-web-and-websockets.patch b/pkgs/by-name/ho/homarr/0002-ports-allow-variable-ports-for-web-and-websockets.patch
new file mode 100644
index 000000000000..961ccf0e6113
--- /dev/null
+++ b/pkgs/by-name/ho/homarr/0002-ports-allow-variable-ports-for-web-and-websockets.patch
@@ -0,0 +1,105 @@
+From 3d24f4cf46b72d8bd57e36d57d5dae9744410088 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <821688+tebriel@users.noreply.github.com>
+Date: Fri, 1 Aug 2025 23:28:13 -0400
+Subject: [PATCH] ports: allow variable ports for web and websockets
+
+---
+ apps/nextjs/src/app/[locale]/_client-providers/trpc.tsx | 4 +++-
+ apps/nextjs/src/app/[locale]/manage/about/page.tsx      | 4 +++-
+ apps/websocket/src/main.ts                              | 6 ++++--
+ packages/api/src/shared.ts                              | 4 +++-
+ 4 files changed, 13 insertions(+), 5 deletions(-)
+
+diff --git a/apps/nextjs/src/app/[locale]/_client-providers/trpc.tsx b/apps/nextjs/src/app/[locale]/_client-providers/trpc.tsx
+index 0e36cb4a..1c02db0d 100644
+--- a/apps/nextjs/src/app/[locale]/_client-providers/trpc.tsx
++++ b/apps/nextjs/src/app/[locale]/_client-providers/trpc.tsx
+@@ -22,6 +22,8 @@ import { clientApi } from "@homarr/api/client";
+ import { createHeadersCallbackForSource, getTrpcUrl } from "@homarr/api/shared";
+ import { env } from "@homarr/common/env";
+ 
++const WEBSOCKET_PORT = process.env.WEBSOCKET_PORT ?? 3001;
++
+ const getWebSocketProtocol = () => {
+   // window is not defined on server side
+   if (typeof window === "undefined") {
+@@ -32,7 +34,7 @@ const getWebSocketProtocol = () => {
+ };
+ 
+ const constructWebsocketUrl = () => {
+-  const fallback = `${getWebSocketProtocol()}://localhost:3001/websockets`;
++  const fallback = `${getWebSocketProtocol()}://localhost:${WEBSOCKET_PORT}/websockets`;
+   if (typeof window === "undefined") {
+     return fallback;
+   }
+diff --git a/apps/nextjs/src/app/[locale]/manage/about/page.tsx b/apps/nextjs/src/app/[locale]/manage/about/page.tsx
+index ece27553..04513269 100644
+--- a/apps/nextjs/src/app/[locale]/manage/about/page.tsx
++++ b/apps/nextjs/src/app/[locale]/manage/about/page.tsx
+@@ -29,6 +29,8 @@ import type githubContributorsJson from "../../../../../../../static-data/contri
+ import type crowdinContributorsJson from "../../../../../../../static-data/translators.json";
+ import classes from "./about.module.css";
+ 
++const WEB_PORT = process.env.WEB_PORT ?? 3000;
++
+ export async function generateMetadata() {
+   const t = await getScopedI18n("management");
+ 
+@@ -39,7 +41,7 @@ export async function generateMetadata() {
+ 
+ const getHostAsync = async () => {
+   if (process.env.HOSTNAME) {
+-    return `${process.env.HOSTNAME}:3000`;
++    return `${process.env.HOSTNAME}:${WEB_PORT}`;
+   }
+ 
+   return (await headers()).get("host");
+diff --git a/apps/websocket/src/main.ts b/apps/websocket/src/main.ts
+index f819c3df..db5bd6e6 100644
+--- a/apps/websocket/src/main.ts
++++ b/apps/websocket/src/main.ts
+@@ -7,8 +7,10 @@ import { parseCookies } from "@homarr/common";
+ import { db } from "@homarr/db";
+ import { logger } from "@homarr/log";
+ 
++const WEBSOCKET_PORT = process.env.WEBSOCKET_PORT ?? 3001;
++
+ const wss = new WebSocketServer({
+-  port: 3001,
++  port: WEBSOCKET_PORT,
+ });
+ const handler = applyWSSHandler({
+   wss,
+@@ -55,7 +57,7 @@ wss.on("connection", (websocket, incomingMessage) => {
+     logger.info(`➖ Connection (${wss.clients.size}) ${code} ${reason.toString()}`);
+   });
+ });
+-logger.info("✅ WebSocket Server listening on ws://localhost:3001");
++logger.info(`✅ WebSocket Server listening on ws://localhost:${WEBSOCKET_PORT}`);
+ 
+ process.on("SIGTERM", () => {
+   logger.info("SIGTERM");
+diff --git a/packages/api/src/shared.ts b/packages/api/src/shared.ts
+index 4ef9b7a4..a81fa84f 100644
+--- a/packages/api/src/shared.ts
++++ b/packages/api/src/shared.ts
+@@ -1,5 +1,7 @@
+ import { defaultShouldDehydrateQuery, QueryClient } from "@tanstack/react-query";
+ 
++const WEB_PORT = process.env.WEB_PORT ?? 3000;
++
+ /**
+  * Creates a headers callback for a given source
+  * It will set the x-trpc-source header and cookies if needed
+@@ -41,7 +43,7 @@ async function importCookiesAsync() {
+ 
+ function getBaseUrl() {
+   if (typeof window !== "undefined") return window.location.origin;
+-  return `http://${process.env.HOSTNAME ?? "localhost"}:3000`;
++  return `http://${process.env.HOSTNAME ?? "localhost"}:${WEB_PORT}`;
+ }
+ 
+ export const trpcPath = "/api/trpc";
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/ho/homarr/0003-redis-allow-custom-db.patch b/pkgs/by-name/ho/homarr/0003-redis-allow-custom-db.patch
new file mode 100644
index 000000000000..81026946f66c
--- /dev/null
+++ b/pkgs/by-name/ho/homarr/0003-redis-allow-custom-db.patch
@@ -0,0 +1,36 @@
+From f9969f5dba240ac2abefcd62a2285c6286a6b0d1 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <821688+tebriel@users.noreply.github.com>
+Date: Fri, 1 Aug 2025 23:54:08 -0400
+Subject: [PATCH] redis: allow custom db
+
+---
+ packages/core/src/infrastructure/redis/client.ts | 1 +
+ packages/core/src/infrastructure/redis/env.ts    | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/packages/core/src/infrastructure/redis/client.ts b/packages/core/src/infrastructure/redis/client.ts
+index e35ee922..5678b1c1 100644
+--- a/packages/core/src/infrastructure/redis/client.ts
++++ b/packages/core/src/infrastructure/redis/client.ts
+@@ -22,5 +22,6 @@ export const createRedisClient = () =>
+           : undefined,
+         username: redisEnv.USERNAME,
+         password: redisEnv.PASSWORD,
++        db: redisEnv.DB,
+       })
+     : new Redis(defaultRedisOptions);
+diff --git a/packages/core/src/infrastructure/redis/env.ts b/packages/core/src/infrastructure/redis/env.ts
+index f54ec128..899ce301 100644
+--- a/packages/core/src/infrastructure/redis/env.ts
++++ b/packages/core/src/infrastructure/redis/env.ts
+@@ -12,6 +12,7 @@ export const redisEnv = createEnv({
+     TLS_CA: z.string().optional(),
+     USERNAME: z.string().optional(),
+     PASSWORD: z.string().optional(),
++    DB: z.coerce.number().default(0).optional(),
+   },
+   runtimeEnv: runtimeEnvWithPrefix("REDIS_"),
+ });
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/ho/homarr/0004-nodejs-relax-dep-to-22.17.patch b/pkgs/by-name/ho/homarr/0004-nodejs-relax-dep-to-22.17.patch
new file mode 100644
index 000000000000..3d94dbf066e9
--- /dev/null
+++ b/pkgs/by-name/ho/homarr/0004-nodejs-relax-dep-to-22.17.patch
@@ -0,0 +1,33 @@
+From 90582ef0bb220088ed46ee5325e14f9c05fa6341 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <821688+tebriel@users.noreply.github.com>
+Date: Sun, 3 Aug 2025 13:29:44 -0400
+Subject: [PATCH] nodejs: relax dep to 22.17
+
+---
+ .nvmrc       | 2 +-
+ package.json | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/.nvmrc b/.nvmrc
+index 91d5f6ff..fc37597b 100644
+--- a/.nvmrc
++++ b/.nvmrc
+@@ -1 +1 @@
+-22.18.0
++22.17.0
+diff --git a/package.json b/package.json
+index 44b0ce7d..2110f9fc 100644
+--- a/package.json
++++ b/package.json
+@@ -56,7 +56,7 @@
+   },
+   "packageManager": "pnpm@10.14.0",
+   "engines": {
+-    "node": ">=22.18.0"
++    "node": ">=22.17.0"
+   },
+   "pnpm": {
+     "onlyBuiltDependencies": [
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
new file mode 100644
index 000000000000..eb337d3ca656
--- /dev/null
+++ b/pkgs/by-name/ho/homarr/package.nix
@@ -0,0 +1,186 @@
+{
+  bash,
+  dotenv-cli,
+  coreutils,
+  lib,
+  installShellFiles,
+  fetchFromGitHub,
+  makeWrapper,
+  inter,
+  nodejs,
+  pnpm_10,
+  python3,
+  node-gyp,
+  removeReferencesTo,
+  replaceVars,
+  srcOnly,
+  stdenv,
+}:
+let
+  pnpm = pnpm_10;
+  nodeSources = srcOnly nodejs;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "homarr";
+  version = "1.31.0";
+
+  src = fetchFromGitHub {
+    owner = "homarr-labs";
+    repo = "homarr";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-0pdZHTmubcsZivHrH31MVRSEJH6rM0846qmpqwC1dGM=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 1;
+    pnpmInstallFlags = [
+      "--recursive"
+    ];
+    hash = "sha256-Il5W2iz78k6DKeNvIjLKIczWJARxdV4ic9wLAYJXbqM=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpm.configHook
+    python3
+    node-gyp
+  ];
+
+  propagatedBuildInputs = [
+    pnpm
+    nodejs
+  ];
+
+  patches = [
+    # nextjs tries to download google fonts from the internet during buildPhase and fails in Nix sandbox.
+    # We patch the code to expect a local font from src/app/Inter.ttf that we load from Nixpkgs in preBuild phase.
+    ./0001-font-replace-remote-google-font-with-local.patch
+    ./0002-ports-allow-variable-ports-for-web-and-websockets.patch
+    ./0003-redis-allow-custom-db.patch
+    ./0004-nodejs-relax-dep-to-22.17.patch
+  ];
+
+  # Adjust buildNpmPackage phases with nextjs quirk workarounds.
+  # These are adapted from
+  # https://github.com/NixOS/nixpkgs/blob/485125d667747f971cfcd1a1cfb4b2213a700c79/pkgs/servers/homepage-dashboard/default.nix
+  #######################3
+  preBuild =
+    # bash
+    ''
+      export npm_config_nodedir="${nodeSources}"
+      for f in $(find -path '*/node_modules/better-sqlite3' -type d); do
+        (cd "$f" && (
+        npm run build-release --offline --nodedir="${nodeSources}"
+        find build -type f -exec \
+          ${lib.getExe removeReferencesTo} \
+          -t "${nodeSources}" {} \;
+        ))
+      done
+
+      # Replace the googleapis.com Inter font with a local copy from nixpkgs
+      install -m444 -D "${inter}/share/fonts/truetype/InterVariable.ttf" apps/nextjs/src/app/Inter.ttf
+    '';
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m444 -D  node_modules/better-sqlite3/build/Release/better_sqlite3.node $out/lib/build/better_sqlite3.node
+
+    cp -r apps node_modules package.json packages scripts static-data tooling turbo turbo.json $out/lib
+
+    cp -r apps/nextjs/.next/standalone $out/lib/nextjs
+    cp -r apps/nextjs/.next/static $out/lib/nextjs/apps/nextjs/.next/
+    cp -r apps/nextjs/public $out/lib/nextjs/apps/nextjs/
+
+    # any call to with-env will fail without .env present
+    touch $out/lib/.env
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${lib.getExe bash} $out/bin/homarr-shell \
+      --set PATH ${
+        lib.makeBinPath [
+          pnpm
+          nodejs
+          dotenv-cli
+          coreutils
+          bash
+        ]
+      } \
+      --chdir "$out/lib" \
+      --set "NODE_ENV" "production" \
+      --set "NO_LOGFILES" "true"
+
+    makeWrapper ${lib.getExe pnpm} $out/bin/homarr-migrate \
+      --set PATH ${
+        lib.makeBinPath [
+          pnpm
+          nodejs
+          dotenv-cli
+          coreutils
+          bash
+        ]
+      } \
+      --chdir "$out/lib" \
+      --add-flags "run db:migration:sqlite:run"
+
+    makeWrapper ${lib.getExe pnpm} $out/bin/homarr-tasks \
+      --set PATH ${
+        lib.makeBinPath [
+          pnpm
+          nodejs
+        ]
+      } \
+      --chdir "$out/lib" \
+      --add-flags "node apps/tasks/tasks.cjs"
+
+    makeWrapper ${lib.getExe pnpm} $out/bin/homarr-wss \
+      --set PATH ${
+        lib.makeBinPath [
+          pnpm
+          nodejs
+          dotenv-cli
+          coreutils
+          bash
+        ]
+      } \
+      --chdir "$out/lib" \
+      --add-flags "node apps/websocket/wssServer.cjs"
+
+    makeWrapper ${lib.getExe pnpm} $out/bin/homarr-nextjs \
+      --set PATH ${
+        lib.makeBinPath [
+          pnpm
+          nodejs
+          dotenv-cli
+          coreutils
+          bash
+        ]
+      } \
+      --chdir "$out/lib/nextjs" \
+      --add-flags "node apps/nextjs/server.js"
+  '';
+
+  meta = {
+    description = "Modern and easy to use dashboard for your server";
+    longDescription = ''
+      14+ integrations. 10K+ icons built in. Authentication out of the box. No YAML, drag and drop configuration.
+    '';
+    homepage = "https://homarr.dev";
+    changelog = "https://github.com/ajnart/homarr/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tebriel ];
+    mainProgram = "homarr";
+    platforms = lib.platforms.all;
+  };
+})

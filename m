From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] send: 3.4.27 -> 3.5.0
Date: Mon, 02 Nov 2026 07:43:23 +0000
Message-ID: <582123.patch.a65793c32f50@nixpkgs.nixlore.dev>
In-Reply-To: <582123@nixpkgs.nixlore.dev>
References: <582123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582123/commits/a65793c32f50845e9cc1b3195a74d74e4120d177
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nnycoates-express-ws-drop-esm-loader.patch | 130 ------------------
 pkgs/by-name/se/send/package.nix              |  70 +++++++---
 2 files changed, 51 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/by-name/se/send/dannycoates-express-ws-drop-esm-loader.patch

diff --git a/pkgs/by-name/se/send/dannycoates-express-ws-drop-esm-loader.patch b/pkgs/by-name/se/send/dannycoates-express-ws-drop-esm-loader.patch
deleted file mode 100644
index 2992fa59b581..000000000000
--- a/pkgs/by-name/se/send/dannycoates-express-ws-drop-esm-loader.patch
+++ /dev/null
@@ -1,130 +0,0 @@
-From 4e1e354d17b558954c8e006bb432bb746922ec81 Mon Sep 17 00:00:00 2001
-From: Moraxyc <i@qaq.li>
-Date: Sat, 2 May 2026 04:26:09 +0800
-Subject: [PATCH] express-ws: convert ESM sources to CommonJS for Node.js 22
-
----
- express-ws/index.js               |  4 +---
- express-ws/src/add-ws-method.js   |  8 +++++---
- express-ws/src/index.js           | 14 ++++++++------
- express-ws/src/trailing-slash.js  |  4 +++-
- express-ws/src/websocket-url.js   |  6 ++++--
- express-ws/src/wrap-middleware.js |  4 +++-
- 6 files changed, 24 insertions(+), 16 deletions(-)
-
-diff --git a/express-ws/index.js b/express-ws/index.js
-index b0df682..bada276 100644
---- a/express-ws/index.js
-+++ b/express-ws/index.js
-@@ -1,4 +1,2 @@
- /* eslint-disable-next-line no-underscore-dangle */
--const _require = require('esm')(module);
--
--module.exports = _require('./src/index').default;
-+module.exports = require("./src/index");
-diff --git a/express-ws/src/add-ws-method.js b/express-ws/src/add-ws-method.js
-index 8c3a279..633ff86 100644
---- a/express-ws/src/add-ws-method.js
-+++ b/express-ws/src/add-ws-method.js
-@@ -1,7 +1,7 @@
--import wrapMiddleware from './wrap-middleware';
--import websocketUrl from './websocket-url';
-+const wrapMiddleware = require('./wrap-middleware');
-+const websocketUrl = require('./websocket-url');
- 
--export default function addWsMethod(target) {
-+function addWsMethod(target) {
-   /* This prevents conflict with other things setting `.ws`. */
-   if (target.ws === null || target.ws === undefined) {
-     target.ws = function addWsRoute(route, ...middlewares) {
-@@ -28,3 +28,5 @@ export default function addWsMethod(target) {
-     };
-   }
- }
-+
-+module.exports = addWsMethod;
-diff --git a/express-ws/src/index.js b/express-ws/src/index.js
-index dab6c66..16f3a2b 100644
---- a/express-ws/src/index.js
-+++ b/express-ws/src/index.js
-@@ -3,14 +3,14 @@
-  *
-  * Here be dragons. */
- 
--import http from 'http';
--import express from 'express';
--import ws from 'ws';
-+const http = require('http');
-+const express = require('express');
-+const ws = require('ws');
- 
--import websocketUrl from './websocket-url';
--import addWsMethod from './add-ws-method';
-+const websocketUrl = require('./websocket-url');
-+const addWsMethod = require('./add-ws-method');
- 
--export default function expressWs(app, httpServer, options = {}) {
-+function expressWs(app, httpServer, options = {}) {
-   let server = httpServer;
- 
-   if (server === null || server === undefined) {
-@@ -84,3 +84,5 @@ export default function expressWs(app, httpServer, options = {}) {
-     }
-   };
- }
-+
-+module.exports = expressWs;
-diff --git a/express-ws/src/trailing-slash.js b/express-ws/src/trailing-slash.js
-index c7cba79..791c43c 100644
---- a/express-ws/src/trailing-slash.js
-+++ b/express-ws/src/trailing-slash.js
-@@ -1,7 +1,9 @@
--export default function addTrailingSlash(string) {
-+function addTrailingSlash(string) {
-   let suffixed = string;
-   if (suffixed.charAt(suffixed.length - 1) !== '/') {
-     suffixed = `${suffixed}/`;
-   }
-   return suffixed;
- }
-+
-+module.exports = addTrailingSlash;
-diff --git a/express-ws/src/websocket-url.js b/express-ws/src/websocket-url.js
-index 64b845f..d2f35eb 100644
---- a/express-ws/src/websocket-url.js
-+++ b/express-ws/src/websocket-url.js
-@@ -1,7 +1,7 @@
--import trailingSlash from './trailing-slash';
-+const trailingSlash = require('./trailing-slash');
- 
- /* The following fixes HenningM/express-ws#17, correctly. */
--export default function websocketUrl(url) {
-+function websocketUrl(url) {
-   if (url.indexOf('?') !== -1) {
-     const [baseUrl, query] = url.split('?');
- 
-@@ -9,3 +9,5 @@ export default function websocketUrl(url) {
-   }
-   return `${trailingSlash(url)}.websocket`;
- }
-+
-+module.exports = websocketUrl;
-diff --git a/express-ws/src/wrap-middleware.js b/express-ws/src/wrap-middleware.js
-index 09b0dbf..c8586d7 100644
---- a/express-ws/src/wrap-middleware.js
-+++ b/express-ws/src/wrap-middleware.js
-@@ -1,4 +1,4 @@
--export default function wrapMiddleware(middleware) {
-+function wrapMiddleware(middleware) {
-   return (req, res, next) => {
-     if (req.ws !== null && req.ws !== undefined) {
-       req.wsHandled = true;
-@@ -15,3 +15,5 @@ export default function wrapMiddleware(middleware) {
-     }
-   };
- }
-+
-+module.exports = wrapMiddleware;
--- 
-2.53.0
-
diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
index 1261459c7963..65bcc00f13ba 100644
--- a/pkgs/by-name/se/send/package.nix
+++ b/pkgs/by-name/se/send/package.nix
@@ -1,39 +1,46 @@
 {
   lib,
   buildNpmPackage,
+  common-updater-scripts,
+  esbuild,
   fetchFromGitHub,
+  fetchFromGitLab,
+  jq,
   makeBinaryWrapper,
-  nodejs_22,
-  nix-update-script,
+  nix,
+  nodejs,
+  nix-update,
   nixosTests,
+  writeShellApplication,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "send";
-  version = "3.4.27";
+  version = "3.5.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
     owner = "timvisee";
     repo = "send";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tfntox8Sw3xzlCOJgY/LThThm+mptYY5BquYDjzHonQ=";
+    hash = "sha256-zdCyCAr7Ex983OzUwl+YTZSfopZRdpNLUISOlag5PuQ=";
   };
 
-  # @dannycoates/express-ws uses the unmaintained esm loader, which fails on nodejs_22.
-  postConfigure = ''
-    patch -p1 \
-      --directory=node_modules/@dannycoates \
-      < ${./dannycoates-express-ws-drop-esm-loader.patch}
-  '';
-
-  nodejs = nodejs_22;
-
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-QInXcYpZcAOJMS6QFtIapftyWsqA80ef+OiKJ9XEs98=";
+  npmDepsHash = "sha256-zYRl/8kMMiI6D2TARvqK6ebYBzICJFCgw3HaM8pPUcs=";
 
   nativeBuildInputs = [
+    esbuild
     makeBinaryWrapper
   ];
 
+  postConfigure = ''
+    esbuild ${finalAttrs.passthru.webcryptoCoreSrc}/src/index.ts \
+      --bundle --format=cjs --target=es2015 --external:tslib \
+      --outfile=node_modules/webcrypto-core/dist/webcrypto-core.js
+    esbuild ${finalAttrs.passthru.webcryptoCoreSrc}/src/index.ts \
+      --bundle --format=esm --target=es2015 --external:tslib \
+      --outfile=node_modules/webcrypto-core/dist/webcrypto-core.es.js
+  '';
+
   env = {
     PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = "true";
     NODE_OPTIONS = "--openssl-legacy-provider";
@@ -45,13 +52,39 @@ buildNpmPackage (finalAttrs: {
     cp -r dist $out/lib/node_modules/send/
     ln -s $out/lib/node_modules/send/dist/version.json $out/lib/node_modules/send/version.json
 
-    makeWrapper ${lib.getExe finalAttrs.nodejs} $out/bin/send \
+    makeWrapper ${lib.getExe nodejs} $out/bin/send \
       --add-flags $out/lib/node_modules/send/server/bin/prod.js \
       --set "NODE_ENV" "production"
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    # The pinned fork adds HKDF support that the registry package lacks.
+    webcryptoCoreSrc = fetchFromGitHub {
+      owner = "dannycoates";
+      repo = "webcrypto-core";
+      rev = "8e0152a66d3ae6329cf080ccb3085eb06637070f";
+      hash = "sha256-J7ffgORz21qUeY2rc/SrGipkJuRWVPkG9RensfklsWE=";
+    };
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "send-update";
+      runtimeInputs = [
+        common-updater-scripts
+        jq
+        nix
+        nix-update
+      ];
+      text = ''
+        nix-update send "$@"
+        src=$(nix-build --no-out-link -A send.src)
+        rev=$(jq -er '.packages["node_modules/webcrypto-core"].resolved | capture("#(?<rev>[0-9a-f]{40})$").rev' "$src/package-lock.json")
+        currentRev=$(nix-instantiate --eval --json -A send.webcryptoCoreSrc.rev | jq -r .)
+        if [[ "$rev" != "$currentRev" ]]; then
+          update-source-version send --ignore-same-version --source-key=webcryptoCoreSrc --rev="$rev"
+        fi
+      '';
+    });
+
     tests = {
       inherit (nixosTests) send;
     };
@@ -59,8 +92,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "File Sharing Experiment";
-    changelog = "https://github.com/timvisee/send/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/timvisee/send";
+    homepage = "https://gitlab.com/timvisee/send";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       moraxyc

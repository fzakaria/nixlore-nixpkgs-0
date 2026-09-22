From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-hookshot: 7.4.0 -> 7.4.4
Date: Tue, 22 Sep 2026 18:29:51 +0000
Message-ID: <565968.patch.c4b3e2068ea4@nixpkgs.nixlore.dev>
In-Reply-To: <565968@nixpkgs.nixlore.dev>
References: <565968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565968/commits/c4b3e2068ea4acfedb970984f26b2cacac66d963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.1
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.2
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.3
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.4
(cherry picked from commit 2f50bd4d500be537b33f7ff35ec82cba9e803a0a)
---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 55 ++++++++++++---------
 1 file changed, 31 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 537711e88b3b..03a1109a9b4a 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -2,11 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
+  fetchPnpmDeps,
   makeWrapper,
   matrix-sdk-crypto-nodejs,
-  yarnConfigHook,
+  pnpmConfigHook,
   cargo,
+  pnpm_11,
   rustPlatform,
   rustc,
   napi-rs-cli,
@@ -16,32 +17,38 @@
   nix-update-script,
 }:
 
+let
+  pnpm = pnpm_11;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-hookshot";
-  version = "7.4.0";
+  version = "7.4.4";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-hookshot";
     tag = finalAttrs.version;
-    hash = "sha256-Nsbs3m1sFQaJGqVW8Jk8kSMYXrRnqLBVs6glpuP76ps=";
+    hash = "sha256-eF8a0v5sD3/pDrqFH1CRRTTqgUAoo3DAHXDl0b0KnXQ=";
   };
 
-  offlineCache = fetchYarnDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-93g8DvTZACDhURoMCaeg5Zqpk1dnbOqscRkSV9lnYCI=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-PbWWJy4iWlEvCFRf8MV0K6ymynuMFvbK7bpQYDQIICE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-FKCzafDeqJs1o24H+Qy/9vRJeG5bEa+/y+yp4T2ADVg=";
+    hash = "sha256-zlSAxkBA+IgyT09z8XSgvFjKRa5GGWltkexAvoNmYMk=";
   };
 
   buildInputs = [ openssl ];
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
-    yarnConfigHook
+    pnpmConfigHook
+    pnpm
     pkg-config
     cargo
     rustc
@@ -52,18 +59,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     # We want nixpkgs' version of this instead
-    rm -rf node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    rm -rf node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
-      node_modules/@matrix-org/matrix-sdk-crypto-nodejs
-    chmod -R a+rwx node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+      node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
   '';
 
   buildPhase = ''
     runHook preBuild
 
-    yarn run build:app:rs --target ${stdenv.hostPlatform.rust.rustcTargetSpec}
-    yarn run build:app
-    yarn run build:web
+    pnpm run build:app:rs --target ${stdenv.hostPlatform.rust.rustcTargetSpec}
+    pnpm run build:app
+    pnpm run build:web
 
     runHook postBuild
   '';
@@ -71,20 +78,20 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    rm -rf ./node_modules
-    yarn install --production --offline --force --ignore-engines --no-bin-links --frozen-lockfile
+    rm -r ./node_modules
+    pnpm install --production --offline --force --frozen-lockfile
 
     # Re-install matrix-sdk-crypto-nodejs
-    rm -rf node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    rm -rf node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
-      node_modules/@matrix-org/matrix-sdk-crypto-nodejs
-    chmod -R a+rwx node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+      node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.4.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
 
-    mkdir -p $out/lib/node_modules/matrix-hookshot/
+    mkdir -p $out/lib/node_modules/.pnpm/matrix-hookshot/
     mkdir $out/bin
 
-    mv ./lib/* $out/lib/node_modules/matrix-hookshot
-    mv ./public ./assets ./node_modules ./package.json $out/lib/node_modules/matrix-hookshot
+    mv ./lib/* $out/lib/node_modules/.pnpm/matrix-hookshot
+    mv ./public ./assets ./node_modules ./package.json $out/lib/node_modules/.pnpm/matrix-hookshot
 
     runHook postInstall
   '';
@@ -92,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     makeWrapper '${lib.getExe nodejs}' "$out/bin/matrix-hookshot" \
       --set NODE_ENV "production" \
-      --add-flags "$out/lib/node_modules/matrix-hookshot/App/BridgeApp.js"
+      --add-flags "$out/lib/node_modules/.pnpm/matrix-hookshot/App/BridgeApp.js"
   '';
 
   passthru.updateScript = nix-update-script { };

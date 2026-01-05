From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharkey: fix build failure
Date: Mon, 05 Jan 2026 10:42:48 +0000
Message-ID: <477103.patch.8f8ee9f2653a@nixpkgs.nixlore.dev>
In-Reply-To: <477103@nixpkgs.nixlore.dev>
References: <477103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477103/commits/8f8ee9f2653ad34973c3c15de1862d6176bc1830
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nodejs_22 and pnpm_10. Add missing Darwin dependency.
Skip broken pruning step for now.
---
 pkgs/by-name/sh/sharkey/package.nix | 39 ++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index efd59ed434db..5ed574bb3e29 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -7,20 +7,25 @@
   cairo,
   cctools,
   ffmpeg-headless,
+  giflib,
   jemalloc,
   makeWrapper,
   nix-update-script,
-  nodejs,
+  nodejs_22,
   pango,
   pixman,
   pkg-config,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
   vips,
   xcbuild,
 }:
+
+let
+  pnpm = pnpm_10.override { nodejs = nodejs_22; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sharkey";
   version = "2025.4.4";
@@ -36,29 +41,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_9;
-    fetcherVersion = 2;
-    hash = "sha256-34X8oJGkGXB9y7W4MquUkv8vY5yq2RoGIUCbjYppkIU=";
+    pnpm = pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-wrA5Huv7b/P+5MNbScN9KzNwdHMtuceHu+Lw/C9lKlI=";
   };
 
   nativeBuildInputs = [
     makeWrapper
-    nodejs
+    nodejs_22
     pkg-config
     pnpmConfigHook
-    pnpm_9
+    pnpm
     python3
   ]
-  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
     xcbuild
-  ]);
+  ];
 
   buildInputs = [
     cairo
     pango
     pixman
     vips
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    giflib
   ];
 
   buildPhase = ''
@@ -71,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     popd
 
     # rebuild some node modules that have native dependencies
-    export npm_config_nodedir=${nodejs}
+    export npm_config_nodedir=${nodejs_22}
 
     pushd node_modules/.pnpm/node_modules/re2
     pnpm rebuild
@@ -82,12 +90,13 @@ stdenv.mkDerivation (finalAttrs: {
     popd
 
     pushd node_modules/.pnpm/node_modules/canvas
-    pnpm run install
+    NIX_CFLAGS_COMPILE="-include cstdint $NIX_CFLAGS_COMPILE" pnpm run install
     popd
 
     pnpm build
     node scripts/trim-deps.mjs
-    pnpm prune --prod --ignore-scripts
+    # FIXME: pruning is broken at the moment
+    # CI=true pnpm prune --prod --ignore-scripts
 
     runHook postBuild
   '';
@@ -96,8 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     let
       binPath = lib.makeBinPath [
         bash
-        nodejs
-        pnpm_9
+        nodejs_22
+        pnpm
       ];
       libPath = lib.makeLibraryPath [
         ffmpeg-headless
@@ -134,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r tossface-emojis/dist $out/sharkey/tossface-emojis/
 
       # create a wrapper script for running sharkey commands (ie. alias for pnpm run)
-      makeWrapper ${lib.getExe pnpm_9} $out/bin/sharkey \
+      makeWrapper ${lib.getExe pnpm} $out/bin/sharkey \
         --chdir $out/sharkey \
         --add-flags run \
         --set-default NODE_ENV production \

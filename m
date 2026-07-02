From: "Gregory Baranski" <g@gbaranski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] immich: 2.7.5 -> 3.0.0
Date: Thu, 02 Jul 2026 20:28:49 +0000
Message-ID: <537930.patch.bb77eaa58b50@nixpkgs.nixlore.dev>
In-Reply-To: <537930@nixpkgs.nixlore.dev>
References: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930/commits/bb77eaa58b50412b2ba99cb985e833f795fbf220
X-GitHub-Login: gbaranski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/releases/tag/v3.0.0

v3 splits the `plugins` workspace into `@immich/plugin-core` and
`@immich/plugin-sdk` under `packages/`, so the server and plugin builds
now also build those workspaces and the built core plugin moves from
`build/corePlugin` to `build/plugins/immich-plugin-core` to match
upstream. The plugin packages pin esbuild ^0.28, and esbuild refuses to
run when the JS wrapper and native binary versions differ, so the
vendored esbuild is bumped 0.25.5 -> 0.28.1 (vendorHash unchanged;
esbuild vendors nothing).

The immich NixOS test needs 4 GiB now; the PEF raw thumbnail subtest
OOM-panics at 2048 MiB on 3.x.

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 nixos/tests/web-apps/immich.nix    |  5 +++--
 pkgs/by-name/im/immich/package.nix | 20 ++++++++++----------
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 406b51600c4e..6e5879f11c12 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -5,10 +5,11 @@
   nodes.machine =
     { pkgs, ... }:
     {
-      # These tests need a little more juice
+      # These tests need a little more juice; the PEF raw thumbnail step OOMs
+      # at 2048 on immich 3.x.
       virtualisation = {
         cores = 2;
-        memorySize = 2048;
+        memorySize = 4096;
         diskSize = 4096;
       };
 
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index e94ad087378e..9bc467dac0a4 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -45,12 +45,12 @@ let
       buildPackages.buildGoModule (
         args
         // rec {
-          version = "0.25.5";
+          version = "0.28.1";
           src = fetchFromGitHub {
             owner = "evanw";
             repo = "esbuild";
             tag = "v${version}";
-            hash = "sha256-jemGZkWmN1x2+ZzJ5cLp3MoXO0oDKjtZTmZS9Be/TDw=";
+            hash = "sha256-V+HKaWGAIs24ynFFIS9fQ0EAJJdNmlAMeL1sgDEAqWM=";
           };
           vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
         }
@@ -115,20 +115,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "2.7.5";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EC1IXM7KObAWfwG5KEao5VDp79d8WGNEI7E89lLOJ44=";
+    hash = "sha256-YeqmmSE8Tjuf4MmAOBzdxPz9Ap02/iCgzAJ7ESwsBho=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-FEesjbhxP7ydFfNshF3iFIk9N3Z53jrEZ9DRBjgEfs0=";
+    hash = "sha256-/pWDkv9LV/TjkgncoGxCrho9Ru0iWLL/OgPuacnQAzo=";
   };
 
   postPatch = ''
@@ -174,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
     # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
     rm node_modules/.pnpm/node_modules/exiftool-vendored.pl
 
-    pnpm --filter immich build
+    pnpm --filter @immich/sdk --filter @immich/plugin-sdk --filter immich build
 
     runHook postBuild
   '';
@@ -196,8 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
       -o -name '*.target.mk' \
     \) -exec rm -r {} +
 
-    mkdir -p "$packageOut/build"
-    ln -s '${finalAttrs.passthru.plugins}' "$packageOut/build/corePlugin"
+    mkdir -p "$packageOut/build/plugins"
+    ln -s '${finalAttrs.passthru.plugins}' "$packageOut/build/plugins/immich-plugin-core"
     ln -s '${finalAttrs.passthru.web}' "$packageOut/build/www"
     ln -s '${geodata}' "$packageOut/build/geodata"
 
@@ -246,7 +246,7 @@ stdenv.mkDerivation (finalAttrs: {
       buildPhase = ''
         runHook preBuild
 
-        pnpm --filter plugins build
+        pnpm --filter @immich/sdk --filter @immich/plugin-sdk --filter @immich/plugin-core build
 
         runHook postBuild
       '';
@@ -254,7 +254,7 @@ stdenv.mkDerivation (finalAttrs: {
       installPhase = ''
         runHook preInstall
 
-        cd plugins
+        cd packages/plugin-core
         mkdir $out
         cp -r dist manifest.json $out
 

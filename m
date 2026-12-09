From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookorbit: 3.10.0 -> 3.12.0
Date: Wed, 09 Dec 2026 23:03:33 +0000
Message-ID: <600080.patch.e9a047f2cff2@nixpkgs.nixlore.dev>
In-Reply-To: <600080@nixpkgs.nixlore.dev>
References: <600080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600080/commits/e9a047f2cff269cfb9bfd45220cb2d730c795bb2
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index 946ed030e310..84dd038093e8 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   ffmpeg,
@@ -12,11 +12,11 @@
   nixosTests,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bookorbit";
-  version = "3.10.0";
+  version = "3.12.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bookorbit";
     repo = "bookorbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0d+fJxLQMy14RrivcZA4R7jIEh9lNzdieGtgxS61L7Y=";
+    hash = "sha256-lZmF4uto8s2kSk/d0bHTTguOIoO3wbtrY3nLdY/qdNY=";
   };
 
   pnpmWorkspaces = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-fWCueR/zAj2v7j2idRwyyCMNNQT6KkbC0EsdOifid+I=";
+    hash = "sha256-EI9TouGwh/+fv5COhS5gAJkvdzwpn5ntvjx7OgzyJqk=";
   };
 
   nativeBuildInputs = [
@@ -58,10 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # ora's spinner hangs in the non-TTY sandbox without CI set.
     export CI=1
-    pnpm --filter client run build-only
-    pnpm --filter server run build
 
     pnpm --filter @bookorbit/types build
+    pnpm --filter client run build-only
+    pnpm --filter server run build
 
     export ONNXRUNTIME_NODE_INSTALL="skip"
     pnpm --filter @bookorbit/read-aloud-worker build
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${nodejs}/bin/node $out/bin/bookorbit \
       --run "cd $out/lib/bookorbit" \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
       --set NODE_ENV production \
       --set APP_VERSION ${finalAttrs.version} \
       --add-flags "$out/lib/bookorbit/dist/main.js"
@@ -101,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${nodejs}/bin/node $out/bin/bookorbit-read-aloud-worker \
       --run "cd $out/lib/bookorbit-read-aloud-worker" \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
       --set NODE_ENV production \
       --add-flags "$out/lib/bookorbit-read-aloud-worker/dist/main.js"
 

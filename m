From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] direnv: run stdenv phase hooks
Date: Sat, 19 Sep 2026 13:47:58 +0000
Message-ID: <564930.patch.3dd296da6d09@nixpkgs.nixlore.dev>
In-Reply-To: <564930@nixpkgs.nixlore.dev>
References: <564930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564930/commits/3dd296da6d09694acb45793e21b284e957f897af
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously these were not run, so the `fish` integration was never
deleted (because the `postInstall` phase was never reached).
---
 pkgs/by-name/di/direnv/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 972fdf23b41d..c4ad85b195c2 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -9,7 +9,6 @@
   writableTmpDirAsHomeHook,
   nix-update-script,
 }:
-
 buildGoModule (finalAttrs: {
   pname = "direnv";
   version = "2.38.2";
@@ -38,11 +37,23 @@ buildGoModule (finalAttrs: {
 
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
+    runHook preBuild
+
     make BASH_PATH=$BASH_PATH
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     make install PREFIX=$out
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    rm -rf "$out/share/fish"
   '';
 
   nativeCheckInputs = [
@@ -59,10 +70,6 @@ buildGoModule (finalAttrs: {
     runHook postCheck
   '';
 
-  postInstall = ''
-    rm -rf "$out/share/fish"
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {

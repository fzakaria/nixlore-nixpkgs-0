From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cleanuparr: use nixpkgs dart-sass
Date: Sun, 15 Nov 2026 07:02:28 +0000
Message-ID: <588494.patch.ab8c5bb37615@nixpkgs.nixlore.dev>
In-Reply-To: <588494@nixpkgs.nixlore.dev>
References: <588494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588494/commits/ab8c5bb376158f0e66b2c34f8f52b2bba0b84960
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cleanuparr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index e76c7a89b5b7..c9acc75e0cc8 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -7,6 +7,7 @@
   npmHooks,
   fetchNpmDeps,
   callPackage,
+  dart-sass,
   makeWrapper,
   gcc,
 }:
@@ -41,6 +42,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = [
     nodejs_26
     nodejs_26.python
+    dart-sass
     gcc
     (npmHooks.override { nodejs = nodejs_26; }).npmConfigHook
     makeWrapper
@@ -56,6 +58,10 @@ buildDotnetModule (finalAttrs: {
 
   preBuild = ''
     cd code/frontend
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail \
+        'compilerCommand = (() => {' \
+        'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
     npm run build
     cd ../..
 

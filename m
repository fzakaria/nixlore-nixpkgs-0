From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] prettier-plugin-ruby: Use Ruby environment
Date: Sun, 14 Sep 2025 16:36:33 +0000
Message-ID: <442943.patch.5c960ab69dfe@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/5c960ab69dfed3b9c9c0168a77aaaea046c6a732
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And patch default executable path within `plugin.js`
---
 pkgs/by-name/pr/prettier/package.nix          |  2 ++
 pkgs/by-name/pr/prettier/plugins/default.nix  |  8 +++--
 .../plugins/prettier/plugin-ruby/default.nix  | 31 +++++++++++++------
 3 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index c9295d262d4c..83ddd98d06b7 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
     plugins = import ./plugins {
       inherit
         fetchFromGitHub
+        lib
         nodejs
         stdenv
         ;
@@ -194,6 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
         fetchYarnDeps
         pnpm_9
         rubyPackages_4_0
+        ruby_4_0
         yarnBuildHook
         yarnConfigHook
         yarnInstallHook
diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index e9941ffc603f..06f3c94e24fa 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -1,9 +1,11 @@
 {
   fetchFromGitHub,
   fetchYarnDeps,
-  rubyPackages_4_0,
+  lib,
   nodejs,
   pnpm_9,
+  rubyPackages_4_0,
+  ruby_4_0,
   stdenv,
   yarnBuildHook,
   yarnConfigHook,
@@ -37,8 +39,10 @@
     inherit
       fetchFromGitHub
       fetchYarnDeps
-      rubyPackages_4_0
+      lib
       nodejs
+      rubyPackages_4_0
+      ruby_4_0
       stdenv
       yarnBuildHook
       yarnConfigHook
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
index 536b673cbfdf..507f7851ec09 100644
--- a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
@@ -7,15 +7,16 @@
 {
   fetchFromGitHub,
   fetchYarnDeps,
-  rubyPackages_4_0,
+  lib,
   nodejs,
+  rubyPackages_4_0,
+  ruby_4_0,
   stdenv,
   yarnBuildHook,
   yarnConfigHook,
   yarnInstallHook,
   ...
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier-plugin-ruby";
   packageName = "@prettier/plugin-ruby";
@@ -29,12 +30,29 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-KG6LwkBN3Ao85mIt244SNzOsLNxYM/g9meWJ5AknHis=";
   };
 
   yarnKeepDevDeps = true;
 
+  patchPhase =
+    let
+      rubyDeps = with rubyPackages_4_0; [
+        prettier_print
+        syntax_tree
+        syntax_tree-haml
+        syntax_tree-rbs
+      ];
+
+      rubyEnv = ruby_4_0.withPackages (ps: rubyDeps);
+    in
+    ''
+      sed -i '/default: "ruby"/ {
+        s|ruby|${lib.getExe rubyEnv}|;
+      }' ./src/plugin.js
+    '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -56,13 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
-  propagatedBuildInputs = with rubyPackages_4_0; [
-    prettier_print
-    syntax_tree
-    syntax_tree-haml
-    syntax_tree-rbs
-  ];
-
   meta = {
     description = "Prettier Ruby Plugin";
     homepage = "https://github.com/prettier/prettier-ruby#readme";

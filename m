From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] prettier: Lift plugin specific packaging versions
Date: Sun, 14 Sep 2025 16:36:34 +0000
Message-ID: <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/9aafec5ca8a4c3d366171a0027b541b8b7d0894d
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use `substituteInPlace` instead of `sed` for Ruby path patch

Note: this should probably, eventually, be squashed before merge
---
 pkgs/by-name/pr/prettier/package.nix             |  6 +++---
 pkgs/by-name/pr/prettier/plugins/default.nix     | 12 ++++++------
 .../plugins/prettier/plugin-pug/default.nix      | 10 +++++-----
 .../plugins/prettier/plugin-ruby/default.nix     | 16 +++++++++-------
 4 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 83ddd98d06b7..bfc9bec71222 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -193,13 +193,13 @@ stdenv.mkDerivation (finalAttrs: {
         ;
       inherit (pkgs)
         fetchYarnDeps
-        pnpm_9
-        rubyPackages_4_0
-        ruby_4_0
         yarnBuildHook
         yarnConfigHook
         yarnInstallHook
         ;
+      pnpm = pkgs.pnpm_9;
+      rubyPackages = pkgs.rubyPackages_4_0;
+      ruby = pkgs.ruby_4_0;
     };
   };
 
diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index 06f3c94e24fa..069a9c4c9a44 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -3,9 +3,9 @@
   fetchYarnDeps,
   lib,
   nodejs,
-  pnpm_9,
-  rubyPackages_4_0,
-  ruby_4_0,
+  pnpm,
+  rubyPackages,
+  ruby,
   stdenv,
   yarnBuildHook,
   yarnConfigHook,
@@ -30,7 +30,7 @@
       fetchFromGitHub
       nodejs
       stdenv
-      pnpm_9
+      pnpm
       ;
   };
 
@@ -41,12 +41,12 @@
       fetchYarnDeps
       lib
       nodejs
-      rubyPackages_4_0
-      ruby_4_0
       stdenv
       yarnBuildHook
       yarnConfigHook
       yarnInstallHook
+      rubyPackages
+      ruby
       ;
   };
 
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
index 8ed952e40def..70de495e5a17 100644
--- a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
@@ -7,7 +7,7 @@
 {
   fetchFromGitHub,
   nodejs,
-  pnpm_9,
+  pnpm,
   stdenv,
   ...
 }:
@@ -26,17 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
-    pnpm_9.configHook
-    pnpm_9
+    pnpm.configHook
+    pnpm
   ];
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs)
       pname
       version
       src
+      pnpm
       ;
-    pnpm = pnpm_9;
     fetcherVersion = 2;
     hash = "sha256-4IS2dvcODzeakx8ezIQkoz6PLEP8Sm4OFz0EWQ0jXoA=";
   };
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
index 507f7851ec09..3ac2d902d047 100644
--- a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
@@ -9,8 +9,8 @@
   fetchYarnDeps,
   lib,
   nodejs,
-  rubyPackages_4_0,
-  ruby_4_0,
+  rubyPackages,
+  ruby,
   stdenv,
   yarnBuildHook,
   yarnConfigHook,
@@ -38,19 +38,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   patchPhase =
     let
-      rubyDeps = with rubyPackages_4_0; [
+      rubyDeps = with rubyPackages; [
         prettier_print
         syntax_tree
         syntax_tree-haml
         syntax_tree-rbs
       ];
 
-      rubyEnv = ruby_4_0.withPackages (ps: rubyDeps);
+      rubyEnv = ruby.withPackages (ps: rubyDeps);
     in
     ''
-      sed -i '/default: "ruby"/ {
-        s|ruby|${lib.getExe rubyEnv}|;
-      }' ./src/plugin.js
+      substituteInPlace \
+        ./src/plugin.js \
+        --replace-fail \
+        'default: "ruby"' \
+        'default: "${lib.getExe rubyEnv}"';
     '';
 
   buildPhase = ''

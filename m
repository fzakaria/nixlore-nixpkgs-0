From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] prettier-plugin-ruby: Attempt to satisfy Ruby
Date: Sun, 14 Sep 2025 16:36:32 +0000
Message-ID: <442943.patch.b236a3c0c59e@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/b236a3c0c59e0c8af26cd0067d2acb1b30cfc623
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix                      | 4 +---
 pkgs/by-name/pr/prettier/plugins/default.nix              | 4 ++--
 .../pr/prettier/plugins/prettier/plugin-ruby/default.nix  | 8 +++++---
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 6faff8b6fb08..c9295d262d4c 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -193,13 +193,11 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (pkgs)
         fetchYarnDeps
         pnpm_9
+        rubyPackages_4_0
         yarnBuildHook
         yarnConfigHook
         yarnInstallHook
         ;
-      inherit (pkgs.ruby)
-        gems
-        ;
     };
   };
 
diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index b4662ed06678..e9941ffc603f 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitHub,
   fetchYarnDeps,
-  gems,
+  rubyPackages_4_0,
   nodejs,
   pnpm_9,
   stdenv,
@@ -37,7 +37,7 @@
     inherit
       fetchFromGitHub
       fetchYarnDeps
-      gems
+      rubyPackages_4_0
       nodejs
       stdenv
       yarnBuildHook
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
index 0fe49dc2f7f0..536b673cbfdf 100644
--- a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
@@ -7,7 +7,7 @@
 {
   fetchFromGitHub,
   fetchYarnDeps,
-  gems,
+  rubyPackages_4_0,
   nodejs,
   stdenv,
   yarnBuildHook,
@@ -44,7 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
-    cp -r . $out
+    mkdir $out
+
+    cp -r ./bin ./exe ./lib ./node_modules ./package.json ./prettier.gemspec ./src $out/
   '';
 
   nativeBuildInputs = [
@@ -54,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
-  buildInputs = with gems; [
+  propagatedBuildInputs = with rubyPackages_4_0; [
     prettier_print
     syntax_tree
     syntax_tree-haml

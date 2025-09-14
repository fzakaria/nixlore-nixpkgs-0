From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] prettier-plugin-xml: init at 3.4.2
Date: Sun, 14 Sep 2025 16:36:25 +0000
Message-ID: <442943.patch.17079c3409c2@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/17079c3409c2354d6fd6d70fbda3f6277c67cee9
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main intent is to provide Prettier plugins for PR #442463 to consume.

Prettier provides, at time of this commit, four
[official](https://prettier.io/docs/plugins/#official-plugins)
plugins.  And there are about two dozen
[community](https://prettier.io/docs/plugins/#community-plugins) plugins
available too.

So it seems wise to leverage existing code, where possible, and follow
examples provided by similar NPM projects that have been packaged with
plugins.

Much of these changes are based on examples found from;

- `./pkgs/by-name/le/lessc/plugins/`
- `./pkgs/development/node-packages/`

...  as well as documentation provided in;

- `./doc/languages-frameworks/javascript.section.md`

Squashed changes from failed experimentation with node2nix;

- prettier-plugin-ruby: init at 4.0.4
- prettier-plugin-pug: init at 3.4.2
- prettier-plugin-php: init at 0.24.0
   > This _should_ be the final, for now, officially supported plugin
   > from Prettier to be added via this patch-set.
- prettier: Update top-level doc-comment
  - Delete impure import in `composition.nix`
  - Remove plugins that use node2nix and next commits _should_ re-add
---
 pkgs/by-name/pr/prettier/package.nix | 52 +++++++++++++++++++++++++---
 1 file changed, 48 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 66a29f0c2660..c5c4f7a8e822 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -1,3 +1,20 @@
+/**
+  # Example
+
+  Prettier with plugins and Vim Home Manager configuration
+
+  ```nix
+  pkgs.prettier.override {
+    plugins = with pkgs.prettier.plugins; [
+      prettier-plugin-php
+      prettier-plugin-pug
+      prettier-plugin-ruby
+      prettier-plugin-xml
+      # ...
+    ];
+  }
+  ```
+*/
 {
   fetchFromGitHub,
   lib,
@@ -6,6 +23,7 @@
   stdenv,
   versionCheckHook,
   yarn-berry,
+  pkgs,
   plugins ? [ ],
 }:
 let
@@ -49,7 +67,14 @@ let
   nodeEntryPointOf =
     plugin:
     let
-      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";
+      pluginDir =
+        let
+          possiblePackageJsonPaths = [
+            "${plugin.outPath}/lib/node_modules/${plugin.packageName}/package.json"
+            "${plugin.outPath}/package.json"
+          ];
+        in
+        builtins.dirOf (lib.head (lib.filter (x: builtins.pathExists x) possiblePackageJsonPaths));
 
       packageJsonAttrs = builtins.fromJSON (builtins.readFile "${pluginDir}/package.json");
 
@@ -64,10 +89,10 @@ let
       pathAbsoluteFallback
     else
       lib.warn ''
-        ${plugin.pname}: error context, tried finding entry point under;
+        ${plugin.packageName}: error context, tried finding entry point under;
         pathAbsoluteNaive -> ${pathAbsoluteNaive}
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
-      '' throw "${plugin.pname}: does not provide parse-able entry point";
+      '' throw "${plugin.packageName}: does not provide parse-able entry point";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
@@ -117,7 +142,26 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    plugins = import ./plugins {
+      inherit
+        fetchFromGitHub
+        nodejs
+        stdenv
+        ;
+      inherit (pkgs)
+        fetchYarnDeps
+        pnpm_9
+        yarnBuildHook
+        yarnConfigHook
+        yarnInstallHook
+        ;
+      inherit (pkgs.ruby)
+        gems
+        ;
+    };
+  };
 
   meta = {
     changelog = "https://github.com/prettier/prettier/blob/${finalAttrs.version}/CHANGELOG.md";

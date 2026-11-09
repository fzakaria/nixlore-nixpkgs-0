From: "Bao Trinh" <baod.rate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bitwarden-desktop: 2026.9.0 -> 2026.9.1
Date: Mon, 09 Nov 2026 09:32:13 +0000
Message-ID: <585335.patch.5be15688a70e@nixpkgs.nixlore.dev>
In-Reply-To: <585335@nixpkgs.nixlore.dev>
References: <585335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585335/commits/5be15688a70ebc497ca46cdd0faa739061e7e43a
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2026.9.1
Diff: https://github.com/bitwarden/clients/compare/desktop-v2026.9.0...desktop-v2026.9.1

Rebased skip-afterpack-and-aftersign.patch

(cherry picked from commit 6c78b4b6b59dae2ff53bd0225ed5f9822f4583f2)
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix |  8 +++---
 .../skip-afterpack-and-aftersign.patch        | 26 +++++++++----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 77a98f2c4f40..ffb95d682b8e 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -26,13 +26,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.9.0";
+  version = "2026.9.1";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-mEWZuJ/AU3EKX4pskYMY+cd48nLvP0VCXucfPcod9tI=";
+    hash = "sha256-Ag3hTOvIRf9CwfzTvhICKV9ols+yd16rvSqC66QRbOs=";
   };
 
   patches = [
@@ -73,7 +73,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-6sFt+415Valu8ZhoHb4maACGY5o3YurTMNn9fqnGVl4=";
+  npmDepsHash = "sha256-JI5U4Q7zrF7UZXxVtsaJRJK6QAuLQuievd0z1/3GJfE=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -83,7 +83,7 @@ buildNpmPackage (finalAttrs: {
       cargoRoot
       patches
       ;
-    hash = "sha256-v9XueWkzL/J0owdsvujtmhyrxvkCFUXzYpJCiotXBMM=";
+    hash = "sha256-m0b8HxCAh/Xk0rsQXtmJRX0Lq6tiu2SZTxHDTXgy/uA=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
diff --git a/pkgs/by-name/bi/bitwarden-desktop/skip-afterpack-and-aftersign.patch b/pkgs/by-name/bi/bitwarden-desktop/skip-afterpack-and-aftersign.patch
index 695009fb15e7..2f2cebb1026f 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/skip-afterpack-and-aftersign.patch
+++ b/pkgs/by-name/bi/bitwarden-desktop/skip-afterpack-and-aftersign.patch
@@ -1,28 +1,28 @@
 diff --git a/apps/desktop/scripts/after-pack.js b/apps/desktop/scripts/after-pack.js
-index 45b79c0..65a6fd5 100644
+index 44ffc2c..0fcbc37 100644
 --- a/apps/desktop/scripts/after-pack.js
 +++ b/apps/desktop/scripts/after-pack.js
-@@ -13,6 +13,9 @@ async function run(context) {
-   console.log("## After pack");
-   // console.log(context);
+@@ -33,6 +33,9 @@ async function run(context) {
+ }
  
+ async function doBuild(context) {
 +  // skip after-pack
 +  return;
 +
-   if (context.packager.platform.nodeName !== "darwin" || context.arch === builder.Arch.universal) {
-     await addElectronFuses(context);
-   }
+   const isMacOsBuild = ["darwin", "mas"].includes(context.electronPlatformName);
+ 
+   let isTargetArch;
 diff --git a/apps/desktop/scripts/after-sign.js b/apps/desktop/scripts/after-sign.js
-index 20c24c8..acaf867 100644
+index 2100f92..89aaa61 100644
 --- a/apps/desktop/scripts/after-sign.js
 +++ b/apps/desktop/scripts/after-sign.js
-@@ -12,6 +12,9 @@ async function run(context) {
-   console.log("## After sign");
-   // console.log(context);
+@@ -26,6 +26,9 @@ async function run(context) {
+ }
  
+ async function doBuild(context) {
 +  // skip after-sign
 +  return;
 +
-   const appName = context.packager.appInfo.productFilename;
-   const appPath = `${context.appOutDir}/${appName}.app`;
    const macBuild = context.electronPlatformName === "darwin";
+   if (macBuild) {
+     await notarizeBuild(context);

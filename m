From: "Zhaith Izaliel" <zhaith.izaliel@ethereal-edelweiss.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siyuan: 3.6.5 -> 3.7.1
Date: Thu, 23 Jul 2026 22:10:16 +0000
Message-ID: <545053.patch.0564ca289ead@nixpkgs.nixlore.dev>
In-Reply-To: <545053@nixpkgs.nixlore.dev>
References: <545053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545053/commits/0564ca289ead44c8270d5d1edfc0343f0f12d81c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6a07f1c563d4ef01bb3a33739301a8cf5d6e64e)
---
 pkgs/by-name/si/siyuan/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 88c6090f1809..032bf5a838d4 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -6,7 +6,7 @@
   replaceVars,
   pandoc,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   electron,
@@ -21,7 +21,7 @@
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
 
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 
   platformIds = {
     "x86_64-linux" = "linux";
@@ -34,20 +34,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "siyuan";
-  version = "3.6.5";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "siyuan-note";
     repo = "siyuan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Rz8g03JHQ+52lOd92413ArE4LixioCFNSG7ytduxsA=";
+    hash = "sha256-K31h2noDpTn7vCXj16K2dxRPww5z+HC/nA4Gn5MAVms=";
   };
 
   kernel = buildGoModule {
     name = "${finalAttrs.pname}-${finalAttrs.version}-kernel";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/kernel";
-    vendorHash = "sha256-WXlzUtiaphaSngWd6aXQuOHiBb3a3bCNgIHypMP4YXo=";
+    vendorHash = "sha256-fZLVqrWTWUHo6BhixB6+krXaM7WCiZpusHA8T2SicgQ=";
 
     patches = [
       (replaceVars ./set-pandoc-path.patch {
@@ -72,12 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     tags = [ "fts5" ];
   };
 
-  # this should contain a 'packages' key, but it doesn't...
-  # we can remove it because it's not needed to build
-  postPatch = ''
-    rm pnpm-workspace.yaml
-  '';
-
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
@@ -97,11 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       sourceRoot
-      postPatch
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-M2Fdie0XK2Pck/fP7Djxb7XNAQXpJO2i2kSJrDj1G0E=";
+    hash = "sha256-4yqTBR8gv5q6uyuDq7Bgs1275YBQ87aaTYkNFtamVek=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";

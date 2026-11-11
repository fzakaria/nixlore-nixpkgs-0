From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lgogdownloader: 3.19 -> 3.20, cleanup
Date: Wed, 11 Nov 2026 16:27:43 +0000
Message-ID: <586800.patch.38e5607455df@nixpkgs.nixlore.dev>
In-Reply-To: <586800@nixpkgs.nixlore.dev>
References: <586800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586800/commits/38e5607455df5e0b808823224cdbc5fe950c1982
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Sude-/lgogdownloader/releases/tag/v3.20
---
 pkgs/by-name/lg/lgogdownloader/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index 0a1ba6ce162d..e3a7c276660d 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -4,22 +4,22 @@
   fetchFromGitHub,
   boost,
   cmake,
-  pkg-config,
   curl,
   html-tidy,
   jsoncpp,
   ninja,
   nix-update-script,
+  pkg-config,
   rhash,
   tinyxml-2,
   versionCheckHook,
-  zlib,
   writableTmpDirAsHomeHook,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lgogdownloader";
-  version = "3.19";
+  version = "3.20";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sude-";
     repo = "lgogdownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4JHV2m5zSekWYpO0j3weH5hiG/kmciDF4Jby46ykxCI=";
+    hash = "sha256-4sok6SXGOLYe/2c/POb84fJ/D7X//TCnXj+1tOidIq0=";
   };
 
   nativeBuildInputs = [
@@ -48,18 +48,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doInstallCheck = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
-  versionCheckKeepEnvironment = [ "HOME" ];
 
+  versionCheckKeepEnvironment = [ "HOME" ];
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Unofficial GOG.com downloader";
     homepage = "https://sites.google.com/site/gogdownloader/";
-    changelog = "https://github.com/Sude-/lgogdownloader/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/Sude-/lgogdownloader/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [
       _0x4A6F

From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] picgo: 3.0.3 -> 3.0.5
Date: Fri, 11 Dec 2026 02:54:36 +0000
Message-ID: <600600.patch.07864cfeca16@nixpkgs.nixlore.dev>
In-Reply-To: <600600@nixpkgs.nixlore.dev>
References: <600600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600600/commits/07864cfeca165fb3d514acc85268fa69d300283e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Molunerfinn/PicGo/releases/tag/v3.0.5
Diff: https://github.com/Molunerfinn/PicGo/compare/v3.0.3...v3.0.5

- Includes the fix for CVE-2026-145888 (from v3.0.4)
- Drop postPatch for restoring maximized window state, fixed upstream in v3.0.5
- Bump fetchPnpmDeps fetcherVersion from 3 to 5
- Add meta.changelog and update outdated meta.longDescription

(cherry picked from commit f0185ce9194641e6b9a64c3bc282d83af5210eb5)
---
 pkgs/by-name/pi/picgo/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
index 057a6e00a2ca..10dd8844db0d 100644
--- a/pkgs/by-name/pi/picgo/package.nix
+++ b/pkgs/by-name/pi/picgo/package.nix
@@ -18,21 +18,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "picgo";
-  version = "3.0.3";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "Molunerfinn";
     repo = "PicGo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jbmhufj7GwwpSrYiO54SSD3gz0sOjiKIMffSlspyyUY=";
+    hash = "sha256-8n3Xg6ddFBeBPBfpAHMp7NmuV62utHRf9DLU53d0VE4=";
   };
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) version src;
+    inherit (finalAttrs) pname version src;
     inherit pnpm;
-    pname = "picgo";
-    hash = "sha256-x7q1vqWGzSLjy92lCyyGF4AGBlEu3FiINTLvakpVTH0=";
-    fetcherVersion = 3; # lockfileVersion 9.0 corresponds to fetcherVersion 3
+    hash = "sha256-Lh4Goa7zeV53UqvA2a4hrrnHaJ2LxWt+G7+K/YsMDdo=";
+    fetcherVersion = 5;
   };
 
   nativeBuildInputs = [
@@ -48,15 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     NODE_ENV = "development";
   };
 
-  postPatch = ''
-    # Maximizing a hidden BrowserWindow makes it visible on Linux. Defer restoring
-    # the maximized state until the main window is explicitly shown.
-    # https://github.com/Molunerfinn/PicGo/blob/4676326eb88d087432989366d71e61e17a039e98/src/main/apis/app/window/windowList.ts#L83-L94
-    substituteInPlace src/main/apis/app/window/windowList.ts \
-      --replace-fail "      window.maximize()" \
-        "      window.once('show', () => window.maximize())"
-  '';
-
   buildPhase = ''
     runHook preBuild
 
@@ -139,11 +129,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple tool for uploading pictures";
     longDescription = ''
-      PicGo is a simple & beautiful tool for uploading pictures built by `electron-vue`.
+      PicGo is a simple & beautiful tool for uploading pictures.
       It supports uploading images to various cloud storage services and clipboard management.
       The application features a plugin system for extending functionality.
     '';
     homepage = "https://picgo.app";
+    changelog = "https://github.com/Molunerfinn/PicGo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "picgo";

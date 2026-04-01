From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.23.15 -> 0.24.0
Date: Wed, 01 Apr 2026 08:40:10 +0000
Message-ID: <505648.patch.208a7d472039@nixpkgs.nixlore.dev>
In-Reply-To: <505648@nixpkgs.nixlore.dev>
References: <505648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505648/commits/208a7d472039e701c44ad0f462210ed74df3093f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.24.0-beta
Diff: https://github.com/FreeTubeApp/FreeTube/compare/v0.23.15-beta...v0.24.0-beta
---
 pkgs/by-name/fr/freetube/darwin-targets.patch | 13 -----------
 pkgs/by-name/fr/freetube/package.nix          | 10 ++++-----
 .../fr/freetube/patch-build-script.patch      | 18 +++++++--------
 pkgs/by-name/fr/freetube/targets.patch        | 22 +++++++++++++++++++
 4 files changed, 36 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/fr/freetube/darwin-targets.patch
 create mode 100644 pkgs/by-name/fr/freetube/targets.patch

diff --git a/pkgs/by-name/fr/freetube/darwin-targets.patch b/pkgs/by-name/fr/freetube/darwin-targets.patch
deleted file mode 100644
index 509bca6a34cd..000000000000
--- a/pkgs/by-name/fr/freetube/darwin-targets.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/_scripts/build.js b/_scripts/build.js
-index ee1b7fa1c..1a4c9c6b2 100644
---- a/_scripts/build.js
-+++ b/_scripts/build.js
-@@ -16,7 +16,7 @@ if (platform === 'darwin') {
-     arch = Arch.arm64
-   }
- 
--  targets = Platform.MAC.createTarget(['DMG', 'zip', '7z'], arch)
-+  targets = Platform.MAC.createTarget(['dir'], arch)
- } else if (platform === 'win32') {
-   let arch = Arch.x64
- 
diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index ac8a7260a28f..9114823a9b3a 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.23.15";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
     tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-tYRvR75qbJwt6U4KzT9jrJjO5UznpoALqhUTDkeUlzI=";
+    hash = "sha256-4XyN7ENsDwLNB/dt7pp8z0sbdmHSNIyVEHlp5GXIues=";
   };
 
   # Darwin requires writable Electron dist
@@ -45,12 +45,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     (replaceVars ./patch-build-script.patch {
       electron-version = electron.version;
     })
-    ./darwin-targets.patch
+    ./targets.patch
   ];
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-sxDlPB3CWbFAm3WZ6AlwuVu/4UFR9Stl3q0wpkUXPPU=";
+    hash = "sha256-9rO/XYfOf1TEQOpb5clCfdTiuDeynpnk6L4WpcIIWGk=";
   };
 
   nativeBuildInputs = [
@@ -70,7 +70,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe electron} $out/bin/freetube \
       --add-flags "$out/share/freetube/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
     install -D _icons/icon.svg $out/share/icons/hicolor/scalable/apps/freetube.svg
   ''
diff --git a/pkgs/by-name/fr/freetube/patch-build-script.patch b/pkgs/by-name/fr/freetube/patch-build-script.patch
index 0e8baf9d4e3a..f925f420212a 100644
--- a/pkgs/by-name/fr/freetube/patch-build-script.patch
+++ b/pkgs/by-name/fr/freetube/patch-build-script.patch
@@ -1,13 +1,13 @@
-diff --git a/_scripts/ebuilder.config.js b/_scripts/ebuilder.config.js
-index 14d0d9df1..c5fc569c8 100644
---- a/_scripts/ebuilder.config.js
-+++ b/_scripts/ebuilder.config.js
-@@ -1,6 +1,8 @@
- const { name, productName } = require('../package.json')
+diff --git a/_scripts/ebuilder.config.mjs b/_scripts/ebuilder.config.mjs
+index bef1f6f1d..d2ee86611 100644
+--- a/_scripts/ebuilder.config.mjs
++++ b/_scripts/ebuilder.config.mjs
+@@ -2,6 +2,8 @@ import packageDetails from '../package.json' with { type: 'json' }
  
- const config = {
+ /** @type {import('electron-builder').Configuration} */
+ export default {
 +  electronVersion: "@electron-version@",
 +  electronDist: "electron-dist",
-   appId: `io.freetubeapp.${name}`,
-   copyright: 'Copyleft © 2020-2025 freetubeapp@protonmail.com',
+   appId: `io.freetubeapp.${packageDetails.name}`,
+   copyright: 'Copyleft © 2020-2026 freetubeapp@protonmail.com',
    // asar: false,
diff --git a/pkgs/by-name/fr/freetube/targets.patch b/pkgs/by-name/fr/freetube/targets.patch
new file mode 100644
index 000000000000..eeb0f535b333
--- /dev/null
+++ b/pkgs/by-name/fr/freetube/targets.patch
@@ -0,0 +1,22 @@
+diff --git a/_scripts/build.mjs b/_scripts/build.mjs
+index 1617f1ad5..b9a1de43b 100644
+--- a/_scripts/build.mjs
++++ b/_scripts/build.mjs
+@@ -14,7 +14,7 @@ if (platform === 'darwin') {
+     arch = Arch.arm64
+   }
+ 
+-  targets = Platform.MAC.createTarget(['DMG', 'zip', '7z'], arch)
++  targets = Platform.MAC.createTarget(['dir'], arch)
+ } else if (platform === 'win32') {
+   let arch = Arch.x64
+ 
+@@ -34,7 +34,7 @@ if (platform === 'darwin') {
+     arch = Arch.armv7l
+   }
+ 
+-  targets = Platform.LINUX.createTarget(['deb', 'zip', '7z', 'rpm', 'AppImage', 'pacman'], arch)
++  targets = Platform.LINUX.createTarget(['dir'], arch)
+ }
+ 
+ const output = await build({ targets, config, publish: 'never' })

From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sylk: 3.8.0 -> 4.2.0
Date: Sun, 15 Nov 2026 22:00:12 +0000
Message-ID: <588772.patch.a94bea84f3ef@nixpkgs.nixlore.dev>
In-Reply-To: <588772@nixpkgs.nixlore.dev>
References: <588772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588772/commits/a94bea84f3efc26abf18924434a1e538934be65b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/sy/sylk/package.nix | 51 ++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
index 6a8bb4933279..f5f9e6ea1e57 100644
--- a/pkgs/by-name/sy/sylk/package.nix
+++ b/pkgs/by-name/sy/sylk/package.nix
@@ -14,28 +14,29 @@
   yarnBuildHook,
   yarnConfigHook,
   yarnInstallHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sylk";
-  version = "3.8.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "sylk-webrtc";
     tag = finalAttrs.version;
-    hash = "sha256-AJbZDAEqGfVPuo+My8wxfFWVPelO6XK2pKsglmLyRTw=";
+    hash = "sha256-GWvjWUEiGfDh3j5JjRCNCu34aRcl5+hmtqOsw2A1NyI=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-VY97NPnT1225l6SLyTI3qITBGF7rqE5xz6UVVucblcU=";
+    hash = "sha256-I8MfDCgdh88EqTD5JA9k0bMqMzdq7O/sbff+1W9EsJ8=";
   };
 
   # required for electron
   passthru.appOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/app/yarn.lock";
-    hash = "sha256-S9L/rveTuXF2vSqSDu+NlV5vP5f28lda/KMGU8iS1Zo=";
+    hash = "sha256-8ZdQTsLBuEIaJxEGH58aTROpRd9NCNGUyhcG+HJVz1Q=";
   };
 
   outputs = [
@@ -56,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     yarnInstallHook
   ];
 
+  postPatch = ''
+    # Skip building the macOS CoreLocation helper binary (requires xcrun swiftc from Xcode CLI tools).
+    # So Blink cannot query device geolocation on macOS.
+    substituteInPlace build/build-location-helper.js \
+      --replace-fail "process.platform !== 'darwin'" "true"
+  '';
+
   dontConfigure = true;
   yarnBuildScript = "electron";
 
@@ -84,37 +92,40 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     mkdir -p $out/share
-    mv $out/lib/node_modules/Sylk $out/share/Sylk
+    mv $out/lib/node_modules/Blink $out/share/Blink
 
     rm -rf $out/lib
-    rm -rf $out/share/Sylk/.parcel-cache
-    rm -rf $out/share/Sylk/node_modules
+    rm -rf $out/share/Blink/.parcel-cache
+    rm -rf $out/share/Blink/node_modules
 
-    ln -s $electronDeps/node_modules $out/share/Sylk/app/node_modules
-    ln -s $deps/node_modules $out/share/Sylk/node_modules
+    ln -s $electronDeps/node_modules $out/share/Blink/app/node_modules
+    ln -s $deps/node_modules $out/share/Blink/node_modules
 
-    makeWrapper ${lib.getExe electron} $out/bin/sylk \
-      --add-flags $out/share/Sylk/app \
+    makeWrapper ${lib.getExe electron} $out/bin/blink \
+      --add-flags $out/share/Blink/app \
       --inherit-argv0
 
     # Convert the .ico file to PNGs, which are used by the desktop file
     for size in 16 24 32 48 64 128 256; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      magick "$out/share/Sylk/build/icon.ico" -delete 1--1 \
+      magick "$out/share/Blink/build/icon.ico" -delete 1--1 \
         -background none \
         -thumbnail "$size"x"$size" \
-        $out/share/icons/hicolor/"$size"x"$size"/apps/sylk-electron.png
+        $out/share/icons/hicolor/"$size"x"$size"/apps/blink-electron.png
     done;
+
+    # keep old alias
+    ln -s $out/bin/blink $out/bin/sylk
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = "sylk";
-      exec = "sylk";
-      desktopName = "Sylk";
+      name = "blink";
+      exec = "blink";
+      desktopName = "Blink";
       comment = "WebRTC client";
-      icon = "sylk-electron";
-      startupWMClass = "Sylk";
+      icon = "blink-electron";
+      startupWMClass = "Blink";
       terminal = false;
       categories = [
         "Audio"
@@ -124,12 +135,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--subpackage=appOfflineCache" ]; };
+
   meta = {
     description = "Desktop client for SylkServer, a multiparty conferencing tool";
     homepage = "https://sylkserver.com/";
     license = lib.licenses.agpl3Plus;
     changelog = "https://github.com/AGProjects/sylk-webrtc/blob/${finalAttrs.src.rev}/changelog.txt";
-    mainProgram = "sylk";
+    mainProgram = "blink";
     maintainers = with lib.maintainers; [ zimbatm ];
     teams = with lib.teams; [ ngi ];
     platforms = electron.meta.platforms;

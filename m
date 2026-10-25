From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losslesscut: fix Darwin build
Date: Sun, 25 Oct 2026 14:58:27 +0000
Message-ID: <578830.patch.5010039c948d@nixpkgs.nixlore.dev>
In-Reply-To: <578830@nixpkgs.nixlore.dev>
References: <578830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578830/commits/5010039c948d10bd006977a9ec439c100d07683c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specify Darwin-specific
* resourcesDir
* electron-builder flags
* installPhase

Turn off electron-builder's built-in macOS signing step.
Use darwin.autoSignDarwinBinariesHook for binary signing.

Assisted-by: claude-code: claude-opus-5.5
---
 pkgs/by-name/lo/losslesscut/package.nix | 49 +++++++++++++++++++------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 89284c0148c9..c327f2bef7dd 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -11,11 +11,17 @@
   copyDesktopItems,
   makeDesktopItem,
   imagemagick,
+  darwin,
 }:
 let
   yarn-berry = yarn-berry_4;
   nodejs = nodejs_24;
   electron = electron_45;
+  resourcesDir =
+    if stdenv.hostPlatform.isDarwin then
+      "Applications/LosslessCut.app/Contents/Resources"
+    else
+      "share/losslesscut";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
@@ -98,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Hard-code resources path
     for f in src/main/ffmpeg.ts src/main/i18nCommon.ts; do
       substituteInPlace "$f" \
-        --replace-fail process.resourcesPath "'$out/share/losslesscut/'"
+        --replace-fail process.resourcesPath "'$out/${resourcesDir}/'"
     done
     catchUnreplacedFiles process.resourcesPath --include="*.ts" --include="*.tsx" src
   '';
@@ -118,9 +124,12 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     copyDesktopItems
     imagemagick
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
   ];
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
       name = "losslesscut";
       desktopName = "LosslessCut";
@@ -193,7 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
     yarn electron-builder \
       --dir \
       -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
+      -c.electronVersion=${electron.version} \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}
 
     runHook postBuild
   '';
@@ -201,24 +211,43 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/applications
+    mkdir -p $out/bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/applications
 
-    cp -a dist/*-unpacked/resources $out/share/losslesscut
-
-    ln -s -t $out/share/losslesscut/ ${lib.getExe' ffmpeg-headless "ffmpeg"} ${lib.getExe' ffmpeg-headless "ffprobe"}
+    cp -a dist/*-unpacked/resources $out/${resourcesDir}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
 
+    mv dist/mac*/LosslessCut.app $out/Applications/
+  ''
+  + ''
+    ln -s -t $out/${resourcesDir}/ ${lib.getExe' ffmpeg-headless "ffmpeg"} ${lib.getExe' ffmpeg-headless "ffprobe"}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     makeWrapper ${lib.getExe electron} $out/bin/losslesscut \
-      --add-flags $out/share/losslesscut/app.asar \
+      --add-flags $out/${resourcesDir}/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
     for size in 16 24 32 48 64 128 256 512; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
       magick src/renderer/src/icon.svg -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/losslesscut.png
     done
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeWrapper $out/Applications/LosslessCut.app/Contents/MacOS/LosslessCut $out/bin/losslesscut
+  ''
+  + ''
     runHook postInstall
   '';
 
+  # Stripping the Electron frameworks breaks them
+  stripDebugList = lib.optionals stdenv.hostPlatform.isDarwin [
+    "Applications/LosslessCut.app/Contents/MacOS"
+  ];
+
   __structuredAttrs = true;
 
   passthru.updateScript = ./update.sh;
@@ -229,8 +258,6 @@ stdenv.mkDerivation (finalAttrs: {
     ${if finalAttrs.src.tag != null then "changelog" else null} =
       "https://github.com/mifi/lossless-cut/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
-    # electron-builder needs `codesign` for ad-hoc signing on darwin
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       shelvacu
       ShamrockLee

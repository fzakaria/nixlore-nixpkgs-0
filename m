From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vital: cleanup, add desktop item
Date: Thu, 23 Oct 2025 12:31:00 +0000
Message-ID: <454877.patch.d2975943120a@nixpkgs.nixlore.dev>
In-Reply-To: <454877@nixpkgs.nixlore.dev>
References: <454877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454877/commits/d2975943120a5ac1fe8bd4d52119463e0c46e110
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vital/package.nix | 38 ++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index e52b265c8bb7..1cf7b72c8a62 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchzip,
+  fetchurl,
   autoPatchelfHook,
   makeBinaryWrapper,
-
   alsa-lib,
   libjack2,
   curl,
@@ -12,8 +12,15 @@
   libGL,
   freetype,
   zenity,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
-
+let
+  icon = fetchurl {
+    url = "https://vital.audio/images/apple_touch_icon.png";
+    hash = "sha256-NZ/AQ2gjBXUPUj3ITbowD7HuxRmEDuATOWidLqLNrww=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vital";
   version = "1.5.5";
@@ -24,10 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
     }/VitalInstaller.zip";
     hash = "sha256-hCwXSUiBB0YpQ1oN6adLprwAoel6f72tBG5fEb61OCI=";
   };
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "vital";
+      desktopName = "Vital";
+      comment = "Spectral warping wavetable synth";
+      icon = "Vital";
+      exec = "Vital";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
 
   nativeBuildInputs = [
     autoPatchelfHook
     makeBinaryWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -46,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    install -Dm444 ${icon} $out/share/pixmaps/Vital.png
+
     # copy each output to its destination (individually)
     mkdir -p $out/{bin,lib/{clap,vst,vst3}}
     for f in bin/Vital lib/{clap/Vital.clap,vst/Vital.so,vst3/Vital.vst3}; do
@@ -68,15 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Spectral warping wavetable synth";
     homepage = "https://vital.audio/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = with licenses; [
-      unfree # https://vital.audio/eula/
-    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree; # https://vital.audio/eula/
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ PowerUser64 ];
+    maintainers = with lib.maintainers; [ PowerUser64 ];
     mainProgram = "Vital";
   };
 })

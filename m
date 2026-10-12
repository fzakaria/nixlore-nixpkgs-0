From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] osmium: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:31 +0000
Message-ID: <573090.patch.d039a6d8cbd7@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/d039a6d8cbd7756d88150c417e1359e8ddc4f28f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 38 ++++++++++++++++--------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index d907dfdb3dad..1ce500cd6955 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   lib,
   makeDesktopItem,
+  copyDesktopItems,
   makeShellWrapper,
   autoPatchelfHook,
   libgcc,
@@ -29,18 +30,19 @@
   alsa-lib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "osmium";
   version = "0.0.42-alpha";
 
   src = fetchurl {
-    url = "https://updater.osmium.chat/Osmium-${version}-x64.tar.gz";
+    url = "https://updater.osmium.chat/Osmium-${finalAttrs.version}-x64.tar.gz";
     hash = "sha256-AI9hrCHa0gfI/m7zGUzAagyypgfKSgm2cVnn9LH1I0g=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
     makeShellWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -96,24 +98,24 @@ stdenv.mkDerivation rec {
 
     ln -s $out/opt/resources/assets/icons/1024x1024.png $out/share/icons/osmium.png
 
-    ln -s "$desktopItem/share/applications" $out/share
-
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "osmium";
-    exec = "osmium";
-    icon = "osmium";
-    desktopName = "Osmium";
-    genericName = "A globally distributed community messaging and voice/video platform.";
-    categories = [
-      "Network"
-      "InstantMessaging"
-    ];
-    mimeTypes = [ "x-scheme-handler/osmium" ];
-    startupWMClass = "Osmium";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "osmium";
+      exec = "osmium";
+      icon = "osmium";
+      desktopName = "Osmium";
+      genericName = "A globally distributed community messaging and voice/video platform.";
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
+      mimeTypes = [ "x-scheme-handler/osmium" ];
+      startupWMClass = "Osmium";
+    })
+  ];
 
   passthru = {
     updateScript = ./update.sh;
@@ -132,4 +134,4 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})

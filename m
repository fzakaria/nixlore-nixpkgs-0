From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] ccemux: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:22 +0000
Message-ID: <565437.patch.cad7e9509122@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/cad7e9509122e434595a6f335d84975e9c1d3e33
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccemux/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cc/ccemux/package.nix b/pkgs/by-name/cc/ccemux/package.nix
index c7ff9f0a6b59..a39de58a3fb7 100644
--- a/pkgs/by-name/cc/ccemux/package.nix
+++ b/pkgs/by-name/cc/ccemux/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   jre,
   useCCTweaked ? true,
@@ -29,15 +30,6 @@ let
     url = "https://github.com/CCEmuX/CCEmuX/raw/${rev}/src/main/resources/img/icon.png";
     hash = "sha256-gqWURXaOFD/4aZnjmgtKb0T33NbrOdyRTMmLmV42q+4=";
   };
-  desktopItem = makeDesktopItem {
-    name = "CCEmuX";
-    exec = "ccemux";
-    icon = desktopIcon;
-    comment = "A modular ComputerCraft emulator";
-    desktopName = "CCEmuX";
-    genericName = "ComputerCraft Emulator";
-    categories = [ "Emulator" ];
-  };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,14 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
   src = jar;
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
   buildInputs = [ jre ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "CCEmuX";
+      exec = "ccemux";
+      icon = desktopIcon;
+      comment = "A modular ComputerCraft emulator";
+      desktopName = "CCEmuX";
+      genericName = "ComputerCraft Emulator";
+      categories = [ "Emulator" ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/{bin,share/ccemux}
-    cp -r ${desktopItem}/share/applications $out/share/applications
 
     install -D ${finalAttrs.src} $out/share/ccemux/ccemux.jar
     install -D ${desktopIcon} $out/share/icons/hicolor/256x256/apps/ccemux.png

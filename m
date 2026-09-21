From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/44] keepass: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:41 +0000
Message-ID: <565437.patch.6735497e8f88@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/6735497e8f8837236d6a9b02b5d6e5691f121fc5
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass/package.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index d248a4a4977c..5d6a05bd2433 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -15,6 +15,7 @@
   unixtools,
   glib,
   makeDesktopItem,
+  copyDesktopItems,
   plugins ? [ ],
 }:
 let
@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
     mono
     makeWrapper
+    copyDesktopItems
   ];
   buildInputs = [ icoutils ];
 
@@ -136,10 +138,6 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : "$binPaths" \
       --prefix LD_LIBRARY_PATH : "$dynlibPath"
 
-    # setup desktop item with icon
-    mkdir -p "$out/share/applications"
-    cp $desktopItem/share/applications/* $out/share/applications
-
     ${./extractWinRscIconsToStdFreeDesktopDir.sh} \
       "./Translation/TrlUtil/Resources/KeePass.ico" \
       '[^\.]+_[0-9]+_([0-9]+x[0-9]+)x[0-9]+\.png' \
@@ -151,16 +149,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "keepass";
-    exec = "keepass";
-    comment = "Password manager";
-    icon = "keepass";
-    desktopName = "Keepass";
-    genericName = "Password manager";
-    categories = [ "Utility" ];
-    mimeTypes = [ "application/x-keepass2" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "keepass";
+      exec = "keepass";
+      comment = "Password manager";
+      icon = "keepass";
+      desktopName = "Keepass";
+      genericName = "Password manager";
+      categories = [ "Utility" ];
+      mimeTypes = [ "application/x-keepass2" ];
+    })
+  ];
 
   meta = {
     description = "GUI password manager with strong cryptography";

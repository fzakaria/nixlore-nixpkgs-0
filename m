From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] smartsynchronize: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:56 +0000
Message-ID: <565437.patch.818e11cc3c78@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/818e11cc3c78ab7d32477170463db631b66f2690
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartsynchronize/package.nix | 37 +++++++++++---------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
index e0042ada9cbd..f9b9a6565317 100644
--- a/pkgs/by-name/sm/smartsynchronize/package.nix
+++ b/pkgs/by-name/sm/smartsynchronize/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeDesktopItem,
+  copyDesktopItems,
   openjdk21,
   gtk3,
   glib,
@@ -25,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F+Yrr029nPnnCvFEhIxgeXloyt2JRKSw8uOmVySWKzo=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    copyDesktopItems
+  ];
 
   buildInputs = [
     jre
@@ -59,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp -av ./lib $out/
     cp -av bin/smartsynchronize.sh $out/bin/smartsynchronize
 
-    cp -av $desktopItem/share/applications/* $out/share/applications/
     for icon_size in 32 48 64 128 256; do
         path=$icon_size'x'$icon_size
         icon=bin/smartsynchronize-$icon_size.png
@@ -72,20 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "smartsynchronize";
-    exec = "smartsynchronize";
-    comment = finalAttrs.meta.description;
-    icon = "smartsynchronize";
-    desktopName = "SmartSynchronize";
-    categories = [ "Development" ];
-    startupNotify = true;
-    startupWMClass = "smartsynchronize";
-    keywords = [
-      "compare"
-      "file manager"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "smartsynchronize";
+      exec = "smartsynchronize";
+      comment = finalAttrs.meta.description;
+      icon = "smartsynchronize";
+      desktopName = "SmartSynchronize";
+      categories = [ "Development" ];
+      startupNotify = true;
+      startupWMClass = "smartsynchronize";
+      keywords = [
+        "compare"
+        "file manager"
+      ];
+    })
+  ];
 
   meta = {
     description = "File Manager, File/Directory Compare";

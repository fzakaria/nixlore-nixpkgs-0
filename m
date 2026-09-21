From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] obsidian: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:28 +0000
Message-ID: <565437.patch.bce378037045@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/bce37803704512cc38fe8f33f45767b3a0b2b23c
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 6825518e27cc..6a479324ff4f 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   electron,
   makeDesktopItem,
+  copyDesktopItems,
   imagemagick,
   asar,
   autoPatchelfHook,
@@ -62,23 +63,11 @@ let
     hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
   };
 
-  desktopItem = makeDesktopItem {
-    name = "md.obsidian.Obsidian";
-    desktopName = "Obsidian";
-    startupWMClass = "md.obsidian.Obsidian";
-    comment = "Knowledge base";
-    icon = "obsidian";
-    exec = "obsidian %u";
-    categories = [ "Office" ];
-    mimeTypes = [ "x-scheme-handler/obsidian" ];
-  };
-
   linux = stdenv.mkDerivation {
     inherit
       pname
       version
       src
-      desktopItem
       icon
       meta
       ;
@@ -87,6 +76,19 @@ let
       makeWrapper
       imagemagick
       asar
+      copyDesktopItems
+    ];
+    desktopItems = [
+      (makeDesktopItem {
+        name = "md.obsidian.Obsidian";
+        desktopName = "Obsidian";
+        startupWMClass = "md.obsidian.Obsidian";
+        comment = "Knowledge base";
+        icon = "obsidian";
+        exec = "obsidian %u";
+        categories = [ "Office" ];
+        mimeTypes = [ "x-scheme-handler/obsidian" ];
+      })
     ];
     installPhase = ''
       runHook preInstall
@@ -107,8 +109,6 @@ let
       install -m 755 -D obsidian-cli $out/bin/obsidian-cli
       install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
       install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
-      install -m 444 -D "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
       for size in 16 24 32 48 64 128 256 512; do
         mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
         magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png

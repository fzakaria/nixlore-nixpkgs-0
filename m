From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/44] leo-editor: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:21 +0000
Message-ID: <565437.patch.ee3dc9d16654@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/ee3dc9d166545d40c7726378757fe5961763151a
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leo-editor/package.nix | 105 +++++++++++++------------
 1 file changed, 53 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/le/leo-editor/package.nix b/pkgs/by-name/le/leo-editor/package.nix
index b9bbf50dd86f..dca63e5d8d85 100644
--- a/pkgs/by-name/le/leo-editor/package.nix
+++ b/pkgs/by-name/le/leo-editor/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   libsForQt5,
 }:
 
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.wrapQtAppsHook
     makeWrapper
     python3
+    copyDesktopItems
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -32,55 +34,57 @@ stdenv.mkDerivation (finalAttrs: {
     docutils
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "leo-editor";
-    exec = "leo %U";
-    icon = "leoapp32";
-    type = "Application";
-    comment = finalAttrs.meta.description;
-    desktopName = "Leo";
-    genericName = "Text Editor";
-    categories = [
-      "Application"
-      "Development"
-      "IDE"
-    ];
-    startupNotify = false;
-    mimeTypes = [
-      "text/plain"
-      "text/asp"
-      "text/x-c"
-      "text/x-script.elisp"
-      "text/x-fortran"
-      "text/html"
-      "application/inf"
-      "text/x-java-source"
-      "application/x-javascript"
-      "application/javascript"
-      "text/ecmascript"
-      "application/x-ksh"
-      "text/x-script.ksh"
-      "application/x-tex"
-      "text/x-script.rexx"
-      "text/x-pascal"
-      "text/x-script.perl"
-      "application/postscript"
-      "text/x-script.scheme"
-      "text/x-script.guile"
-      "text/sgml"
-      "text/x-sgml"
-      "application/x-bsh"
-      "application/x-sh"
-      "application/x-shar"
-      "text/x-script.sh"
-      "application/x-tcl"
-      "text/x-script.tcl"
-      "application/x-texinfo"
-      "application/xml"
-      "text/xml"
-      "text/x-asm"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "leo-editor";
+      exec = "leo %U";
+      icon = "leoapp32";
+      type = "Application";
+      comment = finalAttrs.meta.description;
+      desktopName = "Leo";
+      genericName = "Text Editor";
+      categories = [
+        "Application"
+        "Development"
+        "IDE"
+      ];
+      startupNotify = false;
+      mimeTypes = [
+        "text/plain"
+        "text/asp"
+        "text/x-c"
+        "text/x-script.elisp"
+        "text/x-fortran"
+        "text/html"
+        "application/inf"
+        "text/x-java-source"
+        "application/x-javascript"
+        "application/javascript"
+        "text/ecmascript"
+        "application/x-ksh"
+        "text/x-script.ksh"
+        "application/x-tex"
+        "text/x-script.rexx"
+        "text/x-pascal"
+        "text/x-script.perl"
+        "application/postscript"
+        "text/x-script.scheme"
+        "text/x-script.guile"
+        "text/sgml"
+        "text/x-sgml"
+        "application/x-bsh"
+        "application/x-sh"
+        "application/x-shar"
+        "text/x-script.sh"
+        "application/x-tcl"
+        "text/x-script.tcl"
+        "application/x-texinfo"
+        "application/xml"
+        "text/xml"
+        "text/x-asm"
+      ];
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -88,9 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/share/icons/hicolor/32x32/apps"
     cp leo/Icons/leoapp32.png "$out/share/icons/hicolor/32x32/apps"
 
-    mkdir -p "$out/share/applications"
-    cp $desktopItem/share/applications/* $out/share/applications
-
     mkdir -p $out/share/leo-editor
     mv * $out/share/leo-editor
 

From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] jpexs: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:43 +0000
Message-ID: <565437.patch.32c63f3aa64d@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/32c63f3aa64d383b488aeb2200c6de28f9c2f906
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpexs/package.nix | 37 ++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 3a497d601d8e..439156f8c6b4 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   jdk8,
 }:
 
@@ -19,7 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -30,25 +34,28 @@ stdenv.mkDerivation (finalAttrs: {
     cp ffdec.jar $out/share/ffdec
     cp -r lib $out/share/ffdec
     cp icon.png $out/share/icons/hicolor/512x512/apps/ffdec.png
-    cp -r ${finalAttrs.desktopItem}/share/applications $out/share
 
     makeWrapper ${jdk8}/bin/java $out/bin/ffdec \
       --add-flags "-jar $out/share/ffdec/ffdec.jar"
+
+    runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem rec {
-    name = "ffdec";
-    exec = name;
-    icon = name;
-    desktopName = "JPEXS Free Flash Decompiler";
-    genericName = "Flash Decompiler";
-    comment = finalAttrs.meta.description;
-    categories = [
-      "Development"
-      "Java"
-    ];
-    startupWMClass = "com-jpexs-decompiler-flash-gui-Main";
-  };
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "ffdec";
+      exec = name;
+      icon = name;
+      desktopName = "JPEXS Free Flash Decompiler";
+      genericName = "Flash Decompiler";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Development"
+        "Java"
+      ];
+      startupWMClass = "com-jpexs-decompiler-flash-gui-Main";
+    })
+  ];
 
   meta = {
     description = "Flash SWF decompiler and editor";

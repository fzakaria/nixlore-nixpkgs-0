From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/44] scid-vs-pc: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:47 +0000
Message-ID: <565437.patch.7e258ac04d0d@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/7e258ac04d0d49ee5d8edb6f015fca6895465b06
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scid-vs-pc/package.nix | 31 +++++++++++++-------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
index da02305d4768..f72a0d655e5b 100644
--- a/pkgs/by-name/sc/scid-vs-pc/package.nix
+++ b/pkgs/by-name/sc/scid-vs-pc/package.nix
@@ -9,6 +9,7 @@
   makeWrapper,
   which,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
 tcl.mkTclDerivation (finalAttrs: {
@@ -28,6 +29,7 @@ tcl.mkTclDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     which
+    copyDesktopItems
   ];
   buildInputs = [
     bashNonInteractive
@@ -46,24 +48,23 @@ tcl.mkTclDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/applications
-    cp $desktopItem/share/applications/* $out/share/applications/
-
     install -D icons/scid.png "$out"/share/icons/hicolor/128x128/apps/scid.png
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "scid-vs-pc";
-    desktopName = "Scid vs. PC";
-    genericName = "Chess Database";
-    comment = finalAttrs.meta.description;
-    icon = "scid";
-    exec = "scid";
-    categories = [
-      "Game"
-      "BoardGame"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "scid-vs-pc";
+      desktopName = "Scid vs. PC";
+      genericName = "Chess Database";
+      comment = finalAttrs.meta.description;
+      icon = "scid";
+      exec = "scid";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+    })
+  ];
 
   meta = {
     description = "Chess database with play and training functionality";

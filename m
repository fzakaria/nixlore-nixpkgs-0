From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] hottext: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:17 +0000
Message-ID: <565437.patch.21ef1c010bda@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/21ef1c010bda9fe51ff5a0ccd2d99a19d50f17dc
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hottext/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ho/hottext/package.nix b/pkgs/by-name/ho/hottext/package.nix
index 4519aaf47873..3241b0c391a3 100644
--- a/pkgs/by-name/ho/hottext/package.nix
+++ b/pkgs/by-name/ho/hottext/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNimPackage,
   fetchFromSourcehut,
+  copyDesktopItems,
   gentium-plus,
   makeDesktopItem,
 }:
@@ -21,17 +22,19 @@ buildNimPackage (finalAttrs: {
 
   env.HOTTEXT_FONT_PATH = "${gentium-plus}/share/fonts/truetype/GentiumPlus-Regular.ttf";
 
-  desktopItem = makeDesktopItem {
-    categories = [ "Utility" ];
-    comment = finalAttrs.meta.description;
-    desktopName = "hottext";
-    exec = "hottext";
-    name = "hottext";
-  };
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
 
-  postInstall = ''
-    cp -r $desktopItem/* $out
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [ "Utility" ];
+      comment = finalAttrs.meta.description;
+      desktopName = "hottext";
+      exec = "hottext";
+      name = "hottext";
+    })
+  ];
 
   meta = finalAttrs.src.meta // {
     description = "Simple RSVP speed-reading utility";

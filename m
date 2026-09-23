From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] apotris: actually install desktop file
Date: Wed, 23 Sep 2026 12:20:36 +0000
Message-ID: <566170.patch.cc5a77d2da82@nixpkgs.nixlore.dev>
In-Reply-To: <566170@nixpkgs.nixlore.dev>
References: <566170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566170/commits/cc5a77d2da8297b4dee3b2e1f0894d0d2fcbe2ef
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apotris/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 9eb49286d147..30bea99643e6 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -22,6 +22,7 @@
   libxi,
   libxscrnsaver,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     xxd
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -70,15 +72,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
-  desktopItem = makeDesktopItem {
-    name = "Apotris";
-    exec = "Apotris";
-    comment = "A block stacking game";
-    desktopName = "Apotris";
-    categories = [
-      "Game"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Apotris";
+      exec = "Apotris";
+      comment = "A block stacking game";
+      desktopName = "Apotris";
+      categories = [
+        "Game"
+      ];
+    })
+  ];
 
   meta = {
     description = "Block stacking game";

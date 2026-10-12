From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] jdiskreport: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:14 +0000
Message-ID: <573090.patch.99924d2c8972@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/99924d2c89722fdf2964e099ae893613c425cc02
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdiskreport/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/jd/jdiskreport/package.nix b/pkgs/by-name/jd/jdiskreport/package.nix
index c1766867a0ab..2cf9ffe6ed2e 100644
--- a/pkgs/by-name/jd/jdiskreport/package.nix
+++ b/pkgs/by-name/jd/jdiskreport/package.nix
@@ -8,22 +8,13 @@
   copyDesktopItems,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    desktopName = "JDiskReport";
-    genericName = "A graphical utility to visualize disk usage";
-    categories = [ "Utility" ];
-    exec = "jdiskreport";
-    name = "jdiskreport";
-  };
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jdiskreport";
   version = "1.4.1";
 
   src = fetchurl {
     url = "https://www.jgoodies.com/download/jdiskreport/jdiskreport-${
-      lib.replaceStrings [ "." ] [ "_" ] version
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
     sha256 = "0d5mzkwsbh9s9b1vyvpaawqc09b0q41l2a7pmwf7386b1fsx6d58";
   };
@@ -54,7 +45,15 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  desktopItems = [ desktopItem ];
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "JDiskReport";
+      genericName = "A graphical utility to visualize disk usage";
+      categories = [ "Utility" ];
+      exec = "jdiskreport";
+      name = "jdiskreport";
+    })
+  ];
 
   meta = {
     homepage = "http://www.jgoodies.com/freeware/jdiskreport/";
@@ -67,4 +66,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ kylesferrazza ];
     mainProgram = "jdiskreport";
   };
-}
+})

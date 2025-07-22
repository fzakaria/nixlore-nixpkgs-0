From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xp-pen-deco: refactor package definitions
Date: Tue, 22 Jul 2025 18:51:36 +0000
Message-ID: <427534.patch.1313b0fff077@nixpkgs.nixlore.dev>
In-Reply-To: <427534@nixpkgs.nixlore.dev>
References: <427534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427534/commits/1313b0fff0770e885af88e0fa52abcf46c15f596
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xp-pen-deco-01-v2-driver: update to stable URL

xp-pen-deco-01-v2-driver: add finalattrs
---
 .../xp/xp-pen-deco-01-v2-driver/package.nix   | 29 +++++++++----------
 pkgs/top-level/qt5-packages.nix               |  2 --
 2 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/xp/xp-pen-deco-01-v2-driver/package.nix b/pkgs/by-name/xp/xp-pen-deco-01-v2-driver/package.nix
index c983b0cfa89a..f61d6bd035d9 100644
--- a/pkgs/by-name/xp/xp-pen-deco-01-v2-driver/package.nix
+++ b/pkgs/by-name/xp/xp-pen-deco-01-v2-driver/package.nix
@@ -7,8 +7,7 @@
   libGL,
   xorg,
   makeWrapper,
-  qtx11extras,
-  wrapQtAppsHook,
+  libsForQt5,
   autoPatchelfHook,
   libX11,
   libXtst,
@@ -20,18 +19,18 @@
 let
   dataDir = "var/lib/xppend1v2";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xp-pen-deco-01-v2-driver";
-  version = "3.4.9-231023";
+  version = "4.0.7-250117";
 
   src = fetchzip {
-    url = "https://www.xp-pen.com/download/file/id/1936/pid/440/ext/gz.html#.tar.gz";
-    name = "xp-pen-deco-01-v2-driver-${version}.tar.gz";
-    sha256 = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
+    url = "https://archive.org/download/xppen-linux-${finalAttrs.version}.tar/XPPenLinux${finalAttrs.version}.tar.gz";
+    name = "xp-pen-deco-01-v2-driver-${finalAttrs.version}.tar.gz";
+    hash = "sha256-sH05Qquo2u0npSlv8Par/mn1w/ESO9g42CCGwBauHhU=";
   };
 
   nativeBuildInputs = [
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
     autoPatchelfHook
     makeWrapper
   ];
@@ -50,14 +49,14 @@ stdenv.mkDerivation rec {
     glibc
     libGL
     (lib.getLib stdenv.cc.cc)
-    qtx11extras
+    libsForQt5.qtx11extras
   ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/{opt,bin}
-    cp -r App/usr/lib/pentablet/{PenTablet,resource.rcc,conf} $out/opt
+    cp -r App/usr/lib/pentablet/{PenTablet,conf} $out/opt
     chmod +x $out/opt/PenTablet
     cp -r App/lib $out/lib
     sed -i 's#usr/lib/pentablet#${dataDir}#g' $out/opt/PenTablet
@@ -72,12 +71,12 @@ stdenv.mkDerivation rec {
       --run 'if [ ! -d /${dataDir} ]; then mkdir -p /${dataDir}; cp -r '$out'/opt/conf /${dataDir}; chmod u+w -R /${dataDir}; fi'
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.xp-pen.com/product/461.html";
     description = "Drivers for the XP-PEN Deco 01 v2 drawing tablet";
     platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ virchau13 ];
-    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ virchau13 ];
+    license = lib.licenses.unfree;
   };
-}
+})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index e4d3d4582ab0..185e88c93edb 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -319,8 +319,6 @@ makeScopeWithSplicing' {
 
         timed = callPackage ../applications/system/timed { };
 
-        xp-pen-deco-01-v2-driver = callPackage ../os-specific/linux/xp-pen-drivers/deco-01-v2 { };
-
         xp-pen-g430-driver = callPackage ../os-specific/linux/xp-pen-drivers/g430 { };
 
         xwaylandvideobridge = callPackage ../tools/wayland/xwaylandvideobridge { };

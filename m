From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xp-pen-g430-driver: migrate to by-name
Date: Tue, 22 Jul 2025 21:41:53 +0000
Message-ID: <427572.patch.2dd1736503ac@nixpkgs.nixlore.dev>
In-Reply-To: <427572@nixpkgs.nixlore.dev>
References: <427572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427572/commits/2dd1736503acc89e3138e517427ad594af39963c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xp-pen-g430-driver: refactor package definitions
---
 .../by-name/xp/xp-pen-g430-driver/package.nix | 51 ++++++++++++++++++
 .../linux/xp-pen-drivers/g430/default.nix     | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/qt5-packages.nix               |  2 -
 4 files changed, 51 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/xp/xp-pen-g430-driver/package.nix
 delete mode 100644 pkgs/os-specific/linux/xp-pen-drivers/g430/default.nix

diff --git a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
new file mode 100644
index 000000000000..525630a6153c
--- /dev/null
+++ b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  libusb1,
+  libX11,
+  libXtst,
+  qt5,
+  libglvnd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xp-pen-g430-driver";
+  version = "1.2.13.1";
+
+  src = fetchzip {
+    url = "https://archive.org/download/linux-pentablet-v-1.2.13.1.tar.gz-20200428/Linux_Pentablet_V1.2.13.1.tar.gz%2820200428%29.zip/Linux_Pentablet_V1.2.13.1.tar.gz";
+    name = "xp-pen-g430-driver-${version}.tar.gz";
+    hash = "sha256-Wavf4EAzR/NX3GOfdAEdFX08gkD03FVvAkIl37Zmipc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libusb1
+    libX11
+    libXtst
+    qt5.qtbase
+    libglvnd
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp Pentablet_Driver $out/bin/pentablet-driver
+    cp config.xml $out/bin/config.xml
+  '';
+
+  meta = {
+    homepage = "https://www.xp-pen.com/download-46.html";
+    description = "Driver for XP-PEN Pentablet drawing tablets";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/g430/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/g430/default.nix
deleted file mode 100644
index f316217cf347..000000000000
--- a/pkgs/os-specific/linux/xp-pen-drivers/g430/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchzip,
-  autoPatchelfHook,
-  libusb1,
-  libX11,
-  libXtst,
-  qtbase,
-  libglvnd,
-}:
-
-mkDerivation rec {
-  pname = "xp-pen-g430-driver";
-  version = "1.2.13.1";
-
-  src =
-    fetchzip {
-      url = "https://download01.xp-pen.com/file/2020/04/Linux_Pentablet_V${version}.tar.gz(20200428).zip";
-      sha256 = "1r423hcpi26v82pzl59br1zw5vablikclqsy6mcqi0v5p84hfrdd";
-    }
-    + /Linux_Pentablet_V1.2.13.1.tar.gz;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    libusb1
-    libX11
-    libXtst
-    qtbase
-    libglvnd
-    (lib.getLib stdenv.cc.cc)
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp Pentablet_Driver $out/bin/pentablet-driver
-    cp config.xml $out/bin/config.xml
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.xp-pen.com/download-46.html";
-    description = "Driver for XP-PEN Pentablet drawing tablets";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..c87c1222a9cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16409,8 +16409,6 @@ with pkgs;
 
   xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
 
-  xp-pen-g430-driver = libsForQt5.xp-pen-g430-driver;
-
   newlib = callPackage ../development/misc/newlib {
     stdenv = stdenvNoLibc;
   };
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index e4d3d4582ab0..2453bc438f00 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -321,8 +321,6 @@ makeScopeWithSplicing' {
 
         xp-pen-deco-01-v2-driver = callPackage ../os-specific/linux/xp-pen-drivers/deco-01-v2 { };
 
-        xp-pen-g430-driver = callPackage ../os-specific/linux/xp-pen-drivers/g430 { };
-
         xwaylandvideobridge = callPackage ../tools/wayland/xwaylandvideobridge { };
       }
     ))

From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita6: init at 6.0.0-prealpha-5a2359089a
Date: Tue, 16 Dec 2025 11:29:23 +0000
Message-ID: <471326.patch.f2223e7b5546@nixpkgs.nixlore.dev>
In-Reply-To: <471326@nixpkgs.nixlore.dev>
References: <471326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471326/commits/f2223e7b554631913e17285e354c16ba590b1b8b
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 39 +++++++++++++--------
 pkgs/by-name/kr/krita/package.nix           |  1 -
 pkgs/by-name/kr/krita6/package.nix          | 26 ++++++++++++++
 3 files changed, 51 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/kr/krita6/package.nix

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 5d84ecc43ffb..5bfbaae6b559 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -15,6 +15,7 @@
   gsl,
   ilmbase,
   immer,
+  kdePackages,
   kseexpr,
   lager,
   lcms2,
@@ -34,6 +35,7 @@
   python3Packages,
   xsimd,
   zug,
+  isQt6 ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -59,7 +61,7 @@ stdenv.mkDerivation rec {
     extra-cmake-modules
     pkg-config
     python3Packages.sip
-    libsForQt5.wrapQtAppsHook
+    (if isQt6 then kdePackages else libsForQt5).wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -75,7 +77,6 @@ stdenv.mkDerivation rec {
     lager
     libaom
     libheif
-
     giflib
     libjxl
     openjpeg
@@ -84,15 +85,13 @@ stdenv.mkDerivation rec {
     curl
     ilmbase
     immer
-    kseexpr
     libmypaint
     libunibreak
     libwebp
     SDL2
     zug
-    python3Packages.pyqt5
   ]
-  ++ (with libsForQt5; [
+  ++ (with (if isQt6 then kdePackages else libsForQt5); [
     breeze-icons
     karchive
     kcompletion
@@ -109,11 +108,16 @@ stdenv.mkDerivation rec {
     mlt
     poppler
     qtmultimedia
-    qtx11extras
     quazip
-
-    # TODO: reenable libkdcraw when migrating to Qt6, see #430298
-    # libkdcraw
+  ])
+  ++ (lib.optionals isQt6 [
+    kdePackages.libkdcraw # qt5 version has been removed from nixpkgs
+    python3Packages.pyqt6
+  ])
+  ++ (lib.optionals (!isQt6) [
+    libsForQt5.qtx11extras # qt5 only
+    kseexpr # qt6 version not available in nixpkgs yet
+    python3Packages.pyqt5
   ]);
 
   env.NIX_CFLAGS_COMPILE = toString (lib.optional stdenv.cc.isGNU "-Wno-deprecated-copy");
@@ -142,11 +146,18 @@ stdenv.mkDerivation rec {
 
   cmakeBuildType = "RelWithDebInfo";
 
-  cmakeFlags = [
-    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
-    "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
-    "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=ON"
-  ];
+  cmakeFlags =
+    if isQt6 then
+      [
+        "-DBUILD_WITH_QT6=ON"
+        "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=OFF" # Does not support qt6 build yet
+      ]
+    else
+      [
+        "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
+        "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
+        "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=ON"
+      ];
 
   meta = {
     description = "Free and open source painting application";
diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
index cbffba055acc..c49ce3fa4a8b 100644
--- a/pkgs/by-name/kr/krita/package.nix
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  libsForQt5,
   symlinkJoin,
   krita-plugin-gmic,
   binaryPlugins ? [
diff --git a/pkgs/by-name/kr/krita6/package.nix b/pkgs/by-name/kr/krita6/package.nix
new file mode 100644
index 000000000000..b9da25e038c5
--- /dev/null
+++ b/pkgs/by-name/kr/krita6/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitLab,
+  symlinkJoin,
+  binaryPlugins ? [
+    # TODO: Add Qt6 version of krita-plugin-gmic
+  ],
+  krita,
+  krita-unwrapped,
+}:
+krita.override {
+  krita-unwrapped = (krita-unwrapped.override { isQt6 = true; }).overrideAttrs (
+    finalAttrs: _: {
+      version = "6.0.0-prealpha-5a2359089a";
+      src = fetchFromGitLab {
+        domain = "invent.kde.org";
+        owner = "graphics";
+        repo = "krita";
+        rev = "5a2359089a0b24f67c548cf7a3ce820bc3f930f0";
+        hash = "sha256-SsFD0fuGRYWETcYByET9LUpYM1aoahTWqN1/rUBWAw4=";
+      };
+      patches = [ ];
+    }
+  );
+  inherit binaryPlugins;
+}

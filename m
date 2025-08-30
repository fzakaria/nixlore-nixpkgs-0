From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrooge: switch to qt6
Date: Sat, 30 Aug 2025 10:50:09 +0000
Message-ID: <438581.patch.a3541b713860@nixpkgs.nixlore.dev>
In-Reply-To: <438581@nixpkgs.nixlore.dev>
References: <438581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438581/commits/a3541b7138600a13ad9d57c6a9bfd21141b76cf1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from qt5 to qt6. Fixes depending on the insecure qt5 qtwebengine.
---
 pkgs/applications/office/skrooge/default.nix | 29 ++++++++++----------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
index bc526578fdbb..c624590d8c3b 100644
--- a/pkgs/applications/office/skrooge/default.nix
+++ b/pkgs/applications/office/skrooge/default.nix
@@ -1,35 +1,35 @@
 {
-  mkDerivation,
+  stdenv,
   lib,
   fetchurl,
   cmake,
   extra-cmake-modules,
+  pkg-config,
   qtwebengine,
-  qtscript,
+  qt5compat,
   grantlee,
-  qtxmlpatterns,
+  wrapQtAppsHook,
   kxmlgui,
   kwallet,
   kparts,
   kdoctools,
   kjobwidgets,
-  kdesignerplugin,
   kiconthemes,
   knewstuff,
   sqlcipher,
-  qca-qt5,
-  kactivities,
+  qca,
+  plasma-activities,
   karchive,
   kguiaddons,
   knotifyconfig,
   krunner,
+  ktexttemplate,
   kwindowsystem,
   libofx,
   shared-mime-info,
-  qtquickcontrols2,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "skrooge";
   version = "25.4.0";
 
@@ -41,32 +41,32 @@ mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    pkg-config
     kdoctools
     shared-mime-info
+    wrapQtAppsHook
   ];
 
   buildInputs = [
     qtwebengine
-    qtscript
+    qt5compat
     grantlee
     kxmlgui
     kwallet
     kparts
-    qtxmlpatterns
     kjobwidgets
-    kdesignerplugin
     kiconthemes
     knewstuff
     sqlcipher
-    qca-qt5
-    kactivities
+    qca
+    plasma-activities
     karchive
     kguiaddons
     knotifyconfig
     krunner
+    ktexttemplate
     kwindowsystem
     libofx
-    qtquickcontrols2
   ];
 
   # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
@@ -76,6 +76,7 @@ mkDerivation rec {
     "-DSKG_DESIGNER=OFF"
     "-DSKG_WEBENGINE=ON"
     "-DSKG_WEBKIT=OFF"
+    "-DBUILD_WITH_QT6=ON"
     "-DBUILD_TESTS=ON"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66ee99867806..fc05507aba10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13073,7 +13073,7 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  skrooge = libsForQt5.callPackage ../applications/office/skrooge { };
+  skrooge = kdePackages.callPackage ../applications/office/skrooge { };
 
   soci = callPackage ../development/libraries/soci { };
 

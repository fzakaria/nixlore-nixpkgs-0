From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] skrooge: switch to Qt6
Date: Fri, 22 Aug 2025 08:03:27 +0000
Message-ID: <435812.patch.a3192abffff0@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/a3192abffff03121a776927815f7f3b645332a75
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/skrooge/default.nix | 35 ++++++++++----------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
index bc526578fdbb..884f2ff7bc77 100644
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
+  qtbase,
+  wrapQtAppsHook,
   qtwebengine,
-  qtscript,
   grantlee,
-  qtxmlpatterns,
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
 
@@ -42,37 +42,38 @@ mkDerivation rec {
     cmake
     extra-cmake-modules
     kdoctools
+    pkg-config
     shared-mime-info
+    wrapQtAppsHook
   ];
 
   buildInputs = [
+    qtbase
     qtwebengine
-    qtscript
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
 
-  # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
-  # This is needed ONLY for developers. So NOT NEEDED for end user.
-  # Source: https://forum.kde.org/viewtopic.php?f=210&t=143375#p393675
   cmakeFlags = [
+    "-DQT_MAJOR_VERSION=6"
+    # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
+    # This is needed ONLY for developers. So NOT NEEDED for end user.
+    # Source: https://forum.kde.org/viewtopic.php?f=210&t=143375#p393675
     "-DSKG_DESIGNER=OFF"
     "-DSKG_WEBENGINE=ON"
     "-DSKG_WEBKIT=OFF"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c482df87bb2..bb43f819e2c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13039,7 +13039,7 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  skrooge = libsForQt5.callPackage ../applications/office/skrooge { };
+  skrooge = kdePackages.callPackage ../applications/office/skrooge { };
 
   soci = callPackage ../development/libraries/soci { };
 

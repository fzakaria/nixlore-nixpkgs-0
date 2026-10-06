From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP qtorganizer-mkcal: Port to Qt6
Date: Tue, 06 Oct 2026 17:48:01 +0000
Message-ID: <570955.patch.86fff23bc984@nixpkgs.nixlore.dev>
In-Reply-To: <570955@nixpkgs.nixlore.dev>
References: <570955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570955/commits/86fff23bc984267480c66717d5d6b4dd45202988
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Header changes in Qt6 qtpim, needs a proper patch.
---
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix | 40 ++++++++++++++-----
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
index 15451c6981c4..50a780fff173 100644
--- a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
   cmake,
   kdePackages,
-  libsForQt5,
+  qt6Packages,
   mkcal,
   pkg-config,
   tzdata,
@@ -22,10 +22,28 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vycfq5meq+u7Ntv0n1XrcqlZfjU7flfQAi17vZId6Ww=";
   };
 
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/qt5/plugins' 'DESTINATION ''${CMAKE_INSTALL_PREFIX}/${libsForQt5.qtbase.qtPluginPrefix}'
-  '';
+  postPatch =
+    # Use Qt6 things
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'QT_MIN_VERSION "5.6.0"' 'QT_MIN_VERSION "6.0.0"' \
+        --replace-fail 'libmkcal-qt5' 'libmkcal-qt6'
+
+      substituteInPlace CMakeLists.txt src/CMakeLists.txt tests/CMakeLists.txt \
+        --replace-fail 'Qt5' 'Qt6' \
+        --replace-fail 'KF5' 'KF6'
+    ''
+    # Adapt to Qt6 changes
+    + ''
+      substituteInPlace src/mkcalworker.h \
+        --replace-fail \
+          'QList<QtOrganizer::QOrganizerCollection> collections(QtOrganizer::QOrganizerManager::Error *error) const override' \
+          'QList<QtOrganizer::QOrganizerCollection> collections(QtOrganizer::QOrganizerManager::Error *error) override'
+    ''
+    + ''
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/qt5/plugins' 'DESTINATION ''${CMAKE_INSTALL_PREFIX}/${qt6Packages.qtbase.qtPluginPrefix}'
+    '';
 
   strictDeps = true;
 
@@ -36,11 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    kdePackages.extra-cmake-modules
     mkcal
   ]
-  ++ (with libsForQt5; [
-    __internalKF5.kcalendarcore
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    kcalendarcore
+  ])
+  ++ (with qt6Packages; [
     qtbase
     qtpim
   ]);
@@ -61,8 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       export QT_QPA_PLATFORM=minimal
       export QT_PLUGIN_PATH=${
-        listToQtVar libsForQt5.qtbase.qtPluginPrefix (
-          with libsForQt5;
+        listToQtVar qt6Packages.qtbase.qtPluginPrefix (
+          with qt6Packages;
           [
             qtbase
             qtpim

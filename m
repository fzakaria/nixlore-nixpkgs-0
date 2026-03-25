From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openmodelica: port from Qt5 to Qt6
Date: Wed, 25 Mar 2026 18:50:51 +0000
Message-ID: <503463.patch.69574a771f2c@nixpkgs.nixlore.dev>
In-Reply-To: <503463@nixpkgs.nixlore.dev>
References: <503463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503463/commits/69574a771f2cb1811bb1a46c50930ace28cc6c19
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5's qtwebengine is marked insecure due to being based on unmaintained
Chromium with numerous CVEs. Switch to Qt6's qtwebengine which is
actively maintained.

- Switch from libsForQt5 to qt6 package set
- omedit: remove webkit-to-webengine patches (upstream .pri already
  handles Qt6 natively), replace qtxmlpatterns with qt5compat
- omplot: add qt5compat dependency needed for Qt6
---
 .../science/misc/openmodelica/default.nix       |  4 ++--
 .../misc/openmodelica/omedit/default.nix        | 17 ++---------------
 .../misc/openmodelica/omplot/default.nix        |  5 +++++
 3 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/misc/openmodelica/default.nix b/pkgs/applications/science/misc/openmodelica/default.nix
index ece043751cdc..5f2a9aeae7b3 100644
--- a/pkgs/applications/science/misc/openmodelica/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/default.nix
@@ -1,14 +1,14 @@
 {
   lib,
   newScope,
-  libsForQt5,
+  qt6,
   clangStdenv,
 }:
 lib.makeScope newScope (
   self:
   let
     callPackage = self.newScope { stdenv = clangStdenv; };
-    callQtPackage = self.newScope (libsForQt5 // { stdenv = clangStdenv; });
+    callQtPackage = self.newScope (qt6 // { stdenv = clangStdenv; });
   in
   {
     mkOpenModelicaDerivation = callPackage ./mkderivation { };
diff --git a/pkgs/applications/science/misc/openmodelica/omedit/default.nix b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
index b9714d202769..0bbf03d699d5 100644
--- a/pkgs/applications/science/misc/openmodelica/omedit/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
@@ -5,8 +5,7 @@
   qtbase,
   qttools,
   qtwebengine,
-  qtxmlpatterns,
-  binutils,
+  qt5compat,
   wrapQtAppsHook,
   openmodelica,
   openscenegraph,
@@ -34,25 +33,13 @@ mkOpenModelicaDerivation {
 
   buildInputs = [
     qtwebengine
+    qt5compat
     openscenegraph
-    qtxmlpatterns
-    binutils
   ];
 
   postPatch = ''
     sed -i ''$(find -name qmake.m4) -e '/^\s*LRELEASE=/ s|LRELEASE=.*$|LRELEASE=${lib.getDev qttools}/bin/lrelease|'
 
-    #remove remnants of qtwebkit
-    sed -i OMEdit/OMEdit.config.pre.pri -e '
-      s|webkit|webengine|g
-    '
-    sed -i OMEdit/OMEditGUI/OMEditGUI.pro -e '
-      s|webkit|webengine|g
-    '
-    sed -i OMEdit/OMEdit.config.pre.pri -e '
-      s|webkit|webengine|g
-      s|OM_HAVE_PTHREADS|OM_HAVE_PTHREADS OM_OMEDIT_ENABLE_QTWEBENGINE|
-    '
     # here, the build system seems to assume that the current OPENMODELICAHOME is a subdirectory of the source
     # directory. Our packaging of Openmodelica breaks this assumption, so point OMEditLIB.pro towards the correct
     # source dir.
diff --git a/pkgs/applications/science/misc/openmodelica/omplot/default.nix b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
index ecab704ffad7..7fef5ad52860 100644
--- a/pkgs/applications/science/misc/openmodelica/omplot/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
@@ -2,6 +2,7 @@
   lib,
   qtbase,
   qttools,
+  qt5compat,
   qmake,
   wrapQtAppsHook,
   openmodelica,
@@ -21,6 +22,10 @@ mkOpenModelicaDerivation {
     wrapQtAppsHook
   ];
 
+  buildInputs = [
+    qt5compat
+  ];
+
   postPatch = with openmodelica; ''
     sed -i OMPlot/Makefile.in -e 's|bindir = @includedir@|includedir = @includedir@|'
     sed -i OMPlot/OMPlot/OMPlotGUI/*.pro -e '/INCLUDEPATH +=/s|$| ../../qwt/src|'

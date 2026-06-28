From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwt: fix generated pkg-config file
Date: Sun, 28 Jun 2026 12:58:40 +0000
Message-ID: <536295.patch.65d3e9b7fa1c@nixpkgs.nixlore.dev>
In-Reply-To: <536295@nixpkgs.nixlore.dev>
References: <536295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536295/commits/65d3e9b7fa1c986f45929431807a38d49ab4b811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply a patch to fix the generated Qt6Qwt6.pc when qwt is built against
Qt6. The file otherwise contains requires for Qt5 libraries.

I vendored the patch, because I couldn't find a way to use fetchpatch
with sourceforge.net. It is created with "git format-patch" directly
from the upstream qwt git repo.

(cherry picked from commit 058ec23f34bf14cb8db1ac8721726bf04f3a0b3c)
---
 ...001-pkgconfig-for-Qt-5-6-adjustments.patch | 49 +++++++++++++++++++
 pkgs/development/libraries/qwt/default.nix    | 13 +++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/libraries/qwt/0001-pkgconfig-for-Qt-5-6-adjustments.patch

diff --git a/pkgs/development/libraries/qwt/0001-pkgconfig-for-Qt-5-6-adjustments.patch b/pkgs/development/libraries/qwt/0001-pkgconfig-for-Qt-5-6-adjustments.patch
new file mode 100644
index 000000000000..628a2c8560c0
--- /dev/null
+++ b/pkgs/development/libraries/qwt/0001-pkgconfig-for-Qt-5-6-adjustments.patch
@@ -0,0 +1,49 @@
+From b225ea23753ce35356ad1b53c0854813004bb605 Mon Sep 17 00:00:00 2001
+From: rathmann <Uwe.Rathmann@tigertal.de>
+Date: Thu, 22 May 2025 15:33:04 +0200
+Subject: [PATCH] pkgconfig for Qt 5/6 adjustments
+
+---
+ src/src.pro | 15 ++++++++++-----
+ 1 file changed, 10 insertions(+), 5 deletions(-)
+
+diff --git a/src/src.pro b/src/src.pro
+index 96e0624..8990ece 100644
+--- a/src/src.pro
++++ b/src/src.pro
+@@ -81,22 +81,27 @@ contains(QWT_CONFIG, QwtPkgConfig) {
+ 
+     greaterThan(QT_MAJOR_VERSION, 4) {
+ 
+-        QMAKE_PKGCONFIG_FILE = Qt$${QT_MAJOR_VERSION}$${QMAKE_PKGCONFIG_NAME}
+-        QMAKE_PKGCONFIG_REQUIRES = Qt5Widgets Qt5Concurrent Qt5PrintSupport
++        QTLIB_PREFIX = Qt$${QT_MAJOR_VERSION}  # e.g., "Qt5"
++        QMAKE_PKGCONFIG_FILE = $${QTLIB_PREFIX}$${QMAKE_PKGCONFIG_NAME}  # e.g., "Qt5Qwt6"
++
++        # Base Qt library requirements
++        QMAKE_PKGCONFIG_REQUIRES = $${QTLIB_PREFIX}Widgets
++        QMAKE_PKGCONFIG_REQUIRES += $${QTLIB_PREFIX}Concurrent
++        QMAKE_PKGCONFIG_REQUIRES += $${QTLIB_PREFIX}PrintSupport
+ 
+         contains(QWT_CONFIG, QwtSvg) {
+-            QMAKE_PKGCONFIG_REQUIRES += Qt5Svg
++            QMAKE_PKGCONFIG_REQUIRES += $${QTLIB_PREFIX}Svg
+         }
+ 
+         contains(QWT_CONFIG, QwtOpenGL) {
+-            QMAKE_PKGCONFIG_REQUIRES += Qt5OpenGL
++            QMAKE_PKGCONFIG_REQUIRES += $${QTLIB_PREFIX}OpenGL
+         }
+ 
+         QMAKE_DISTCLEAN += $${DESTDIR}/$${QMAKE_PKGCONFIG_DESTDIR}/$${QMAKE_PKGCONFIG_FILE}.pc
+     }
+     else {
+ 
+-        # there is no QMAKE_PKGCONFIG_FILE fo Qt4
++        # there is no QMAKE_PKGCONFIG_FILE for Qt4
+         QMAKE_PKGCONFIG_REQUIRES = QtGui 
+ 
+         contains(QWT_CONFIG, QwtSvg) {
+-- 
+2.54.0
+
diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
index 11ab4425721f..b9ffa84d4472 100644
--- a/pkgs/development/libraries/qwt/default.nix
+++ b/pkgs/development/libraries/qwt/default.nix
@@ -23,6 +23,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3LCFiWwoquxVGMvAjA7itOYK2nrJKdgmOfYYmFGmEpo=";
   };
 
+  patches = [
+    # Fix the generated pkg-config file when built against Qt6.
+    # The file wrongly pulled in an unsatisfied dependency to Qt5.
+    #
+    # When building Qwt using Qt6, the constructed pkgconfig .pc file was
+    # previously set up to only look for Qt5 libraries. This fix now matches
+    # the library dependency to the Qt version used in building Qwt.
+    #
+    # See upstream commit b225ea23753ce35356ad1b53c0854813004bb605.
+    # https://sourceforge.net/p/qwt/git/ci/b225ea23753ce35356ad1b53c0854813004bb605/basic
+    ./0001-pkgconfig-for-Qt-5-6-adjustments.patch
+  ];
+
   propagatedBuildInputs = [
     qtbase
     qtsvg

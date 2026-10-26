From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.lomiri-camera-app: 4.1.1 -> 4.2.1
Date: Mon, 26 Oct 2026 18:28:12 +0000
Message-ID: <579333.patch.90efcbb086e2@nixpkgs.nixlore.dev>
In-Reply-To: <579333@nixpkgs.nixlore.dev>
References: <579333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579333/commits/90efcbb086e207cbb3442945edc13cdb15b7c7eb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-in-tests-after-QML-files-were-moved.patch | 86 -------------------
 .../lomiri-camera-app/default.nix             | 45 +++++-----
 2 files changed, 21 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/applications/lomiri-camera-app/1001-treewide-Fix-imports-in-tests-after-QML-files-were-moved.patch

diff --git a/pkgs/desktops/lomiri/applications/lomiri-camera-app/1001-treewide-Fix-imports-in-tests-after-QML-files-were-moved.patch b/pkgs/desktops/lomiri/applications/lomiri-camera-app/1001-treewide-Fix-imports-in-tests-after-QML-files-were-moved.patch
deleted file mode 100644
index 8e6dea483727..000000000000
--- a/pkgs/desktops/lomiri/applications/lomiri-camera-app/1001-treewide-Fix-imports-in-tests-after-QML-files-were-moved.patch
+++ /dev/null
@@ -1,86 +0,0 @@
-From 75a0baa32f434546c5d6cfaf8ae19d561aa8dddd Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 9 Jun 2025 20:00:40 +0200
-Subject: [PATCH] treewide: Fix imports in tests after QML files were moved out
- of top-level dir
-
----
- CMakeLists.txt                               | 2 ++
- tests/unittests/tst_BottomEdgeIndicators.qml | 3 +--
- tests/unittests/tst_PhotogridView.qml        | 3 +--
- tests/unittests/tst_StopWatch.qml            | 3 +--
- tests/unittests/tst_ViewFinderGeometry.qml   | 3 +--
- 5 files changed, 6 insertions(+), 8 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index faa998c..9d54fbe 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -191,6 +191,8 @@ install(DIRECTORY ${QML_DIR}
-     DESTINATION ${CAMERA_APP_DIR}
-     )
- 
-+# For tests
-+file(COPY ${QML_DIR} DESTINATION ${CMAKE_BINARY_DIR})
- 
- set(ASSETS_DIR assets)
- 
-diff --git a/tests/unittests/tst_BottomEdgeIndicators.qml b/tests/unittests/tst_BottomEdgeIndicators.qml
-index 129b840..3dd4c0c 100644
---- a/tests/unittests/tst_BottomEdgeIndicators.qml
-+++ b/tests/unittests/tst_BottomEdgeIndicators.qml
-@@ -17,8 +17,7 @@
- 
- import QtQuick 2.12
- import QtTest 1.0
--import "../../"
--import "../../.." //Needed for out of source build
-+import "../../qml/components"
- 
- TestCase {
-     name: "BottomEdgeIndicators"
-diff --git a/tests/unittests/tst_PhotogridView.qml b/tests/unittests/tst_PhotogridView.qml
-index 4c7404a..3f14840 100644
---- a/tests/unittests/tst_PhotogridView.qml
-+++ b/tests/unittests/tst_PhotogridView.qml
-@@ -17,8 +17,7 @@
- 
- import QtQuick 2.12
- import QtTest 1.0
--import "../../"
--import "../../.." //Needed for out of source build
-+import "../../qml/components"
- 
- TestCase {
-     name: "PhotogridView"
-diff --git a/tests/unittests/tst_StopWatch.qml b/tests/unittests/tst_StopWatch.qml
-index aac9c36..5ad29f8 100644
---- a/tests/unittests/tst_StopWatch.qml
-+++ b/tests/unittests/tst_StopWatch.qml
-@@ -17,8 +17,7 @@
- 
- import QtQuick 2.12
- import QtTest 1.0
--import "../../"
--import "../../.." //Needed for out of source build
-+import "../../qml/components"
- 
- TestCase {
-     name: "StopWatch"
-diff --git a/tests/unittests/tst_ViewFinderGeometry.qml b/tests/unittests/tst_ViewFinderGeometry.qml
-index 154437f..42aaacc 100644
---- a/tests/unittests/tst_ViewFinderGeometry.qml
-+++ b/tests/unittests/tst_ViewFinderGeometry.qml
-@@ -17,8 +17,7 @@
- 
- import QtQuick 2.12
- import QtTest 1.0
--import "../../"
--import "../../.." //Needed for out of source build
-+import "../../qml/Viewfinder"
- 
- TestCase {
-     name: "ViewFinderGeometry"
--- 
-2.49.0
-
diff --git a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
index b67a4626092d..feddcffdef3a 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   nixosTests,
   cmake,
+  ctestCheckHook,
   exiv2,
   gettext,
   gst_all_1,
@@ -28,27 +29,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-camera-app";
-  version = "4.1.1";
+  version = "4.2.1";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/apps/lomiri-camera-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NRdZLBN+06/YCa+4L1elrmP2nQm/6DNg1EmRY73B+RQ=";
+    hash = "sha256-91Lx9TKtKbvT7IpDVof5fdHItbKRx/yVZcmdxbsZdjA=";
   };
 
-  patches = [
-    # Remove when https://gitlab.com/ubports/development/apps/lomiri-camera-app/-/merge_requests/234 merged & in release
-    ./1001-treewide-Fix-imports-in-tests-after-QML-files-were-moved.patch
-  ];
-
   # We don't want absolute paths in desktop files
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'CAMERA_SPLASH ''${CAMERA_APP_DIR}/assets/lomiri-camera-app-splash.svg' 'CAMERA_SPLASH lomiri-app-launch/splash/lomiri-camera-app.svg' \
-      --replace-fail 'READER_SPLASH "''${CAMERA_APP_DIR}/assets/lomiri-barcode-reader-app-splash.svg"' 'READER_SPLASH lomiri-app-launch/splash/lomiri-barcode-reader-app.svg'
+      --replace-fail \
+        'CAMERA_SPLASH ''${CAMERA_APP_DIR}/assets/lomiri-camera-app-splash.svg' \
+        'CAMERA_SPLASH lomiri-app-launch/splash/lomiri-camera-app.svg' \
+      --replace-fail \
+        'READER_SPLASH "''${CAMERA_APP_DIR}/assets/lomiri-barcode-reader-app-splash.svg"' \
+        'READER_SPLASH lomiri-app-launch/splash/lomiri-barcode-reader-app.svg'
   '';
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -85,23 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-ugly
   ]);
 
-  nativeCheckInputs = [ xvfb-run ];
+  nativeCheckInputs = [
+    ctestCheckHook
+    xvfb-run
+  ];
 
   cmakeFlags = [
-    (lib.cmakeBool "INSTALL_TESTS" false)
-    (lib.cmakeBool "CLICK_MODE" false)
-    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
-      lib.concatStringsSep ";" [
-        # Exclude tests
-        "-E"
-        (lib.strings.escapeShellArg "(${
-          lib.concatStringsSep "|" [
-            # Don't care about linter failures
-            "^flake8"
-          ]
-        })")
-      ]
-    ))
+    (lib.strings.cmakeBool "INSTALL_TESTS" false)
+    (lib.strings.cmakeBool "CLICK_MODE" false)
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
@@ -121,6 +113,11 @@ stdenv.mkDerivation (finalAttrs: {
       }
     '';
 
+  disabledTests = [
+    # Don't care about linter failures
+    "flake8"
+  ];
+
   postInstall = ''
     mkdir -p $out/share/lomiri-app-launch/splash
     ln -s $out/share/lomiri-camera-app/assets/lomiri-camera-app-splash.svg $out/share/lomiri-app-launch/splash/lomiri-camera-app.svg

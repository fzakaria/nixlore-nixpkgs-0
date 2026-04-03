From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coolreader: migrate to by-name
Date: Fri, 03 Apr 2026 13:44:21 +0000
Message-ID: <506308.patch.7a2c5f004c0d@nixpkgs.nixlore.dev>
In-Reply-To: <506308@nixpkgs.nixlore.dev>
References: <506308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506308/commits/7a2c5f004c0de9c525f50da93adfad46d4b4c61f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coolreader/cmake_policy_version_3_5.patch | 76 -------------------
 pkgs/applications/misc/coolreader/default.nix | 49 ------------
 .../coolreader/cmake_policy_version_3_5.patch | 76 +++++++++++++++++++
 pkgs/by-name/co/coolreader/package.nix        | 48 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 124 insertions(+), 127 deletions(-)
 delete mode 100644 pkgs/applications/misc/coolreader/cmake_policy_version_3_5.patch
 delete mode 100644 pkgs/applications/misc/coolreader/default.nix
 create mode 100644 pkgs/by-name/co/coolreader/cmake_policy_version_3_5.patch
 create mode 100644 pkgs/by-name/co/coolreader/package.nix

diff --git a/pkgs/applications/misc/coolreader/cmake_policy_version_3_5.patch b/pkgs/applications/misc/coolreader/cmake_policy_version_3_5.patch
deleted file mode 100644
index b438f41024a1..000000000000
--- a/pkgs/applications/misc/coolreader/cmake_policy_version_3_5.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-From fc4baf7cbb71ba7a47b174870dacf0e4ec93b6bf Mon Sep 17 00:00:00 2001
-From: Sandro <devel@penguinpee.nl>
-Date: Sat, 19 Apr 2025 14:10:45 +0200
-Subject: [PATCH] Set CMake policy version lower bound to 3.5
-
-Also specify upper bound as 4.0.
-
-With CMake 4.0 policies before 3.5 will be dropped. CMake 4.0 also
-requires the upper bound to be specified.
----
- CMakeLists.txt                                         | 2 +-
- android/app/CMakeLists.txt                             | 2 +-
- android/app/thirdparty_libs/fribidi/CMakeLists.txt     | 2 +-
- android/app/thirdparty_libs/libunibreak/CMakeLists.txt | 2 +-
- crengine/Tools/blend-algo-test/CMakeLists.txt          | 2 +-
- 5 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 254b8cd6f..ab952eccf 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,5 +1,5 @@
- PROJECT(cr3)
--cmake_minimum_required(VERSION 3.0)
-+cmake_minimum_required(VERSION 3.5..4.0)
- 
- set(CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake/modules/")
- 
-diff --git a/android/app/CMakeLists.txt b/android/app/CMakeLists.txt
-index a0a7a42a1..66578ab59 100644
---- a/android/app/CMakeLists.txt
-+++ b/android/app/CMakeLists.txt
-@@ -3,7 +3,7 @@
- 
- # Sets the minimum version of CMake required to build the native library.
- 
--cmake_minimum_required(VERSION 3.4.1)
-+cmake_minimum_required(VERSION 3.5..4.0)
- 
- project(cr3engine)
- 
-diff --git a/android/app/thirdparty_libs/fribidi/CMakeLists.txt b/android/app/thirdparty_libs/fribidi/CMakeLists.txt
-index 9ccbb7ed5..db31dcc4d 100644
---- a/android/app/thirdparty_libs/fribidi/CMakeLists.txt
-+++ b/android/app/thirdparty_libs/fribidi/CMakeLists.txt
-@@ -1,6 +1,6 @@
- project(local_fribidi C)
- 
--cmake_minimum_required(VERSION 3.4)
-+cmake_minimum_required(VERSION 3.5..4.0)
- 
- set(FRIBIDI_SOURCE_DIR "${PROJECT_SOURCE_DIR}/../../../../thirdparty/${REPO_FRIBIDI_SRCDIR}")
- set(FRIBIDI_CONFIG_DIR "${PROJECT_SOURCE_DIR}")
-diff --git a/android/app/thirdparty_libs/libunibreak/CMakeLists.txt b/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
-index 728fcda7c..2265d6b9b 100644
---- a/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
-+++ b/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
-@@ -1,6 +1,6 @@
- project(local_unibreak C)
- 
--cmake_minimum_required(VERSION 3.4)
-+cmake_minimum_required(VERSION 3.5..4.0)
- 
- set(LIBUNIBREAK_SOURCE_DIR "${PROJECT_SOURCE_DIR}/../../../../thirdparty/${REPO_LIBUNIBREAK_SRCDIR}/src")
- 
-diff --git a/crengine/Tools/blend-algo-test/CMakeLists.txt b/crengine/Tools/blend-algo-test/CMakeLists.txt
-index 29157ca61..1e35279a5 100644
---- a/crengine/Tools/blend-algo-test/CMakeLists.txt
-+++ b/crengine/Tools/blend-algo-test/CMakeLists.txt
-@@ -1,6 +1,6 @@
- project(blend-algo-test C)
- 
--cmake_minimum_required(VERSION 2.6.2)
-+cmake_minimum_required(VERSION 3.5..4.0)
- 
- include_directories(${CMAKE_BINARY_DIR})
diff --git a/pkgs/applications/misc/coolreader/default.nix b/pkgs/applications/misc/coolreader/default.nix
deleted file mode 100644
index 3dc6b10a22f1..000000000000
--- a/pkgs/applications/misc/coolreader/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  lib,
-  qttools,
-  fribidi,
-  libunibreak,
-  zstd,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "coolreader";
-  version = "3.2.59";
-
-  src = fetchFromGitHub {
-    owner = "buggins";
-    repo = "coolreader";
-    rev = "cr${finalAttrs.version}";
-    sha256 = "sha256-RgVEOaNBaEuPBC75B8PdCkbqMvEzNmnEYmiI1ny/WFQ=";
-  };
-
-  patches = [ ./cmake_policy_version_3_5.patch ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qttools
-    fribidi
-    libunibreak
-    zstd
-  ];
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://github.com/buggins/coolreader";
-    description = "Cross platform open source e-book reader";
-    mainProgram = "cr3";
-    license = lib.licenses.gpl2Plus; # see https://github.com/buggins/coolreader/issues/80
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/co/coolreader/cmake_policy_version_3_5.patch b/pkgs/by-name/co/coolreader/cmake_policy_version_3_5.patch
new file mode 100644
index 000000000000..b438f41024a1
--- /dev/null
+++ b/pkgs/by-name/co/coolreader/cmake_policy_version_3_5.patch
@@ -0,0 +1,76 @@
+From fc4baf7cbb71ba7a47b174870dacf0e4ec93b6bf Mon Sep 17 00:00:00 2001
+From: Sandro <devel@penguinpee.nl>
+Date: Sat, 19 Apr 2025 14:10:45 +0200
+Subject: [PATCH] Set CMake policy version lower bound to 3.5
+
+Also specify upper bound as 4.0.
+
+With CMake 4.0 policies before 3.5 will be dropped. CMake 4.0 also
+requires the upper bound to be specified.
+---
+ CMakeLists.txt                                         | 2 +-
+ android/app/CMakeLists.txt                             | 2 +-
+ android/app/thirdparty_libs/fribidi/CMakeLists.txt     | 2 +-
+ android/app/thirdparty_libs/libunibreak/CMakeLists.txt | 2 +-
+ crengine/Tools/blend-algo-test/CMakeLists.txt          | 2 +-
+ 5 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 254b8cd6f..ab952eccf 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,5 +1,5 @@
+ PROJECT(cr3)
+-cmake_minimum_required(VERSION 3.0)
++cmake_minimum_required(VERSION 3.5..4.0)
+ 
+ set(CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake/modules/")
+ 
+diff --git a/android/app/CMakeLists.txt b/android/app/CMakeLists.txt
+index a0a7a42a1..66578ab59 100644
+--- a/android/app/CMakeLists.txt
++++ b/android/app/CMakeLists.txt
+@@ -3,7 +3,7 @@
+ 
+ # Sets the minimum version of CMake required to build the native library.
+ 
+-cmake_minimum_required(VERSION 3.4.1)
++cmake_minimum_required(VERSION 3.5..4.0)
+ 
+ project(cr3engine)
+ 
+diff --git a/android/app/thirdparty_libs/fribidi/CMakeLists.txt b/android/app/thirdparty_libs/fribidi/CMakeLists.txt
+index 9ccbb7ed5..db31dcc4d 100644
+--- a/android/app/thirdparty_libs/fribidi/CMakeLists.txt
++++ b/android/app/thirdparty_libs/fribidi/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ project(local_fribidi C)
+ 
+-cmake_minimum_required(VERSION 3.4)
++cmake_minimum_required(VERSION 3.5..4.0)
+ 
+ set(FRIBIDI_SOURCE_DIR "${PROJECT_SOURCE_DIR}/../../../../thirdparty/${REPO_FRIBIDI_SRCDIR}")
+ set(FRIBIDI_CONFIG_DIR "${PROJECT_SOURCE_DIR}")
+diff --git a/android/app/thirdparty_libs/libunibreak/CMakeLists.txt b/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
+index 728fcda7c..2265d6b9b 100644
+--- a/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
++++ b/android/app/thirdparty_libs/libunibreak/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ project(local_unibreak C)
+ 
+-cmake_minimum_required(VERSION 3.4)
++cmake_minimum_required(VERSION 3.5..4.0)
+ 
+ set(LIBUNIBREAK_SOURCE_DIR "${PROJECT_SOURCE_DIR}/../../../../thirdparty/${REPO_LIBUNIBREAK_SRCDIR}/src")
+ 
+diff --git a/crengine/Tools/blend-algo-test/CMakeLists.txt b/crengine/Tools/blend-algo-test/CMakeLists.txt
+index 29157ca61..1e35279a5 100644
+--- a/crengine/Tools/blend-algo-test/CMakeLists.txt
++++ b/crengine/Tools/blend-algo-test/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ project(blend-algo-test C)
+ 
+-cmake_minimum_required(VERSION 2.6.2)
++cmake_minimum_required(VERSION 3.5..4.0)
+ 
+ include_directories(${CMAKE_BINARY_DIR})
diff --git a/pkgs/by-name/co/coolreader/package.nix b/pkgs/by-name/co/coolreader/package.nix
new file mode 100644
index 000000000000..fdf9bce196c8
--- /dev/null
+++ b/pkgs/by-name/co/coolreader/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  lib,
+  qt5,
+  fribidi,
+  libunibreak,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coolreader";
+  version = "3.2.59";
+
+  src = fetchFromGitHub {
+    owner = "buggins";
+    repo = "coolreader";
+    rev = "cr${finalAttrs.version}";
+    sha256 = "sha256-RgVEOaNBaEuPBC75B8PdCkbqMvEzNmnEYmiI1ny/WFQ=";
+  };
+
+  patches = [ ./cmake_policy_version_3_5.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qttools
+    fribidi
+    libunibreak
+    zstd
+  ];
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://github.com/buggins/coolreader";
+    description = "Cross platform open source e-book reader";
+    mainProgram = "cr3";
+    license = lib.licenses.gpl2Plus; # see https://github.com/buggins/coolreader/issues/80
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30cc67350b58..40872866265c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1493,8 +1493,6 @@ with pkgs;
 
   coconut = with python312Packages; toPythonApplication coconut;
 
-  coolreader = libsForQt5.callPackage ../applications/misc/coolreader { };
-
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
   inherit (cue) writeCueValidator;

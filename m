From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.rlottie-qml: Fix build when rlottie is built via Meson
Date: Sun, 05 Oct 2025 12:49:26 +0000
Message-ID: <448838.patch.cc6dc0f3a8fa@nixpkgs.nixlore.dev>
In-Reply-To: <448838@nixpkgs.nixlore.dev>
References: <448838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448838/commits/cc6dc0f3a8fa6fda5c4a056281b95e42ad5477b1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-Use-upstream-QuaZip-CMake-config.patch | 75 +++++++++++++++++++
 .../1002-Find-rlottie-via-pkg-config.patch    | 35 +++++++++
 .../libraries/rlottie-qml/default.nix         | 11 +--
 3 files changed, 116 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/rlottie-qml/1001-Use-upstream-QuaZip-CMake-config.patch
 create mode 100644 pkgs/development/libraries/rlottie-qml/1002-Find-rlottie-via-pkg-config.patch

diff --git a/pkgs/development/libraries/rlottie-qml/1001-Use-upstream-QuaZip-CMake-config.patch b/pkgs/development/libraries/rlottie-qml/1001-Use-upstream-QuaZip-CMake-config.patch
new file mode 100644
index 000000000000..af2079ad021a
--- /dev/null
+++ b/pkgs/development/libraries/rlottie-qml/1001-Use-upstream-QuaZip-CMake-config.patch
@@ -0,0 +1,75 @@
+From 5656211dd8ae190795e343f47a3393fd3d8d25a4 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Fri, 2 Feb 2024 12:04:32 +0100
+Subject: [PATCH 1/2] Use upstream QuaZip CMake config
+
+---
+ CMakeLists.txt                  |  5 ++---
+ cmake/FindQuaZip.cmake          | 24 ------------------------
+ cmake/rLottieQmlConfig.cmake.in |  2 +-
+ 3 files changed, 3 insertions(+), 28 deletions(-)
+ delete mode 100644 cmake/FindQuaZip.cmake
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4bd97b4..4d06eb5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -21,10 +21,9 @@ find_package(Qt5 COMPONENTS Core Qml Quick Multimedia CONFIG REQUIRED)
+ # set(rlottie_DIR "${CMAKE_CURRENT_BINARY_DIR}/../rlottie/install/lib/cmake/rlottie")
+ find_package(rlottie REQUIRED)
+ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
+-find_package(QuaZip REQUIRED)
++find_package(QuaZip-Qt5 REQUIRED)
+ 
+-target_include_directories(${PLUGIN} SYSTEM PRIVATE ${QUAZIP_INCLUDE_DIR})
+-target_link_libraries(${PLUGIN} ${QUAZIP_LIBRARIES} rlottie::rlottie)
++target_link_libraries(${PLUGIN} QuaZip::QuaZip rlottie::rlottie)
+ target_link_libraries(${PLUGIN}
+   # PUBLIC
+   Qt5::Qml
+diff --git a/cmake/FindQuaZip.cmake b/cmake/FindQuaZip.cmake
+deleted file mode 100644
+index 76c1d8a..0000000
+--- a/cmake/FindQuaZip.cmake
++++ /dev/null
+@@ -1,24 +0,0 @@
+-# QUAZIP_FOUND                   - QuaZip library was found
+-# QUAZIP_INCLUDE_DIR             - Path to QuaZip include dir
+-# QUAZIP_INCLUDE_DIRS            - Path to QuaZip and zlib include dir (combined from QUAZIP_INCLUDE_DIR + ZLIB_INCLUDE_DIR)
+-# QUAZIP_LIBRARIES               - List of QuaZip libraries
+-# QUAZIP_ZLIB_INCLUDE_DIR        - The include dir of zlib headers
+-
+-if(MINGW)
+-	find_library(QUAZIP_LIBRARIES libquazip5)
+-	find_path(QUAZIP_INCLUDE_DIR quazip.h PATH_SUFFIXES quazip5)
+-	find_path(QUAZIP_ZLIB_INCLUDE_DIR zlib.h)
+-else()
+-	find_library(QUAZIP_LIBRARIES
+-		NAMES quazip5 quazip quazip1-qt5
+-		PATHS /usr/lib /usr/lib64 /usr/local/lib
+-	)
+-	find_path(QUAZIP_INCLUDE_DIR quazip.h
+-		PATHS /usr/include /usr/local/include
+-		PATH_SUFFIXES quazip5 quazip "QuaZip-Qt5-1.1/quazip"
+-	)
+-	find_path(QUAZIP_ZLIB_INCLUDE_DIR zlib.h PATHS /usr/include /usr/local/include)
+-endif()
+-include(FindPackageHandleStandardArgs)
+-set(QUAZIP_INCLUDE_DIRS ${QUAZIP_INCLUDE_DIR} ${QUAZIP_ZLIB_INCLUDE_DIR})
+-find_package_handle_standard_args(QUAZIP DEFAULT_MSG QUAZIP_LIBRARIES QUAZIP_INCLUDE_DIR QUAZIP_ZLIB_INCLUDE_DIR QUAZIP_INCLUDE_DIRS)
+diff --git a/cmake/rLottieQmlConfig.cmake.in b/cmake/rLottieQmlConfig.cmake.in
+index 7848a1d..f606d25 100644
+--- a/cmake/rLottieQmlConfig.cmake.in
++++ b/cmake/rLottieQmlConfig.cmake.in
+@@ -2,7 +2,7 @@ get_filename_component(rLottieQml_CMAKE_DIR "${CMAKE_CURRENT_LIST_FILE}" PATH)
+ include(CMakeFindDependencyMacro)
+ 
+ # find_dependency(rlottie REQUIRED)
+-# find_dependency(QuaZip REQUIRED)
++find_dependency(QuaZip-Qt5 REQUIRED)
+ 
+ if(NOT TARGET rLottieQml::rLottieQml)
+     include("${rLottieQml_CMAKE_DIR}/rLottieQmlExport.cmake")
+-- 
+2.51.0
+
diff --git a/pkgs/development/libraries/rlottie-qml/1002-Find-rlottie-via-pkg-config.patch b/pkgs/development/libraries/rlottie-qml/1002-Find-rlottie-via-pkg-config.patch
new file mode 100644
index 000000000000..56e15f22e716
--- /dev/null
+++ b/pkgs/development/libraries/rlottie-qml/1002-Find-rlottie-via-pkg-config.patch
@@ -0,0 +1,35 @@
+From 1935d690c3eead6844093b5df3b0aecff4f95345 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Sun, 5 Oct 2025 13:48:29 +0200
+Subject: [PATCH 2/2] Find rlottie via pkg-config
+
+Because availability of the CMake module depends on how rlottie was built - building via Meson doesn't generate the module.
+---
+ CMakeLists.txt | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4d06eb5..f12ae3c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -17,13 +17,15 @@ add_library(${PLUGIN} MODULE ${SRC})
+ # set_target_properties(${PLUGIN} PROPERTIES LIBRARY_OUTPUT_DIRECTORY ${PLUGIN})
+ # qt5_use_modules(${PLUGIN} Qml Quick DBus Multimedia)
+ 
++find_package(PkgConfig REQUIRED)
+ find_package(Qt5 COMPONENTS Core Qml Quick Multimedia CONFIG REQUIRED)
+ # set(rlottie_DIR "${CMAKE_CURRENT_BINARY_DIR}/../rlottie/install/lib/cmake/rlottie")
+-find_package(rlottie REQUIRED)
++pkg_check_modules(RLOTTIE REQUIRED rlottie)
+ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
+ find_package(QuaZip-Qt5 REQUIRED)
+ 
+-target_link_libraries(${PLUGIN} QuaZip::QuaZip rlottie::rlottie)
++target_include_directories(${PLUGIN} PUBLIC ${RLOTTIE_INCLUDE_DIRS})
++target_link_libraries(${PLUGIN} QuaZip::QuaZip ${RLOTTIE_LIBRARIES})
+ target_link_libraries(${PLUGIN}
+   # PUBLIC
+   Qt5::Qml
+-- 
+2.51.0
+
diff --git a/pkgs/development/libraries/rlottie-qml/default.nix b/pkgs/development/libraries/rlottie-qml/default.nix
index 7a71fa3295d7..88ed659d4230 100644
--- a/pkgs/development/libraries/rlottie-qml/default.nix
+++ b/pkgs/development/libraries/rlottie-qml/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   cmake,
+  pkg-config,
   qtbase,
   qtdeclarative,
   qtmultimedia,
@@ -29,11 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Remove when https://gitlab.com/mymike00/rlottie-qml/-/merge_requests/1 merged
-    (fetchpatch {
-      name = "0001-rlottie-qml-Use-upstream-QuaZip-config-module.patch";
-      url = "https://gitlab.com/mymike00/rlottie-qml/-/commit/5656211dd8ae190795e343f47a3393fd3d8d25a4.patch";
-      hash = "sha256-t2NlYVU+D8hKd+AvBWPEavAhJKlk7Q3y2iAQSYtks5k=";
-    })
+    ./1001-Use-upstream-QuaZip-CMake-config.patch
+
+    # Remove when https://gitlab.com/mymike00/rlottie-qml/-/merge_requests/3 merged
+    ./1002-Find-rlottie-via-pkg-config.patch
   ];
 
   postPatch = ''
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   buildInputs = [

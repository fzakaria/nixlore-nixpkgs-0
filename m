From: "faye" <faye@cyfn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: fix cmake include path
Date: Sat, 19 Jul 2025 11:51:34 +0000
Message-ID: <426650.patch.bc93fe55c90e@nixpkgs.nixlore.dev>
In-Reply-To: <426650@nixpkgs.nixlore.dev>
References: <426650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426650/commits/bc93fe55c90e827cf3a9d56bffa9ce59b77d2f7d
X-GitHub-Login: faye2go
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libavif/libavif-cmake-installdir.patch | 49 +++++++++++++++++++
 pkgs/by-name/li/libavif/package.nix           | 13 +++--
 2 files changed, 57 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/libavif/libavif-cmake-installdir.patch

diff --git a/pkgs/by-name/li/libavif/libavif-cmake-installdir.patch b/pkgs/by-name/li/libavif/libavif-cmake-installdir.patch
new file mode 100644
index 000000000000..7cf103f82b46
--- /dev/null
+++ b/pkgs/by-name/li/libavif/libavif-cmake-installdir.patch
@@ -0,0 +1,49 @@
+From 83425cef38eb7053cbb1780b82ba7c9f1a01e9c7 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Sat, 19 Jul 2025 16:45:57 +0200
+Subject: [PATCH] Don't hardcode 'include' as includedir
+
+GNUInstallDirs defines CMAKE_INSTALL_INCLUDEDIR as a location
+to install headers. This is important for distributions that
+want to install development files under a different prefix, see
+https://github.com/NixOS/nixpkgs/pull/424658.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ CMakeLists.txt | 9 ++++-----
+ 1 file changed, 4 insertions(+), 5 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 558761e6bc..859860fb16 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -37,6 +37,7 @@ include(ExternalProject)
+ include(FetchContent)
+ include(FindPkgConfig)
+ include(AvifExternalProjectUtils)
++include(GNUInstallDirs)
+ 
+ option(AVIF_ENABLE_NODISCARD "Add [[nodiscard]] to some functions. CMake must be at least 3.21 to force C23." OFF)
+ 
+@@ -591,7 +592,9 @@ endif()
+ # Main avif library.
+ set_target_properties(avif PROPERTIES VERSION ${LIBRARY_VERSION} SOVERSION ${LIBRARY_SOVERSION})
+ target_link_libraries(avif PRIVATE avif_obj)
+-target_include_directories(avif PUBLIC $<BUILD_INTERFACE:${libavif_SOURCE_DIR}/include> $<INSTALL_INTERFACE:include>)
++target_include_directories(
++    avif PUBLIC $<BUILD_INTERFACE:${libavif_SOURCE_DIR}/include> $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
++)
+ if(BUILD_SHARED_LIBS)
+     target_compile_definitions(avif INTERFACE AVIF_DLL)
+     if(AVIF_LIB_USE_CXX)
+@@ -636,10 +639,6 @@ if(CMAKE_SKIP_INSTALL_RULES)
+     set(SKIP_INSTALL_ALL TRUE)
+ endif()
+ 
+-if(NOT SKIP_INSTALL_ALL)
+-    include(GNUInstallDirs)
+-endif()
+-
+ if(AVIF_BUILD_APPS OR (AVIF_BUILD_TESTS AND (AVIF_FUZZTEST OR AVIF_GTEST)))
+     if(AVIF_ZLIBPNG STREQUAL "OFF")
+         message(FATAL_ERROR "libavif: AVIF_ZLIBPNG cannot be OFF when AVIF_BUILD_APPS or AVIF_BUILD_TESTS is ON")
diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 1f300efe0ffb..eb93966902f2 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libaom,
   cmake,
   pkg-config,
@@ -45,6 +46,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-0J56wpXa2AVh9JUp5UY2kzWijNE3i253RKhpG5oDFJE=";
   };
 
+  patches = [
+    # Correct include directory path in CMake files, cf.
+    # <https://github.com/AOMediaCodec/libavif/pull/2848>.
+    # Remove this once merged upstream.
+    ./libavif-cmake-installdir.patch
+  ];
+
   postPatch = ''
     substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
       --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-avif"
@@ -106,11 +114,6 @@ stdenv.mkDerivation rec {
         --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufModuleFile}
     '';
 
-  postFixup = ''
-    substituteInPlace $dev/lib/cmake/libavif/libavif-config.cmake \
-      --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
-  '';
-
   meta = {
     description = "C implementation of the AV1 Image File Format";
     longDescription = ''

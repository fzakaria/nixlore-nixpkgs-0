From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtest: 1.17.0 -> 1.18.0
Date: Sun, 16 Aug 2026 15:03:30 +0000
Message-ID: <553345.patch.75389680f5b0@nixpkgs.nixlore.dev>
In-Reply-To: <553345@nixpkgs.nixlore.dev>
References: <553345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553345/commits/75389680f5b09eaef0e4fd75e2ab112d6a2c71f8
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/google/googletest/releases/tag/v1.18.0

diff: https://github.com/google/googletest/compare/v1.17.0...v1.18.0
---
 .../gtest/fix-cmake-config-includedir.patch   | 34 -------------------
 pkgs/by-name/gt/gtest/package.nix             |  8 ++---
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtest/fix-cmake-config-includedir.patch

diff --git a/pkgs/by-name/gt/gtest/fix-cmake-config-includedir.patch b/pkgs/by-name/gt/gtest/fix-cmake-config-includedir.patch
deleted file mode 100644
index 269e437cbcff..000000000000
--- a/pkgs/by-name/gt/gtest/fix-cmake-config-includedir.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/googlemock/CMakeLists.txt b/googlemock/CMakeLists.txt
-index 99b2411f..33ec9636 100644
---- a/googlemock/CMakeLists.txt
-+++ b/googlemock/CMakeLists.txt
-@@ -105,10 +105,10 @@ endif()
- string(REPLACE ";" "$<SEMICOLON>" dirs "${gmock_build_include_dirs}")
- target_include_directories(gmock SYSTEM INTERFACE
-   "$<BUILD_INTERFACE:${dirs}>"
--  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>")
-+  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>")
- target_include_directories(gmock_main SYSTEM INTERFACE
-   "$<BUILD_INTERFACE:${dirs}>"
--  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>")
-+  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>")
- 
- ########################################################################
- #
-diff --git a/googletest/CMakeLists.txt b/googletest/CMakeLists.txt
-index dce6a7c9..f1da42ff 100644
---- a/googletest/CMakeLists.txt
-+++ b/googletest/CMakeLists.txt
-@@ -143,10 +143,10 @@ set_target_properties(gtest_main PROPERTIES VERSION ${GOOGLETEST_VERSION})
- string(REPLACE ";" "$<SEMICOLON>" dirs "${gtest_build_include_dirs}")
- target_include_directories(gtest SYSTEM INTERFACE
-   "$<BUILD_INTERFACE:${dirs}>"
--  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>")
-+  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>")
- target_include_directories(gtest_main SYSTEM INTERFACE
-   "$<BUILD_INTERFACE:${dirs}>"
--  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}>")
-+  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>")
- if(CMAKE_SYSTEM_NAME MATCHES "QNX" AND CMAKE_SYSTEM_VERSION VERSION_GREATER_EQUAL 7.1)
-   target_link_libraries(gtest PUBLIC regex)
- endif()
diff --git a/pkgs/by-name/gt/gtest/package.nix b/pkgs/by-name/gt/gtest/package.nix
index fec50046d186..5e50d6cf223f 100644
--- a/pkgs/by-name/gt/gtest/package.nix
+++ b/pkgs/by-name/gt/gtest/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtest";
-  version = "1.17.0";
+  version = "1.18.0";
 
   outputs = [
     "out"
@@ -40,13 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "googletest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HIHMxAUR4bjmFLoltJeIAVSulVQ6kVuIT2Ku+lwAx/4=";
+    hash = "sha256-rXsn2L0xeWvfxTjMAoWEu0UFZ7xOSfYmhbKgRF5J9co=";
   };
 
-  patches = [
-    ./fix-cmake-config-includedir.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja

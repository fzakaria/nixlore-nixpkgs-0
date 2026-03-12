From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] folly: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:08 +0000
Message-ID: <499286.patch.9c0b3f57208c@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/9c0b3f57208c68de240e2543a227460285972657
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/char_traits.patch       | 29 ----------
 .../by-name/fo/folly/folly-fix-glog-0.7.patch | 18 ------
 .../fo/folly/memset-memcpy-aarch64.patch      | 57 -------------------
 pkgs/by-name/fo/folly/package.nix             | 16 ++----
 4 files changed, 4 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/by-name/fo/folly/char_traits.patch
 delete mode 100644 pkgs/by-name/fo/folly/folly-fix-glog-0.7.patch
 delete mode 100644 pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch

diff --git a/pkgs/by-name/fo/folly/char_traits.patch b/pkgs/by-name/fo/folly/char_traits.patch
deleted file mode 100644
index f82726384ac9..000000000000
--- a/pkgs/by-name/fo/folly/char_traits.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/folly/memory/test/UninitializedMemoryHacksTest.cpp b/folly/memory/test/UninitializedMemoryHacksTest.cpp
-index 38e27c3..17424af 100644
---- a/folly/memory/test/UninitializedMemoryHacksTest.cpp
-+++ b/folly/memory/test/UninitializedMemoryHacksTest.cpp
-@@ -283,7 +283,7 @@ TEST(UninitializedMemoryHacks, simpleStringWChar) {
- }
- 
- TEST(UninitializedMemoryHacks, simpleStringSChar) {
--  testSimple<std::basic_string<signed char>>();
-+  testSimple<std::basic_string<char>>();
- }
- 
- TEST(UninitializedMemoryHacks, simpleVectorChar) {
-@@ -307,7 +307,7 @@ TEST(UninitializedMemoryHacks, randomStringWChar) {
- }
- 
- TEST(UninitializedMemoryHacks, randomStringSChar) {
--  testRandom<std::basic_string<signed char>>();
-+  testRandom<std::basic_string<char>>();
- }
- 
- TEST(UninitializedMemoryHacks, randomVectorChar) {
-@@ -323,5 +323,5 @@ TEST(UninitializedMemoryHacks, randomVectorInt) {
- }
- 
- // We are deliberately putting this at the bottom to make sure it can follow use
--FOLLY_DECLARE_STRING_RESIZE_WITHOUT_INIT(signed char)
-+//FOLLY_DECLARE_STRING_RESIZE_WITHOUT_INIT(char)
- FOLLY_DECLARE_VECTOR_RESIZE_WITHOUT_INIT(int)
diff --git a/pkgs/by-name/fo/folly/folly-fix-glog-0.7.patch b/pkgs/by-name/fo/folly/folly-fix-glog-0.7.patch
deleted file mode 100644
index 4f03cf1541da..000000000000
--- a/pkgs/by-name/fo/folly/folly-fix-glog-0.7.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/CMake/folly-deps.cmake b/CMake/folly-deps.cmake
-index c72273a73..d0408f2b3 100644
---- a/CMake/folly-deps.cmake
-+++ b/CMake/folly-deps.cmake
-@@ -61,10 +61,9 @@ if(LIBGFLAGS_FOUND)
-   set(FOLLY_LIBGFLAGS_INCLUDE ${LIBGFLAGS_INCLUDE_DIR})
- endif()
- 
--find_package(Glog MODULE)
--set(FOLLY_HAVE_LIBGLOG ${GLOG_FOUND})
--list(APPEND FOLLY_LINK_LIBRARIES ${GLOG_LIBRARY})
--list(APPEND FOLLY_INCLUDE_DIRECTORIES ${GLOG_INCLUDE_DIR})
-+find_package(Glog CONFIG REQUIRED)
-+set(FOLLY_HAVE_LIBGLOG True)
-+list(APPEND FOLLY_LINK_LIBRARIES glog::glog)
- 
- find_package(LibEvent MODULE REQUIRED)
- list(APPEND FOLLY_LINK_LIBRARIES ${LIBEVENT_LIB})
diff --git a/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch b/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
deleted file mode 100644
index fc254b2291d0..000000000000
--- a/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 9acd1ec8e6890c7f5d86a0dd6941ae3b8692ac9c Mon Sep 17 00:00:00 2001
-From: Lukas Krenz <lkrenz@nvidia.com>
-Date: Tue, 20 Jan 2026 05:59:00 -0800
-Subject: [PATCH] Fix memset/memcpy linkage on aarch64
-
-Otherwise memcpy and memset benchmarks won't compile
----
- folly/CMakeLists.txt | 16 ++++++++++++++++
- 1 file changed, 16 insertions(+)
-
-diff --git a/folly/CMakeLists.txt b/folly/CMakeLists.txt
-index a1bcbdd6e92..51280821a24 100644
---- a/folly/CMakeLists.txt
-+++ b/folly/CMakeLists.txt
-@@ -879,6 +879,9 @@ folly_add_library(
-   NAME memset-impl
-   SRCS
-     FollyMemset.cpp
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
-+  DEPS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64>
- )
- 
- folly_add_library(
-@@ -894,12 +897,20 @@ folly_add_library(
-   EXCLUDE_FROM_MONOLITH
-   SRCS
-     FollyMemset.cpp
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
-+  DEPS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64-use>
-+  COMPILE_OPTIONS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMSET_IS_MEMSET>
- )
- 
- folly_add_library(
-   NAME memcpy-impl
-   SRCS
-     FollyMemcpy.cpp
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
-+  DEPS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64>
- )
- 
- folly_add_library(
-@@ -915,6 +926,11 @@ folly_add_library(
-   EXCLUDE_FROM_MONOLITH
-   SRCS
-     FollyMemcpy.cpp
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
-+  DEPS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64-use>
-+  COMPILE_OPTIONS
-+    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMCPY_IS_MEMCPY>
- )
- 
- # x86 assembly memcpy implementation (not supported on MSVC)
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 9a956c41eeb0..6ed209aa4acd 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -30,6 +30,7 @@
   gtest,
 
   follyMobile ? false,
+  withBenchmarks ? true,
 
   nix-update-script,
 
@@ -40,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -52,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gfmN/9LizPdacUd1eJxFx79I63SwqX0NaWFgbe6vbFk=";
+    hash = "sha256-LihCftvRx1F7/WQX4eb7aysV6JZCSwlk2+3IYJN/0mo=";
   };
 
   nativeBuildInputs = [
@@ -99,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
 
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_BENCHMARKS" withBenchmarks) # required by fizz
 
     # Folly uses these instead of the standard CMake variables for some reason.
     (lib.cmakeFeature "INCLUDE_INSTALL_DIR" "${placeholder "dev"}/include")
@@ -132,16 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
     # than leaving a dangling reference to the build directory in the
     # `dev` output’s CMake files.
     ./install-test-certs.patch
-
-    # The base template for std::char_traits has been removed in LLVM 19
-    # https://releases.llvm.org/19.1.0/projects/libcxx/docs/ReleaseNotes.html
-    ./char_traits.patch
-
-    # <https://github.com/facebook/folly/issues/2171>
-    ./folly-fix-glog-0.7.patch
-
-    # https://github.com/facebook/folly/pull/2561
-    ./memset-memcpy-aarch64.patch
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170

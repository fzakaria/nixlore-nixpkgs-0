From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radiotray-ng: 0.2.8 -> 0.2.9, fix build
Date: Wed, 16 Jul 2025 18:19:32 +0000
Message-ID: <425864.patch.a13479d40eaa@nixpkgs.nixlore.dev>
In-Reply-To: <425864@nixpkgs.nixlore.dev>
References: <425864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425864/commits/a13479d40eaa47704ca85d1cd8063fc9c80f62c8
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/radiotray-ng/default.nix            | 11 ++-----
 .../audio/radiotray-ng/no-dl-googletest.patch | 31 ++++++-------------
 .../audio/radiotray-ng/tests-c++17.patch      | 25 +++++++++++++++
 3 files changed, 37 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/audio/radiotray-ng/tests-c++17.patch

diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
index adaf0fc898fb..15685ab7494f 100644
--- a/pkgs/applications/audio/radiotray-ng/default.nix
+++ b/pkgs/applications/audio/radiotray-ng/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   # Transport
@@ -51,13 +50,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "radiotray-ng";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "ebruck";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-/0GlQdSsIPKGrDT9CgxvaH8TpAbqxFduwL2A2+BSrEI=";
+    sha256 = "sha256-rRD/IfVnOxowr2mO2BB2hcHK5ByZSmTbcgYdULogYUs=";
   };
 
   nativeBuildInputs = [
@@ -89,11 +88,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./no-dl-googletest.patch
-    (fetchpatch {
-      name = "gcc13-fixes.patch";
-      url = "https://github.com/ebruck/radiotray-ng/commit/7a99bfa784f77be8f160961d25ab63dc2d5ccde0.patch";
-      hash = "sha256-7x3v0dp9WPgd/vsnxezgXIZGsBrIHkTwIiu+FMlLmyA=";
-    })
+    ./tests-c++17.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch b/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
index 3aee97516560..8f2aa7c073da 100644
--- a/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
+++ b/pkgs/applications/audio/radiotray-ng/no-dl-googletest.patch
@@ -1,27 +1,18 @@
-From b6f7a9e2e0194c6baed63a33b7beff359080b8d9 Mon Sep 17 00:00:00 2001
-From: Will Dietz <w@wdtz.org>
-Date: Sat, 16 Mar 2019 11:40:00 -0500
-Subject: [PATCH] don't download googletest
-
----
- CMakeLists.txt       | 18 ------------------
- tests/CMakeLists.txt |  1 -
- 2 files changed, 19 deletions(-)
-
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ddba1be..3396705 100644
+index 5338579..a28e58f 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -70,25 +70,7 @@ endif()
- 
+@@ -92,25 +92,7 @@ endif()
+
  # build tests? Then we need googletest...
  if (BUILD_TESTS)
 -    include(ExternalProject)
 -
 -    ExternalProject_Add(googletest
 -        PREFIX "${CMAKE_CURRENT_BINARY_DIR}/googletest"
--        URL https://github.com/google/googletest/archive/release-1.8.1.tar.gz
--        URL_HASH SHA256=9bf1fe5182a604b4135edc1a425ae356c9ad15e9b23f9f12a02e80184c3a249c
+-        URL https://github.com/google/googletest/releases/download/v1.15.2/googletest-1.15.2.tar.gz
+-        URL_HASH SHA256=7b42b4d6ed48810c5362c265a17faebe90dc2373c885e5216439d37927f02926
+-        DOWNLOAD_EXTRACT_TIMESTAMP true
 -        TIMEOUT 30
 -        DOWNLOAD_NO_PROGRESS true
 -        INSTALL_COMMAND "")
@@ -29,27 +20,23 @@ index ddba1be..3396705 100644
 -    ExternalProject_Get_Property(googletest SOURCE_DIR)
 -    include_directories(${SOURCE_DIR}/googlemock/include ${SOURCE_DIR}/googletest/include)
 -    ExternalProject_Get_Property(googletest BINARY_DIR)
--    link_directories(${BINARY_DIR}/googlemock ${BINARY_DIR}/googlemock/gtest)
+-    link_directories(${BINARY_DIR}/lib)
      set(GMOCK_BOTH_LIBRARIES gmock_main gmock gtest)
 -    set_property(DIRECTORY PROPERTY CLEAN_NO_CUSTOM "${CMAKE_CURRENT_BINARY_DIR}/googletest")
 -    unset(SOURCE_DIR)
 -    unset(BINARY_DIR)
--
+
      enable_testing()
      add_subdirectory(tests)
-     add_subdirectory(tests/runners/)
 diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
 index 859c048..58ab5c2 100644
 --- a/tests/CMakeLists.txt
 +++ b/tests/CMakeLists.txt
 @@ -2,7 +2,6 @@ include(GoogleTest)
- 
+
  function(add_gmock_test target)
      add_executable(${target} ${ARGN})
 -    add_dependencies(${target} googletest)
      target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
      target_include_directories(${target} PRIVATE ${JSONCPP_INCLUDE_DIRS})
      gtest_discover_tests(${target})
--- 
-2.22.0
-
diff --git a/pkgs/applications/audio/radiotray-ng/tests-c++17.patch b/pkgs/applications/audio/radiotray-ng/tests-c++17.patch
new file mode 100644
index 000000000000..750c12f6d211
--- /dev/null
+++ b/pkgs/applications/audio/radiotray-ng/tests-c++17.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 58ab5c2..4f56a25 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -1,5 +1,7 @@
+ include(GoogleTest)
+ 
++set(CMAKE_CXX_STANDARD 17)
++
+ function(add_gmock_test target)
+     add_executable(${target} ${ARGN})
+     target_link_libraries(${target} config playlist bookmarks event_bus ${GMOCK_BOTH_LIBRARIES} ${XDG_BASEDIR_LIBRARIES} ${Boost_LIBRARIES} ${CURL_LIBRARIES} ${JSONCPP_LIBRARIES} pthread)
+diff --git a/tests/bookmarks_test.cpp b/tests/bookmarks_test.cpp
+index 2d72356..97f898a 100644
+--- a/tests/bookmarks_test.cpp
++++ b/tests/bookmarks_test.cpp
+@@ -215,7 +215,7 @@ TEST(Bookmarks, test_that_stations_are_added_and_removed_from_a_group_and_moved)
+ 	ASSERT_FALSE(bm[0].stations[0].notifications);
+ 
+ 	// vector only throws when using at()
+-	EXPECT_THROW(bm[0].stations.at(100), std::out_of_range);
++	EXPECT_THROW(static_cast<void>(bm[0].stations.at(100)), std::out_of_range);
+ 	EXPECT_THROW(bm[1], std::out_of_range);
+ }
+ 

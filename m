From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 4.0.1 -> 4.1.0
Date: Wed, 02 Dec 2026 19:39:31 +0000
Message-ID: <596775.patch.dcbdf2adfb02@nixpkgs.nixlore.dev>
In-Reply-To: <596775@nixpkgs.nixlore.dev>
References: <596775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596775/commits/dcbdf2adfb0265b67a54b1449c1510be10eab0b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/4.0.1...4.1.0

Changelog: https://mujoco.readthedocs.io/en/4.1.0/changelog.html
---
 .../mujoco-system-deps-dont-fetch.patch       | 64 +++++++++++--------
 pkgs/by-name/mu/mujoco/package.nix            |  8 +--
 .../python-modules/dm-control/default.nix     |  4 +-
 .../python-modules/mujoco-core/default.nix    |  2 +-
 .../python-modules/mujoco-warp/default.nix    |  2 +-
 .../python-modules/mujoco/default.nix         |  2 +-
 6 files changed, 46 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
index c76976593371..8980cde31fd4 100644
--- a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
+++ b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index fa3d0d5..bab1f00 100644
+index 1680cd5..6d9d6a2 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -212,7 +212,7 @@ target_link_libraries(
+@@ -217,7 +217,7 @@ target_link_libraries(
            lodepng
            qhullstatic_r
            tinyobjloader
@@ -12,10 +12,10 @@ index fa3d0d5..bab1f00 100644
  
  if(NOT EMSCRIPTEN)
 diff --git a/cmake/FindOrFetch.cmake b/cmake/FindOrFetch.cmake
-index ca9b0ad..e9ca1e5 100644
+index 74202ba..a70c6cf 100644
 --- a/cmake/FindOrFetch.cmake
 +++ b/cmake/FindOrFetch.cmake
-@@ -173,16 +173,8 @@ if(NOT COMMAND FindOrFetch)
+@@ -186,16 +186,8 @@ if(NOT COMMAND FindOrFetch)
          else()
            find_package(Git REQUIRED)
            message(STATUS "mujoco::FindOrFetch: Using FetchContent for ${_ARGS_LIBRARY_NAME}: ${_ARGS_GIT_REPO}")
@@ -31,17 +31,22 @@ index ca9b0ad..e9ca1e5 100644
 -              COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> submodule update --init --recursive --depth 1
              PATCH_COMMAND ${_WRAPPED_PATCH_COMMAND}
              UPDATE_DISCONNECTED TRUE
-           )
+             ${_DECLARE_EXTRA_ARGS}
 diff --git a/cmake/MujocoDependencies.cmake b/cmake/MujocoDependencies.cmake
-index 9831d40..61bb867 100644
+index 68accb2..5d00ed8 100644
 --- a/cmake/MujocoDependencies.cmake
 +++ b/cmake/MujocoDependencies.cmake
-@@ -86,19 +86,8 @@ set(BUILD_SHARED_LIBS
+@@ -86,8 +86,6 @@ set(BUILD_SHARED_LIBS
  include(third_party_deps/lodepng)
  
  if(NOT TARGET marchingcubecpp)
 -  find_package(Git REQUIRED)
 -  _mujoco_ensure_git_retry_script()
+   if(CMAKE_VERSION VERSION_GREATER_EQUAL "3.18")
+     set(_MARCHINGCUBE_EXTRA_ARGS SOURCE_SUBDIR _mujoco_header_only)
+   else()
+@@ -95,15 +93,6 @@ if(NOT TARGET marchingcubecpp)
+   endif()
    FetchContent_Declare(
      marchingcubecpp
 -    # GIT_REPOSITORY https://github.com/aparis69/MarchingCubeCpp.git
@@ -53,10 +58,10 @@ index 9831d40..61bb867 100644
 -      COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
 -      COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
 -    UPDATE_DISCONNECTED TRUE
+     ${_MARCHINGCUBE_EXTRA_ARGS}
    )
  
-   FetchContent_GetProperties(marchingcubecpp)
-@@ -121,10 +110,6 @@ findorfetch(
+@@ -131,10 +120,6 @@ findorfetch(
    qhull
    LIBRARY_NAME
    qhull
@@ -67,7 +72,7 @@ index 9831d40..61bb867 100644
    TARGETS
    qhull
    EXCLUDE_FROM_ALL
-@@ -146,10 +131,6 @@ findorfetch(
+@@ -156,10 +141,6 @@ findorfetch(
    tinyxml2
    LIBRARY_NAME
    tinyxml2
@@ -78,7 +83,7 @@ index 9831d40..61bb867 100644
    TARGETS
    tinyxml2
    EXCLUDE_FROM_ALL
-@@ -169,10 +150,6 @@ findorfetch(
+@@ -179,10 +160,6 @@ findorfetch(
    tinyobjloader
    LIBRARY_NAME
    tinyobjloader
@@ -89,7 +94,7 @@ index 9831d40..61bb867 100644
    TARGETS
    tinyobjloader
    EXCLUDE_FROM_ALL
-@@ -207,10 +184,6 @@ findorfetch(
+@@ -217,10 +194,6 @@ findorfetch(
    ccd
    LIBRARY_NAME
    ccd
@@ -100,16 +105,16 @@ index 9831d40..61bb867 100644
    TARGETS
    ccd
    EXCLUDE_FROM_ALL
-@@ -243,8 +216,6 @@ endif()
- set(BUILD_TESTS OFF)
+@@ -258,8 +231,6 @@ if(NOT DEFINED CMAKE_POLICY_VERSION_MINIMUM)
+ endif()
  fetchpackage(
    PACKAGE_NAME  miniz
 -  GIT_REPO      https://github.com/richgel999/miniz.git
 -  GIT_TAG       ${MUJOCO_DEP_VERSION_miniz}
    TARGETS       miniz
  )
- if(_BUILD_TESTS_WAS_DEFINED)
-@@ -276,10 +247,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
+ if(CMAKE_POLICY_VERSION_MINIMUM_LOCALLY_DEFINED)
+@@ -314,10 +285,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
      absl
      LIBRARY_NAME
      abseil-cpp
@@ -120,7 +125,7 @@ index 9831d40..61bb867 100644
      TARGETS
      absl::core_headers
      EXCLUDE_FROM_ALL
-@@ -308,10 +275,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -352,10 +319,6 @@ if(MUJOCO_BUILD_TESTS)
      GTest
      LIBRARY_NAME
      googletest
@@ -131,7 +136,7 @@ index 9831d40..61bb867 100644
      TARGETS
      gtest
      gmock
-@@ -340,10 +303,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -384,10 +347,6 @@ if(MUJOCO_BUILD_TESTS)
      benchmark
      LIBRARY_NAME
      benchmark
@@ -142,12 +147,17 @@ index 9831d40..61bb867 100644
      TARGETS
      benchmark::benchmark
      benchmark::benchmark_main
-@@ -358,19 +317,8 @@ if(MUJOCO_TEST_PYTHON_UTIL)
+@@ -402,8 +361,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
      # Support new IN_LIST if() operator.
      set(CMAKE_POLICY_DEFAULT_CMP0057 NEW)
  
 -    find_package(Git REQUIRED)
 -    _mujoco_ensure_git_retry_script()
+     if(CMAKE_VERSION VERSION_GREATER_EQUAL "3.18")
+       set(_EIGEN3_EXTRA_ARGS SOURCE_SUBDIR _mujoco_header_only)
+     else()
+@@ -411,15 +368,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
+     endif()
      FetchContent_Declare(
        Eigen3
 -      # GIT_REPOSITORY https://gitlab.com/libeigen/eigen.git
@@ -159,9 +169,9 @@ index 9831d40..61bb867 100644
 -        COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_Eigen3}
 -        COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
 -      UPDATE_DISCONNECTED TRUE
+       ${_EIGEN3_EXTRA_ARGS}
      )
  
-     FetchContent_GetProperties(Eigen3)
 diff --git a/cmake/third_party_deps/lodepng.cmake b/cmake/third_party_deps/lodepng.cmake
 index c6e4c38..a6c6331 100644
 --- a/cmake/third_party_deps/lodepng.cmake
@@ -175,10 +185,10 @@ index c6e4c38..a6c6331 100644
      CUSTOM_CMAKE  "${CMAKE_CURRENT_LIST_DIR}/lodepng/CMakeLists.txt"
  )
 diff --git a/python/mujoco/util/CMakeLists.txt b/python/mujoco/util/CMakeLists.txt
-index 666a372..d89bb49 100644
+index 4d632cd..d1b2a66 100644
 --- a/python/mujoco/util/CMakeLists.txt
 +++ b/python/mujoco/util/CMakeLists.txt
-@@ -63,8 +63,8 @@ if(BUILD_TESTING)
+@@ -62,8 +62,8 @@ if(BUILD_TESTING)
    target_link_libraries(
      array_traits_test
      array_traits
@@ -189,7 +199,7 @@ index 666a372..d89bb49 100644
    )
    gtest_add_tests(TARGET array_traits_test SOURCES array_traits_test.cc)
  
-@@ -72,8 +72,8 @@ if(BUILD_TESTING)
+@@ -71,8 +71,8 @@ if(BUILD_TESTING)
    target_link_libraries(
      func_traits_test
      func_traits
@@ -200,7 +210,7 @@ index 666a372..d89bb49 100644
    )
    gtest_add_tests(TARGET func_traits_test SOURCES func_traits_test.cc)
  
-@@ -81,8 +81,8 @@ if(BUILD_TESTING)
+@@ -80,8 +80,8 @@ if(BUILD_TESTING)
    target_link_libraries(
      func_wrap_test
      func_wrap
@@ -211,7 +221,7 @@ index 666a372..d89bb49 100644
    )
    gtest_add_tests(TARGET func_wrap_test SOURCES func_wrap_test.cc)
  
-@@ -90,8 +90,8 @@ if(BUILD_TESTING)
+@@ -89,8 +89,8 @@ if(BUILD_TESTING)
    target_link_libraries(
      tuple_tools_test
      func_wrap
@@ -223,10 +233,10 @@ index 666a372..d89bb49 100644
    gtest_add_tests(TARGET tuple_tools_test SOURCES tuple_tools_test.cc)
  endif()
 diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index f6d1f22..813515c 100644
+index d1f76d8..5006039 100644
 --- a/test/CMakeLists.txt
 +++ b/test/CMakeLists.txt
-@@ -123,8 +123,8 @@ target_link_libraries(
+@@ -126,8 +126,8 @@ target_link_libraries(
           absl::synchronization
           absl::flat_hash_map
           absl::flat_hash_set
diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index a1b49f899469..7a132e7ecb40 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -26,8 +26,8 @@ let
     benchmark = fetchFromGitHub {
       owner = "google";
       repo = "benchmark";
-      rev = "a6b4a9f00b36c19af9997d68a1cf6e0b5b3d032c";
-      hash = "sha256-yJzrkJxJUtCXmBJK474mu4MHJTT6ZnNnBRNwuCkRHEo=";
+      rev = "bb67fdf279965081f2b7f971643a3b9ed63cb8bb";
+      hash = "sha256-qW0dGw0Igo074+/ENWtTBOAEVGK15RHBLhFof7nBiII=";
     };
     ccd = fetchFromGitHub {
       owner = "danfis";
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "4.0.1";
+  version = "4.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-xJh8jrgoUTsN8fUjg4Q1IzStq5/SWTVhZUo5PKdiJ5c=";
+    hash = "sha256-4VI5LhtMV+wkO7OCZQZbdUrY9R2V7meJ/Rk1tvsWCnI=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index c21bcc95732b..96db9a3b6eb6 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.52";
+  version = "1.0.53";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "dm_control";
     tag = finalAttrs.version;
-    hash = "sha256-LuvYF8pQkcXq0w8ubEt9aMxT0eCot1dEUfTGrIzAFHI=";
+    hash = "sha256-tr+TNMqMLN15ojtY3xML5yKB6BO28kPVssUV0OsITCc=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco-core/default.nix b/pkgs/development/python-modules/mujoco-core/default.nix
index 49e5460c9cc3..4eb9972005b1 100644
--- a/pkgs/development/python-modules/mujoco-core/default.nix
+++ b/pkgs/development/python-modules/mujoco-core/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "mujoco_core";
     inherit (finalAttrs) version;
-    hash = "sha256-BiiDysA1sbOuanaczNFV7MjwbYwcsATDPgHRyw8Mz0k=";
+    hash = "sha256-W+gbVR28SX71cM31lZWDijTtSrR1VErJV4AX/kkCP3w=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index 382f3bdb03fe..db636978c21f 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f/SNbWrit7mCarA0nhh0nzTe8M0sAFtGvs+KniqLw1o=";
+    hash = "sha256-6oCyWmqQwwM3v7FMPKfjng2vESRkIjp/z7qmcGlHAYE=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 2bdd724cc340..aa9196bb252e 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-v2aflEKIA4Vxp527uYyelNS5stl+quXJjPdfdL4vHG0=";
+    hash = "sha256-pOG8m5eauvCQiQyrsUVs/mWQWG0DWeEsYQgTxsHRoHk=";
   };
 
   build-system = [ setuptools ];

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 3.14.0 -> 3.15.0
Date: Mon, 05 Oct 2026 20:52:42 +0000
Message-ID: <570623.patch.150f3b72cef8@nixpkgs.nixlore.dev>
In-Reply-To: <570623@nixpkgs.nixlore.dev>
References: <570623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570623/commits/150f3b72cef812b376e8e2a62a3b8a75e2d324a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/3.14.0...3.15.0

Changelog: https://mujoco.readthedocs.io/en/3.15.0/changelog.html
---
 .../mujoco-system-deps-dont-fetch.patch       | 28 +++++++++++++++----
 pkgs/by-name/mu/mujoco/package.nix            | 12 ++++----
 .../python-modules/mujoco-mjx/default.nix     |  2 +-
 .../python-modules/mujoco-warp/default.nix    |  2 +-
 .../python-modules/mujoco/default.nix         |  7 ++++-
 5 files changed, 37 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
index 6ba0e5f303b3..48240a94a834 100644
--- a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
+++ b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
@@ -1,5 +1,5 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 54aadcca..070057a3 100644
+index 21a3181a..250918de 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -210,7 +210,7 @@ target_link_libraries(
@@ -11,8 +11,26 @@ index 54aadcca..070057a3 100644
  )
  
  if(NOT EMSCRIPTEN)
+diff --git a/cmake/FindOrFetch.cmake b/cmake/FindOrFetch.cmake
+index 12ace957..c41c6776 100644
+--- a/cmake/FindOrFetch.cmake
++++ b/cmake/FindOrFetch.cmake
+@@ -138,13 +138,6 @@ if(NOT COMMAND FindOrFetch)
+           message(STATUS "mujoco::FindOrFetch: Using FetchContent for ${_ARGS_LIBRARY_NAME}: ${_ARGS_GIT_REPO}")
+           FetchContent_Declare(
+             ${_ARGS_LIBRARY_NAME}
+-            DOWNLOAD_COMMAND
+-              ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
+-              COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
+-              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin ${_ARGS_GIT_REPO}
+-              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${_ARGS_GIT_TAG}
+-              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
+-              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> submodule update --init --recursive --depth 1
+             PATCH_COMMAND ${_WRAPPED_PATCH_COMMAND}
+             UPDATE_DISCONNECTED TRUE
+           )
 diff --git a/cmake/MujocoDependencies.cmake b/cmake/MujocoDependencies.cmake
-index 6e205a7d..815d1c90 100644
+index cc602ace..2760cb23 100644
 --- a/cmake/MujocoDependencies.cmake
 +++ b/cmake/MujocoDependencies.cmake
 @@ -88,8 +88,6 @@ include(third_party_deps/lodepng)
@@ -120,7 +138,7 @@ index 6e205a7d..815d1c90 100644
  
      FetchContent_GetProperties(Eigen3)
 diff --git a/cmake/third_party_deps/lodepng.cmake b/cmake/third_party_deps/lodepng.cmake
-index b604f052..9f4d531d 100644
+index c6e4c384..a6c6331b 100644
 --- a/cmake/third_party_deps/lodepng.cmake
 +++ b/cmake/third_party_deps/lodepng.cmake
 @@ -22,7 +22,5 @@ include(FindOrFetch)
@@ -180,10 +198,10 @@ index 666a3725..d89bb499 100644
    gtest_add_tests(TARGET tuple_tools_test SOURCES tuple_tools_test.cc)
  endif()
 diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index f1bbba61..4c3ee22d 100644
+index df7974a1..dcbe56bb 100644
 --- a/test/CMakeLists.txt
 +++ b/test/CMakeLists.txt
-@@ -98,8 +98,8 @@ target_link_libraries(
+@@ -105,8 +105,8 @@ target_link_libraries(
           absl::synchronization
           absl::flat_hash_map
           absl::flat_hash_set
diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 34759ebf0f24..651669fcdb8f 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -38,8 +38,8 @@ let
     eigen3 = fetchFromGitLab {
       owner = "libeigen";
       repo = "eigen";
-      rev = "ea13a98decd497a8c5588fb5de71b57bcf10d864";
-      hash = "sha256-v9bNWc9yfK3vG8hYhQ7vkc7DHaoPF6RAKfX9kC0Gw8c=";
+      rev = "087757ad50159b5bd86ab73e4df34e6b4ea74258";
+      hash = "sha256-TkL3tRL+hw7zHO3NUviaKDNUsrZQJJ+LqeQWaFl5TpU=";
     };
     googletest = fetchFromGitHub {
       owner = "google";
@@ -82,15 +82,15 @@ let
     lodepng = fetchFromGitHub {
       owner = "lvandeve";
       repo = "lodepng";
-      rev = "17d08dd26cac4d63f43af217ebd70318bfb8189c";
-      hash = "sha256-vnw52G0lY68471dzH7NXc++bTbLRsITSxGYXOTicA5w=";
+      rev = "22561883dd63fd1850f18e1f6adac321e4f609b0";
+      hash = "sha256-JscUapUNVs2n0Ky08dksFCigBv83DcbxWHcaktqYP7Y=";
     };
   };
 
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "3.14.0";
+  version = "3.15.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-9h2glQJHeXjLgAwFx2g78O9p3euovKLRtlkD++6Qn+A=";
+    hash = "sha256-o3WtBj64YZ3oqqOih5lMtdL8jxLj+1Hwu0GfMbOOYfg=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-mjx/default.nix b/pkgs/development/python-modules/mujoco-mjx/default.nix
index 9fc2ebe280d6..7e6acf652166 100644
--- a/pkgs/development/python-modules/mujoco-mjx/default.nix
+++ b/pkgs/development/python-modules/mujoco-mjx/default.nix
@@ -22,8 +22,8 @@
 buildPythonPackage {
   pname = "mujoco-mjx";
   inherit (mujoco-main) src version;
-
   pyproject = true;
+  __structuredAttrs = true;
 
   sourceRoot = "${mujoco-main.src.name}/mjx";
 
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index a3364670c7ca..91e23db165b8 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2e/Wa3MtJajzp24XyEIOQx5l1/1SMPnecINn9geLrDo=";
+    hash = "sha256-BIKz7k7r9TPzbP7V6CxbJdHW1C3wJnL6R4Olmx3CGIA=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index e70c09ce9b43..129452ef6db2 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   # in the project's CI.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-91oHMfb9gpOHobqcmniR7+xCkABRemw/mvmPQXNdO28=";
+    hash = "sha256-JqgL8mwxzFkiGrIHT5NkmnvuDbh/hkYgKZXcIGWiHn4=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -93,6 +93,11 @@ buildPythonPackage (finalAttrs: {
       # cmake/third_party_deps/lodepng.cmake and uses fetchpackage (same-line args)
       + ''
         ${lib.getExe perl} -0777 -i -pe "s/GIT_REPO[^\n]*\n[^\n]*GIT_TAG[^\n]*\n//g" mujoco/cmake/third_party_deps/lodepng.cmake
+      ''
+      # In 3.15.0, FindOrFetch switched to a git-based DOWNLOAD_COMMAND which would wipe the
+      # prefilled sources
+      + ''
+        ${lib.getExe perl} -0777 -i -pe "s/ *find_package\(Git REQUIRED\)\n//; s/ *DOWNLOAD_COMMAND\n(?:[^\n]*\n)*?[^\n]*submodule update[^\n]*\n//" mujoco/cmake/FindOrFetch.cmake
 
         build="build/temp.${platform}-cpython-${pythonVersionMajorMinor}"
         mkdir -p $build/_deps

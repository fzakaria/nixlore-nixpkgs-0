From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 3.17.0 -> 4.0.0
Date: Fri, 06 Nov 2026 17:31:13 +0000
Message-ID: <584101.patch.18bfe37b0754@nixpkgs.nixlore.dev>
In-Reply-To: <584101@nixpkgs.nixlore.dev>
References: <584101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584101/commits/18bfe37b075464c0de68bc6fab166f56a1e70c8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/3.17.0...4.0.0

Changelog: https://mujoco.readthedocs.io/en/4.0.0/changelog.html

The python bindings have been split upstream: `mujoco` is now a metapackage
depending on `mujoco-core` (the actual bindings) and `mujoco-studio`.
- Add `python3Packages.mujoco-core`
- Turn `python3Packages.mujoco` into the metapackage (without the
  unpackaged `mujoco-studio`, which requires google/filament)

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../mujoco-system-deps-dont-fetch.patch       |  75 +++++++----
 pkgs/by-name/mu/mujoco/package.nix            |  11 +-
 .../python-modules/mujoco-core/default.nix    | 123 ++++++++++++++++++
 .../python-modules/mujoco-warp/default.nix    |   2 +-
 .../python-modules/mujoco/default.nix         | 104 +++------------
 pkgs/top-level/python-packages.nix            |   4 +-
 6 files changed, 203 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/development/python-modules/mujoco-core/default.nix

diff --git a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
index 48240a94a834..c76976593371 100644
--- a/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
+++ b/pkgs/by-name/mu/mujoco/mujoco-system-deps-dont-fetch.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 21a3181a..250918de 100644
+index fa3d0d5..bab1f00 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -210,7 +210,7 @@ target_link_libraries(
+@@ -212,7 +212,7 @@ target_link_libraries(
            lodepng
            qhullstatic_r
            tinyobjloader
@@ -12,37 +12,51 @@ index 21a3181a..250918de 100644
  
  if(NOT EMSCRIPTEN)
 diff --git a/cmake/FindOrFetch.cmake b/cmake/FindOrFetch.cmake
-index 12ace957..c41c6776 100644
+index ca9b0ad..e9ca1e5 100644
 --- a/cmake/FindOrFetch.cmake
 +++ b/cmake/FindOrFetch.cmake
-@@ -138,13 +138,6 @@ if(NOT COMMAND FindOrFetch)
+@@ -173,16 +173,8 @@ if(NOT COMMAND FindOrFetch)
+         else()
+           find_package(Git REQUIRED)
            message(STATUS "mujoco::FindOrFetch: Using FetchContent for ${_ARGS_LIBRARY_NAME}: ${_ARGS_GIT_REPO}")
+-          _mujoco_ensure_git_retry_script()
            FetchContent_Declare(
              ${_ARGS_LIBRARY_NAME}
 -            DOWNLOAD_COMMAND
 -              ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
 -              COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
 -              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin ${_ARGS_GIT_REPO}
--              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${_ARGS_GIT_TAG}
+-              COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${_ARGS_GIT_TAG}
 -              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
--              COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> submodule update --init --recursive --depth 1
+-              COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> submodule update --init --recursive --depth 1
              PATCH_COMMAND ${_WRAPPED_PATCH_COMMAND}
              UPDATE_DISCONNECTED TRUE
            )
 diff --git a/cmake/MujocoDependencies.cmake b/cmake/MujocoDependencies.cmake
-index cc602ace..2760cb23 100644
+index 9831d40..61bb867 100644
 --- a/cmake/MujocoDependencies.cmake
 +++ b/cmake/MujocoDependencies.cmake
-@@ -88,8 +88,6 @@ include(third_party_deps/lodepng)
+@@ -86,19 +86,8 @@ set(BUILD_SHARED_LIBS
+ include(third_party_deps/lodepng)
+ 
  if(NOT TARGET marchingcubecpp)
+-  find_package(Git REQUIRED)
+-  _mujoco_ensure_git_retry_script()
    FetchContent_Declare(
      marchingcubecpp
--    GIT_REPOSITORY https://github.com/aparis69/MarchingCubeCpp.git
--    GIT_TAG ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
+-    # GIT_REPOSITORY https://github.com/aparis69/MarchingCubeCpp.git
+-    # GIT_TAG ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
+-    DOWNLOAD_COMMAND
+-      ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
+-      COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
+-      COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin https://github.com/aparis69/MarchingCubeCpp.git
+-      COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_MarchingCubeCpp}
+-      COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
+-    UPDATE_DISCONNECTED TRUE
    )
  
    FetchContent_GetProperties(marchingcubecpp)
-@@ -112,10 +110,6 @@ findorfetch(
+@@ -121,10 +110,6 @@ findorfetch(
    qhull
    LIBRARY_NAME
    qhull
@@ -53,7 +67,7 @@ index cc602ace..2760cb23 100644
    TARGETS
    qhull
    EXCLUDE_FROM_ALL
-@@ -137,10 +131,6 @@ findorfetch(
+@@ -146,10 +131,6 @@ findorfetch(
    tinyxml2
    LIBRARY_NAME
    tinyxml2
@@ -64,7 +78,7 @@ index cc602ace..2760cb23 100644
    TARGETS
    tinyxml2
    EXCLUDE_FROM_ALL
-@@ -160,10 +150,6 @@ findorfetch(
+@@ -169,10 +150,6 @@ findorfetch(
    tinyobjloader
    LIBRARY_NAME
    tinyobjloader
@@ -75,7 +89,7 @@ index cc602ace..2760cb23 100644
    TARGETS
    tinyobjloader
    EXCLUDE_FROM_ALL
-@@ -198,10 +184,6 @@ findorfetch(
+@@ -207,10 +184,6 @@ findorfetch(
    ccd
    LIBRARY_NAME
    ccd
@@ -86,7 +100,7 @@ index cc602ace..2760cb23 100644
    TARGETS
    ccd
    EXCLUDE_FROM_ALL
-@@ -234,8 +216,6 @@ endif()
+@@ -243,8 +216,6 @@ endif()
  set(BUILD_TESTS OFF)
  fetchpackage(
    PACKAGE_NAME  miniz
@@ -95,7 +109,7 @@ index cc602ace..2760cb23 100644
    TARGETS       miniz
  )
  if(_BUILD_TESTS_WAS_DEFINED)
-@@ -267,10 +247,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
+@@ -276,10 +247,6 @@ if(MUJOCO_BUILD_TESTS OR MUJOCO_BUILD_STUDIO OR MUJOCO_USE_FILAMENT)
      absl
      LIBRARY_NAME
      abseil-cpp
@@ -106,7 +120,7 @@ index cc602ace..2760cb23 100644
      TARGETS
      absl::core_headers
      EXCLUDE_FROM_ALL
-@@ -299,10 +275,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -308,10 +275,6 @@ if(MUJOCO_BUILD_TESTS)
      GTest
      LIBRARY_NAME
      googletest
@@ -117,7 +131,7 @@ index cc602ace..2760cb23 100644
      TARGETS
      gtest
      gmock
-@@ -331,10 +303,6 @@ if(MUJOCO_BUILD_TESTS)
+@@ -340,10 +303,6 @@ if(MUJOCO_BUILD_TESTS)
      benchmark
      LIBRARY_NAME
      benchmark
@@ -128,17 +142,28 @@ index cc602ace..2760cb23 100644
      TARGETS
      benchmark::benchmark
      benchmark::benchmark_main
-@@ -351,8 +319,6 @@ if(MUJOCO_TEST_PYTHON_UTIL)
+@@ -358,19 +317,8 @@ if(MUJOCO_TEST_PYTHON_UTIL)
+     # Support new IN_LIST if() operator.
+     set(CMAKE_POLICY_DEFAULT_CMP0057 NEW)
  
+-    find_package(Git REQUIRED)
+-    _mujoco_ensure_git_retry_script()
      FetchContent_Declare(
        Eigen3
--      GIT_REPOSITORY https://gitlab.com/libeigen/eigen.git
--      GIT_TAG ${MUJOCO_DEP_VERSION_Eigen3}
+-      # GIT_REPOSITORY https://gitlab.com/libeigen/eigen.git
+-      # GIT_TAG ${MUJOCO_DEP_VERSION_Eigen3}
+-      DOWNLOAD_COMMAND
+-        ${CMAKE_COMMAND} -E rm -rf <SOURCE_DIR>
+-        COMMAND ${GIT_EXECUTABLE} init <SOURCE_DIR>
+-        COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> remote add origin https://gitlab.com/libeigen/eigen.git
+-        COMMAND ${CMAKE_COMMAND} -P "${_MUJOCO_GIT_RETRY_SCRIPT}" -- ${GIT_EXECUTABLE} -C <SOURCE_DIR> fetch --depth 1 origin ${MUJOCO_DEP_VERSION_Eigen3}
+-        COMMAND ${GIT_EXECUTABLE} -C <SOURCE_DIR> -c advice.detachedHead=false checkout FETCH_HEAD
+-      UPDATE_DISCONNECTED TRUE
      )
  
      FetchContent_GetProperties(Eigen3)
 diff --git a/cmake/third_party_deps/lodepng.cmake b/cmake/third_party_deps/lodepng.cmake
-index c6e4c384..a6c6331b 100644
+index c6e4c38..a6c6331 100644
 --- a/cmake/third_party_deps/lodepng.cmake
 +++ b/cmake/third_party_deps/lodepng.cmake
 @@ -22,7 +22,5 @@ include(FindOrFetch)
@@ -150,7 +175,7 @@ index c6e4c384..a6c6331b 100644
      CUSTOM_CMAKE  "${CMAKE_CURRENT_LIST_DIR}/lodepng/CMakeLists.txt"
  )
 diff --git a/python/mujoco/util/CMakeLists.txt b/python/mujoco/util/CMakeLists.txt
-index 666a3725..d89bb499 100644
+index 666a372..d89bb49 100644
 --- a/python/mujoco/util/CMakeLists.txt
 +++ b/python/mujoco/util/CMakeLists.txt
 @@ -63,8 +63,8 @@ if(BUILD_TESTING)
@@ -198,10 +223,10 @@ index 666a3725..d89bb499 100644
    gtest_add_tests(TARGET tuple_tools_test SOURCES tuple_tools_test.cc)
  endif()
 diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index df7974a1..dcbe56bb 100644
+index f6d1f22..813515c 100644
 --- a/test/CMakeLists.txt
 +++ b/test/CMakeLists.txt
-@@ -105,8 +105,8 @@ target_link_libraries(
+@@ -123,8 +123,8 @@ target_link_libraries(
           absl::synchronization
           absl::flat_hash_map
           absl::flat_hash_set
diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index ff90cdf36bab..3709c2102799 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -38,8 +38,8 @@ let
     eigen3 = fetchFromGitLab {
       owner = "libeigen";
       repo = "eigen";
-      rev = "b1f8b0c3b8db9c3711349144acf951226700ddb4";
-      hash = "sha256-R8VxOEjJvkBCcQRWpTi9oWI3Mhxp31wrOcQ2IQN3GIw=";
+      rev = "1da510b8155f8fa81924616dcc517ecc4202e4d3";
+      hash = "sha256-8Dljp09cMal3CJuRrt9lZFnG/ABmF1kUU/jZ4mr4uu0=";
     };
     googletest = fetchFromGitHub {
       owner = "google";
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "3.17.0";
+  version = "4.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-sa8mqUk28IMwjXZSc1xGBWxutnf/q/Yf12TwpqBJyE4=";
+    hash = "sha256-Cj4Z5OKzX8gQfSjNrL/EzK2eOkos0ibX3gkZ/qdIhag=";
   };
 
   patches = [
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Install plugins to expose them in python to fix mujoco-warp tests
   # ref. https://github.com/google-deepmind/mujoco/pull/3602
   postPatch = ''
-    for plugin in actuator elasticity sensor; do
+    for plugin in actuator sensor; do
       echo "install(TARGETS $plugin)" >> plugin/$plugin/CMakeLists.txt
     done
 
@@ -191,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     tests = {
       pythonMujoco = python3Packages.mujoco;
+      pythonMujocoCore = python3Packages.mujoco-core;
       pythonMujocoMjx = python3Packages.mujoco-mjx;
     };
   };
diff --git a/pkgs/development/python-modules/mujoco-core/default.nix b/pkgs/development/python-modules/mujoco-core/default.nix
new file mode 100644
index 000000000000..e78c07961b8b
--- /dev/null
+++ b/pkgs/development/python-modules/mujoco-core/default.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+
+  # nativeBuildInputs
+  cmake,
+
+  # build-system
+  setuptools,
+
+  # buildInputs
+  glfw3,
+  mujoco,
+  pybind11,
+
+  # dependencies
+  numpy,
+
+  # optional-dependencies
+  glfw,
+  pyopengl,
+
+  perl,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mujoco-core";
+  inherit (mujoco) version;
+  pyproject = true;
+
+  # We do not fetch from the repository because the PyPi tarball is
+  # impurely build via
+  # <https://github.com/google-deepmind/mujoco/blob/main/python/make_sdist.sh>
+  # in the project's CI.
+  src = fetchPypi {
+    pname = "mujoco_core";
+    inherit (finalAttrs) version;
+    hash = "sha256-cwDMIy8nzrhpSqRbJseQZn7r1KBihhVrSblybjvx188=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  dontUseCmakeConfigure = true;
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    glfw3
+    mujoco
+    pybind11
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  optional-dependencies = {
+    rendering = [
+      glfw
+      pyopengl
+    ];
+  };
+
+  pythonImportsCheck = [ "mujoco" ];
+
+  env.MUJOCO_PATH = "${mujoco}";
+  env.MUJOCO_PLUGIN_PATH = "${mujoco}/lib";
+  env.MUJOCO_CMAKE_ARGS = lib.concatStringsSep " " [
+    (lib.cmakeBool "MUJOCO_SIMULATE_USE_SYSTEM_GLFW" true)
+    (lib.cmakeBool "MUJOCO_PYTHON_USE_SYSTEM_PYBIND11" true)
+  ];
+
+  preConfigure =
+    # Use non-system eigen3, lodepng, abseil: Remove mirror info and prefill
+    # dependency directory. $build from setuptools.
+    (
+      let
+        # E.g. 3.11.2 -> "311"
+        pythonVersionMajorMinor =
+          with lib.versions;
+          "${major python.pythonVersion}${minor python.pythonVersion}";
+
+        # E.g. "linux-aarch64"
+        platform = with stdenv.hostPlatform.parsed; "${kernel.name}-${cpu.name}";
+      in
+      ''
+        ${lib.getExe perl} -0777 -i -pe "s/GIT_REPO\n.*\n.*GIT_TAG\n.*\n//gm" mujoco/CMakeLists.txt
+      ''
+      # In 3.13.0, lodepng moved from simulate/CMakeLists.txt to
+      # cmake/third_party_deps/lodepng.cmake and uses fetchpackage (same-line args)
+      + ''
+        ${lib.getExe perl} -0777 -i -pe "s/GIT_REPO[^\n]*\n[^\n]*GIT_TAG[^\n]*\n//g" mujoco/cmake/third_party_deps/lodepng.cmake
+      ''
+      # In 3.15.0, FindOrFetch switched to a git-based DOWNLOAD_COMMAND which would wipe the
+      # prefilled sources
+      + ''
+        ${lib.getExe perl} -0777 -i -pe "s/ *find_package\(Git REQUIRED\)\n//; s/ *DOWNLOAD_COMMAND\n(?:[^\n]*\n)*?[^\n]*submodule update[^\n]*\n//" mujoco/cmake/FindOrFetch.cmake
+
+        build="build/temp.${platform}-cpython-${pythonVersionMajorMinor}"
+        mkdir -p $build/_deps
+      ''
+      # lodepng needs a custom CMakeLists.txt copied into its source dir by FindOrFetch, so it must
+      # be writable
+      + ''
+        cp -r ${mujoco.pin.lodepng} $build/_deps/lodepng-src
+        chmod -R +w $build/_deps/lodepng-src
+        ln -s ${mujoco.pin.eigen3} $build/_deps/eigen-src
+        ln -s ${mujoco.pin.abseil-cpp} $build/_deps/abseil-cpp-src
+      ''
+    );
+
+  meta = {
+    description = "Python bindings for MuJoCo: a general purpose physics simulator (core bindings)";
+    inherit (mujoco.meta) homepage changelog license;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      tmplt
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index 7875ff2ab96a..40ce127e024d 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uk/h7Rl5jrR8fPsYvJ6zy4+y9vMTpQ0mmCQys9eTUg8=";
+    hash = "sha256-5ICPLgtppFgtsHbk3Ek9weROg5lLtV4CynFFGPm6Qss=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 6e83226cbd7c..835b27cc23c0 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -1,123 +1,59 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
 
-  # nativeBuildInputs
-  cmake,
-
   # build-system
   setuptools,
 
-  # buildInputs
-  mujoco,
-  pybind11,
-
   # dependencies
-  absl-py,
-  etils,
   glfw,
+  mujoco-core,
   numpy,
   pyopengl,
-  typing-extensions,
-  websockets,
 
-  perl,
   python,
 }:
 
+# Since 4.0.0, `mujoco` is a metapackage pulling `mujoco-core` (the actual bindings) and
+# `mujoco-studio`.
 buildPythonPackage (finalAttrs: {
   pname = "mujoco";
-  inherit (mujoco) version;
-
+  inherit (mujoco-core) version;
   pyproject = true;
-  __structuredAttrs = true;
 
-  # We do not fetch from the repository because the PyPi tarball is
-  # impurely build via
-  # <https://github.com/google-deepmind/mujoco/blob/main/python/make_sdist.sh>
-  # in the project's CI.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XknBWQXno56qHvscroCagcX1wkOUZ/I+fm44NiTZV74=";
+    hash = "sha256-xQP/cAPdff7hm1da7WpAn7m8Fb+fHEBTiSx5PgW17bM=";
   };
 
-  nativeBuildInputs = [ cmake ];
-
-  dontUseCmakeConfigure = true;
-
   build-system = [ setuptools ];
 
-  buildInputs = [
-    mujoco
-    pybind11
+  pythonRemoveDeps = [
+    # Unpackaged: requires google/filament
+    "mujoco-studio"
   ];
-
   dependencies = [
-    absl-py
-    etils
     glfw
+    mujoco-core
     numpy
     pyopengl
-    typing-extensions
-    websockets
   ];
 
-  pythonImportsCheck = [ "mujoco" ];
-
-  env.MUJOCO_PATH = "${mujoco}";
-  env.MUJOCO_PLUGIN_PATH = "${mujoco}/lib";
-  env.MUJOCO_CMAKE_ARGS = lib.concatStringsSep " " [
-    (lib.cmakeBool "MUJOCO_SIMULATE_USE_SYSTEM_GLFW" true)
-    (lib.cmakeBool "MUJOCO_PYTHON_USE_SYSTEM_PYBIND11" true)
-  ];
+  # Duplicate of the `mujoco/__init__.py` already shipped by mujoco-core
+  postInstall = ''
+    rm -r $out/${python.sitePackages}/mujoco
+  '';
 
-  preConfigure =
-    # Use non-system eigen3, lodepng, abseil: Remove mirror info and prefill
-    # dependency directory. $build from setuptools.
-    (
-      let
-        # E.g. 3.11.2 -> "311"
-        pythonVersionMajorMinor =
-          with lib.versions;
-          "${major python.pythonVersion}${minor python.pythonVersion}";
-
-        # E.g. "linux-aarch64"
-        platform = with stdenv.hostPlatform.parsed; "${kernel.name}-${cpu.name}";
-      in
-      ''
-        ${lib.getExe perl} -0777 -i -pe "s/GIT_REPO\n.*\n.*GIT_TAG\n.*\n//gm" mujoco/CMakeLists.txt
-      ''
-      # In 3.13.0, lodepng moved from simulate/CMakeLists.txt to
-      # cmake/third_party_deps/lodepng.cmake and uses fetchpackage (same-line args)
-      + ''
-        ${lib.getExe perl} -0777 -i -pe "s/GIT_REPO[^\n]*\n[^\n]*GIT_TAG[^\n]*\n//g" mujoco/cmake/third_party_deps/lodepng.cmake
-      ''
-      # In 3.15.0, FindOrFetch switched to a git-based DOWNLOAD_COMMAND which would wipe the
-      # prefilled sources
-      + ''
-        ${lib.getExe perl} -0777 -i -pe "s/ *find_package\(Git REQUIRED\)\n//; s/ *DOWNLOAD_COMMAND\n(?:[^\n]*\n)*?[^\n]*submodule update[^\n]*\n//" mujoco/cmake/FindOrFetch.cmake
-
-        build="build/temp.${platform}-cpython-${pythonVersionMajorMinor}"
-        mkdir -p $build/_deps
-      ''
-      # lodepng needs a custom CMakeLists.txt copied into its source dir by FindOrFetch, so it must
-      # be writable
-      + ''
-        cp -r ${mujoco.pin.lodepng} $build/_deps/lodepng-src
-        chmod -R +w $build/_deps/lodepng-src
-        ln -s ${mujoco.pin.eigen3} $build/_deps/eigen-src
-        ln -s ${mujoco.pin.abseil-cpp} $build/_deps/abseil-cpp-src
-      ''
-    );
+  pythonImportsCheck = [ "mujoco" ];
 
   meta = {
     description = "Python bindings for MuJoCo: a general purpose physics simulator";
-    inherit (mujoco.meta) homepage changelog license;
-    maintainers = with lib.maintainers; [
-      GaetanLepage
-      tmplt
-    ];
+    inherit (mujoco-core.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
   };
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfec24871f43..3759730ddcb2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11457,7 +11457,9 @@ self: super: with self; {
 
   mtcnn = callPackage ../development/python-modules/mtcnn { };
 
-  mujoco = callPackage ../development/python-modules/mujoco { inherit (pkgs) mujoco; };
+  mujoco = callPackage ../development/python-modules/mujoco { };
+
+  mujoco-core = callPackage ../development/python-modules/mujoco-core { inherit (pkgs) mujoco; };
 
   mujoco-mjx = callPackage ../development/python-modules/mujoco-mjx { mujoco-main = pkgs.mujoco; };
 

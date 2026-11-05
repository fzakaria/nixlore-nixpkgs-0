From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ouster-sdk: Init at 1.0.1
Date: Thu, 05 Nov 2026 08:40:14 +0000
Message-ID: <583516.patch.fcd8330536c3@nixpkgs.nixlore.dev>
In-Reply-To: <583516@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516/commits/fcd8330536c38bfff1999b1fbb3ff3e93e23298c
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Include the public perception stub on Unix and fix OpenGL discovery
  and repeated Shared/Static imports for installed CMake consumers.
- Check installed static/shared visualization consumers and component
  lookup in both orders.
- Use build-platform flatc and run CTests only when the builder can
  execute target binaries.
- Use Boost 1.92 for libtins on Darwin to include the ICL/libc++ 22 fix.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ou/ouster-sdk/cmake-fixes.patch  |  27 +++++
 pkgs/by-name/ou/ouster-sdk/package.nix        | 111 ++++++++++++++++++
 .../by-name/ou/ouster-sdk/test/CMakeLists.txt |  13 ++
 pkgs/by-name/ou/ouster-sdk/test/main.cpp      |   2 +
 4 files changed, 153 insertions(+)
 create mode 100644 pkgs/by-name/ou/ouster-sdk/cmake-fixes.patch
 create mode 100644 pkgs/by-name/ou/ouster-sdk/package.nix
 create mode 100644 pkgs/by-name/ou/ouster-sdk/test/CMakeLists.txt
 create mode 100644 pkgs/by-name/ou/ouster-sdk/test/main.cpp

diff --git a/pkgs/by-name/ou/ouster-sdk/cmake-fixes.patch b/pkgs/by-name/ou/ouster-sdk/cmake-fixes.patch
new file mode 100644
index 000000000000..e494dce7dab1
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-sdk/cmake-fixes.patch
@@ -0,0 +1,27 @@
+Include the public perception stub in shared builds on Unix too.
+Keep repeated Shared and Static component discovery idempotent.
+Discover the OpenGL target exported by the static visualizer library.
+
+--- a/ouster_library/CMakeLists.txt
++++ b/ouster_library/CMakeLists.txt
+@@ -170,3 +170,3 @@
+     )
+-  elseif(TARGET ouster_perception AND WIN32)
++  elseif(TARGET ouster_perception)
+     # Stub build (no ouster_perception_private): absorb ouster_perception and
+@@ -299,3 +299,3 @@
+   install(TARGETS shared_library
+-        EXPORT ouster-sdk-targets
++
+         LIBRARY DESTINATION lib
+--- a/cmake/OusterSDKConfig.cmake.in
++++ b/cmake/OusterSDKConfig.cmake.in
+@@ -57,2 +57,3 @@
+   find_package(PNG REQUIRED)
++      find_dependency(OpenGL)
+   # Transitive deps for ouster_mapping and thirdparty targets (e.g. zpng).
+@@ -72,3 +73,3 @@
+
+-if(OUSTER_SDK_COMPONENT_SHARED)
++if(OUSTER_SDK_COMPONENT_SHARED AND NOT TARGET OusterSDK::shared_library)
+   SET(OUSTER_SKIP_FIND_PACKAGE_STANDARD TRUE)
diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
new file mode 100644
index 000000000000..cad03abdcacb
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-sdk/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ceres-solver,
+  curl,
+  eigen,
+  flatbuffers,
+  glfw,
+  libGL,
+  libpcap,
+  libpng,
+  libtins,
+  boost192,
+  libzip,
+  openssl,
+  onetbb,
+  zlib,
+  zstd,
+  gtest,
+  runCommandCC,
+  nix-update-script,
+}:
+
+let
+  # FIXME: Drop when default Boost has the ICL/libc++ 22 fix (1.92+).
+  # https://github.com/boostorg/icl/pull/54
+  libtinsForOuster = libtins.override (
+    lib.optionalAttrs stdenv.hostPlatform.isDarwin { boost = boost192; }
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "ouster-sdk";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ouster-lidar";
+    repo = "ouster-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tiytOySeS/uOzGPyFK6UjnOq5XaXWy5LK3wuEsZ/WN8=";
+  };
+
+  strictDeps = true;
+
+  patches = [ ./cmake-fixes.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  # The installed CMake configuration discovers these dependencies for consumers.
+  propagatedBuildInputs = [
+    ceres-solver
+    curl
+    eigen
+    flatbuffers
+    glfw
+    libGL
+    libpcap
+    libpng
+    libtinsForOuster
+    libzip
+    openssl
+    onetbb
+    zlib
+    zstd
+  ];
+  checkInputs = [ gtest ];
+
+  cmakeFlags = [
+    # Ceres 2.2 requires C++17.
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+    (lib.cmakeFeature "FLATBUFFERS_FLATC_EXECUTABLE" (lib.getExe buildPackages.flatbuffers))
+    (lib.cmakeBool "BUILD_SHARED_LIBRARY" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru = {
+    tests.consumer =
+      runCommandCC "ouster-sdk-consumer"
+        {
+          nativeBuildInputs = [ cmake ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          for components in 'Static;Shared;Shared' 'Shared;Static;Static'; do
+            cmake -S ${./test} -B build --fresh \
+              -DSDK_VERSION=${finalAttrs.version} -DCOMPONENTS="$components"
+            cmake --build build
+            ${lib.optionalString finalAttrs.doCheck "ctest --test-dir build --output-on-failure"}
+          done
+          touch "$out"
+        '';
+    updateScript = nix-update-script { attrPath = "ouster-sdk"; };
+  };
+
+  meta = {
+    description = "C++ SDK for Ouster lidar sensors";
+    homepage = "https://github.com/ouster-lidar/ouster-sdk";
+    changelog = "https://github.com/ouster-lidar/ouster-sdk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kylemanna ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ou/ouster-sdk/test/CMakeLists.txt b/pkgs/by-name/ou/ouster-sdk/test/CMakeLists.txt
new file mode 100644
index 000000000000..b75cd976a2c3
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-sdk/test/CMakeLists.txt
@@ -0,0 +1,13 @@
+cmake_minimum_required(VERSION 3.16)
+project(consumer LANGUAGES CXX)
+enable_testing()
+foreach(component IN LISTS COMPONENTS)
+  find_package(OusterSDK ${SDK_VERSION} EXACT CONFIG REQUIRED COMPONENTS ${component})
+endforeach()
+foreach(library ouster_viz shared_library)
+  add_executable(test_${library} main.cpp)
+  target_link_libraries(test_${library} PRIVATE OusterSDK::${library})
+  add_test(NAME ${library} COMMAND test_${library})
+endforeach()
+# Link core explicitly, as in upstream's visualization examples.
+target_link_libraries(test_ouster_viz PRIVATE OusterSDK::ouster_core)
diff --git a/pkgs/by-name/ou/ouster-sdk/test/main.cpp b/pkgs/by-name/ou/ouster-sdk/test/main.cpp
new file mode 100644
index 000000000000..4d00d966d99c
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-sdk/test/main.cpp
@@ -0,0 +1,2 @@
+#include <ouster/viz/point_viz.h>
+int main() { ouster::sdk::viz::Image image; }

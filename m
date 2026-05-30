From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vectorsimilarity: init at 8.6.0-unstable-2026-05-04
Date: Sat, 30 May 2026 19:16:44 +0000
Message-ID: <526088.patch.baca75a77c97@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088/commits/baca75a77c970d2ca3b890afa76548aa47ea0c32
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 .../ve/vectorsimilarity/external-libs.patch   | 42 ++++++++++++++++
 .../by-name/ve/vectorsimilarity/install.patch | 15 ++++++
 pkgs/by-name/ve/vectorsimilarity/package.nix  | 50 +++++++++++++++++++
 .../vectorsimilarity/svs-find-package.patch   | 18 +++++++
 4 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/ve/vectorsimilarity/external-libs.patch
 create mode 100644 pkgs/by-name/ve/vectorsimilarity/install.patch
 create mode 100644 pkgs/by-name/ve/vectorsimilarity/package.nix
 create mode 100644 pkgs/by-name/ve/vectorsimilarity/svs-find-package.patch

diff --git a/pkgs/by-name/ve/vectorsimilarity/external-libs.patch b/pkgs/by-name/ve/vectorsimilarity/external-libs.patch
new file mode 100644
index 000000000000..09ac9a09a4ba
--- /dev/null
+++ b/pkgs/by-name/ve/vectorsimilarity/external-libs.patch
@@ -0,0 +1,42 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3661cf7a..67fe6dc8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -62,22 +62,13 @@ if(VECSIM_BUILD_TESTS)
+ 	set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_LINKER_FLAGS} ${LLVM_LD_FLAGS}")
+ 	set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_LINKER_FLAGS} ${LLVM_LD_FLAGS}")
+ 
+-	FetchContent_Declare(
+-		googletest
+-		URL https://github.com/google/googletest/archive/refs/tags/v1.16.0.zip
+-	)
+-
+ 	# For Windows: Prevent overriding the parent project's compiler/linker settings
+ 	set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
+-	FetchContent_MakeAvailable(googletest)
++  find_package(GTest REQUIRED)
+ 
+ 	option(BENCHMARK_ENABLE_GTEST_TESTS "" OFF)
+ 	option(BENCHMARK_ENABLE_TESTING "" OFF)
+-	FetchContent_Declare(
+-		google_benchmark
+-		URL https://github.com/google/benchmark/archive/refs/tags/v1.8.0.zip
+-	)
+-	FetchContent_MakeAvailable(google_benchmark)
++  find_package(benchmark REQUIRED)
+ 
+ 	add_subdirectory(tests/unit unit_tests)
+ 	add_subdirectory(tests/module module_tests)
+diff --git a/cmake/cpu_features.cmake b/cmake/cpu_features.cmake
+index 07f09776..06d20142 100644
+--- a/cmake/cpu_features.cmake
++++ b/cmake/cpu_features.cmake
+@@ -3,7 +3,6 @@ option(BUILD_TESTING "" OFF)
+ option(CMAKE_POSITION_INDEPENDENT_CODE "" ON)
+ FetchContent_Declare(
+ 	cpu_features
+-	GIT_REPOSITORY  https://github.com/google/cpu_features.git
+-	GIT_TAG         v0.10.1
++  URL @cpu_features_src@
+ )
+ FetchContent_MakeAvailable(cpu_features)
diff --git a/pkgs/by-name/ve/vectorsimilarity/install.patch b/pkgs/by-name/ve/vectorsimilarity/install.patch
new file mode 100644
index 000000000000..ae67d17c6284
--- /dev/null
+++ b/pkgs/by-name/ve/vectorsimilarity/install.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3661cf7a..9695c765 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -90,8 +90,8 @@ endif()
+ add_subdirectory(src/VecSim)
+ 
+ # Needed for build as ExternalProject (like RediSearch does)
+-install(TARGETS VectorSimilarity DESTINATION ${CMAKE_INSTALL_PREFIX})
+-install(TARGETS VectorSimilaritySpaces DESTINATION ${CMAKE_INSTALL_PREFIX})
++install(TARGETS VectorSimilarity LIBRARY DESTINATION ${CMAKE_INSTALL_PREFIX}/lib)
++install(DIRECTORY src/VecSim DESTINATION ${CMAKE_INSTALL_PREFIX}/include FILES_MATCHING PATTERN "*.h")
+ 
+ # Print compiler flags (similar to RediSearch)
+ get_directory_property(COMPILE_DEFS COMPILE_DEFINITIONS)
diff --git a/pkgs/by-name/ve/vectorsimilarity/package.nix b/pkgs/by-name/ve/vectorsimilarity/package.nix
new file mode 100644
index 000000000000..13aeb4c0c2bb
--- /dev/null
+++ b/pkgs/by-name/ve/vectorsimilarity/package.nix
@@ -0,0 +1,50 @@
+{
+  cmake,
+  cpu_features,
+  fetchFromGitHub,
+  lib,
+  replaceVars,
+  scalablevectorsearch,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vectorsimilarity";
+  version = "8.6.0-unstable-2026-05-04";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "RedisAI";
+    repo = "VectorSimilarity";
+    rev = "8c5791f3977701e178c64193ef865b9ca513decf";
+    hash = "sha256-y+dDWy4x5nuwRt5x6fq9mKeVoP2sXzM8tiH+d6BMHp0=";
+  };
+
+  patches = [
+    ./install.patch
+    ./svs-find-package.patch
+    (replaceVars ./external-libs.patch {
+      cpu_features_src = cpu_features.src;
+    })
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "VECSIM_BUILD_TESTS" false)
+    (lib.cmakeFeature "VECSIM_LIBTYPE" "SHARED")
+    (lib.cmakeBool "SVS_SHARED_LIB" false)
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ scalablevectorsearch ];
+
+  meta = {
+    description = "Redis vector similarity search library";
+    homepage = "https://github.com/RedisAI/VectorSimilarity";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.all;
+    teams = [ lib.teams.redis ];
+  };
+})
diff --git a/pkgs/by-name/ve/vectorsimilarity/svs-find-package.patch b/pkgs/by-name/ve/vectorsimilarity/svs-find-package.patch
new file mode 100644
index 000000000000..2e2dde7b3779
--- /dev/null
+++ b/pkgs/by-name/ve/vectorsimilarity/svs-find-package.patch
@@ -0,0 +1,18 @@
+--- a/cmake/svs.cmake
++++ b/cmake/svs.cmake
+@@ -104,14 +104,7 @@
+         set(SVS_LVQ_HEADER "svs/extensions/vamana/lvq.h")
+         set(SVS_LEANVEC_HEADER "svs/extensions/vamana/leanvec.h")
+     else()
+-        # This file is included from both CMakeLists.txt and python_bindings/CMakeLists.txt
+-        # Set `root` relative to this file, regardless of where it is included from.
+-        get_filename_component(root ${CMAKE_CURRENT_LIST_DIR}/.. ABSOLUTE)
+-        set(SVS_EXPERIMENTAL_CHECK_BOUNDS OFF CACHE BOOL "Disable SVS bounds checking" FORCE)
+-        add_subdirectory(
+-            ${root}/deps/ScalableVectorSearch
+-            deps/ScalableVectorSearch
+-        )
++        find_package(svs REQUIRED)
+         set(SVS_LVQ_HEADER "svs/quantization/lvq/impl/lvq_impl.h")
+         set(SVS_LEANVEC_HEADER "svs/leanvec/impl/leanvec_impl.h")
+     endif()

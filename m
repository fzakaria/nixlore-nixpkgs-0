From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/61] rocmPackages_10.rocprofiler-sdk: init at 10.1
Date: Tue, 27 Oct 2026 04:26:25 +0000
Message-ID: <579524.patch.50b18a10b34b@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/50b18a10b34be750e9fe862245c68df416691a3f
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocprofiler-sdk copy from the previous commit to
ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocprofiler-sdk: drop patches upstreamed in
therock-10.1":

ROCm 10.1 merged the whole nixpkgs patch stack, so remove it:
- 86ee7b2e / 36d9d33d / 94a4595a fetchpatches (system-libraries build,
  fmt memory header, amd_comgr linkage): present upstream.
- 0001 (rename-consumer-test) and 0008 (stop-setting-warning-flags):
  only touched test CMakeLists; tests are off by default.
- 0002 (missing STL headers), 0003 (amd-comgr dep), 0004 (find_package
  GLOBAL scoping): upstream.
- 0005/0006/0007 (system elfio/otf2/json): the ROCPROFILER_BUILD_ELFIO/
  OTF2/JSON options and their system-dependency branches are upstream
  (PR #2319 / #1243).
- 0010 (fmt 12.2 format.h): upstream.

The -DROCPROFILER_BUILD_{ELFIO,OTF2,JSON}=false cmakeFlags still drive
those now-upstream options to use the system elfio/otf2/nlohmann_json.
rocprofiler-sdk-tool now find_package(rocprof-trace-decoder REQUIRED)s
at configure time, so add it as a build input.

Revised during the split review:

Drop the 0009 glog guard, the glog input and ROCPROFILER_BUILD_GLOG: the
10.1 SDK logs through Abseil (rocm-systems d80117889b3f is in
therock-10.1), and the guard's glog symbol only resolved through
rocprofiler-register.

Add ompt-explicit-tool.patch: ompt_start_tool now declines unless a tool
was requested through ROCP_TOOL_LIBRARIES (as rocprofv3 does) or
rocprofiler_force_configure. Registering clients from libomp's
initialisation dlopens every library defining rocprofiler_configure;
with torch, libtorch_cpu (Kineto) is still loading, glibc reruns its
pending constructors, and OpenBLAS reenters OpenMP initialisation,
livelocking import. Clients found by symbol still register when the HIP
runtime starts and only miss OMPT callbacks. This replaces the OMP_TOOL
edit torch carried in PR 573885.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |   1 +
 ...missing-CPackComponent-cmake-include.patch |  25 --
 ...2-allow-using-system-yaml-dependency.patch |  68 -----
 ...-allow-using-system-elfio-dependency.patch |  70 -----
 ...4-allow-using-system-otf2-dependency.patch |  54 ----
 ...5-allow-using-system-json-dependency.patch |  54 ----
 .../0006-fix-amd-comgr-resolution.patch       | 154 -----------
 ...udes-and-api-changes-with-fmt-v12.2..patch | 260 ------------------
 ...ilation-errors-from-missing-includes.patch |  93 -------
 ...ocprofiler-sdk-guard-ompt-auto-start.patch |  50 ----
 .../10/rocprofiler-sdk/default.nix            |  97 +++----
 .../rocprofiler-sdk/ompt-explicit-tool.patch  |  76 +++++
 12 files changed, 109 insertions(+), 893 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-sdk/ompt-explicit-tool.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index c129e332e4ee..fc166698fcda 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -89,6 +89,7 @@ let
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
       };
+      rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
 
       rocprof-compute-viewer = self.callPackage ../rocprof-compute-viewer { };
 
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
deleted file mode 100644
index 1e65ac7a76ee..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 5ae420cc204d0afb1ad388ddbceec237a4164569 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:28:05 +1100
-Subject: [PATCH 1/8] fix missing CPackComponent cmake include
-
----
- cmake/rocprofiler_config_packaging.cmake | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/cmake/rocprofiler_config_packaging.cmake b/cmake/rocprofiler_config_packaging.cmake
-index 84c2ecf230..55d9f58f38 100644
---- a/cmake/rocprofiler_config_packaging.cmake
-+++ b/cmake/rocprofiler_config_packaging.cmake
-@@ -126,6 +126,8 @@ endif()
- list(APPEND _DEB_PACKAGE_DEPENDS ${ROCPROFILER_CPACK_DEBIAN_PACKAGE_DEPENDS})
- list(APPEND _RPM_PACKAGE_REQUIRES ${ROCPROFILER_CPACK_RPM_PACKAGE_REQUIRES})
- 
-+include(CPackComponent)
-+
- foreach(COMPONENT_GROUP ${ROCPROFILER_COMPONENT_GROUPS})
-     set(_DEP "${COMPONENT_DEP_${COMPONENT_GROUP}}")
-     set(_NAME "${COMPONENT_NAME_${COMPONENT_GROUP}}")
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
deleted file mode 100644
index 3fa335a25eb9..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-From 0477671140ffc3d1b50e1cca69f107b51112faa8 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:29:27 +1100
-Subject: [PATCH 2/8] allow using system yaml dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 29 +++++++++++++++++------------
- 2 files changed, 19 insertions(+), 12 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index 08d1032635..faee11049f 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -65,6 +65,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_PYBIND11
-                        "Enable building pybind11 library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
-                        "Enable building gotcha library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-+                       "Enable building yaml-cpp library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index 5bee3dc032..cab59c07bd 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -131,20 +131,25 @@ if(NOT TARGET PTL::ptl-static)
-     add_subdirectory(ptl EXCLUDE_FROM_ALL)
- endif()
- 
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/yaml-cpp
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/jbeder/yaml-cpp.git
--    REPO_BRANCH "master")
-+if(ROCPROFILER_BUILD_YAML_CPP)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/yaml-cpp
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/jbeder/yaml-cpp.git
-+        REPO_BRANCH "master")
- 
--add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
-+    add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
- 
--target_link_libraries(rocprofiler-sdk-yaml-cpp
--                      INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
--target_include_directories(
--    rocprofiler-sdk-yaml-cpp
--    INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
-+    target_link_libraries(rocprofiler-sdk-yaml-cpp
-+                          INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
-+    target_include_directories(
-+        rocprofiler-sdk-yaml-cpp
-+        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
-+else()
-+    find_package(yaml-cpp 0.8.0 REQUIRED)
-+    target_link_libraries(rocprofiler-sdk-yaml-cpp INTERFACE yaml-cpp::yaml-cpp)
-+endif()
- 
- # checkout submodule if not already checked out or clone repo if no .gitmodules file
- rocprofiler_checkout_git_submodule(
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
deleted file mode 100644
index 702f380edb42..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From 27cec58fefe73c26ccca212ebbc002a0b9c1bfa5 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:29:50 +1100
-Subject: [PATCH 3/8] allow using system elfio dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 33 +++++++++++++++++++--------------
- 2 files changed, 21 insertions(+), 14 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index faee11049f..a09af6c2c9 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -67,6 +67,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
-                        "Enable building gotcha library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-+                       "Enable building ELFIO library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index cab59c07bd..a75229edf3 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -201,20 +201,25 @@ target_link_libraries(
-     INTERFACE $<BUILD_INTERFACE:rocprofiler-sdk-perfetto-static-library>)
- 
- # ELFIO
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/elfio
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/serge1/ELFIO.git
--    REPO_BRANCH "Release_3.12")
--
--set(ELFIO_BUILD_EXAMPLES OFF)
--set(ELFIO_BUILD_TESTS OFF)
--add_subdirectory(elfio EXCLUDE_FROM_ALL)
--if(TARGET rocprofiler-sdk-elfio)
--    get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
--    target_include_directories(rocprofiler-sdk-elfio SYSTEM
--                               INTERFACE ${ELFIO_INCLUDE_DIR})
-+if(ROCPROFILER_BUILD_ELFIO)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/elfio
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/serge1/ELFIO.git
-+        REPO_BRANCH "Release_3.12")
-+
-+    set(ELFIO_BUILD_EXAMPLES OFF)
-+    set(ELFIO_BUILD_TESTS OFF)
-+    add_subdirectory(elfio EXCLUDE_FROM_ALL)
-+    if(TARGET rocprofiler-sdk-elfio)
-+        get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
-+        target_include_directories(rocprofiler-sdk-elfio SYSTEM
-+                                   INTERFACE ${ELFIO_INCLUDE_DIR})
-+    endif()
-+else()
-+    find_package(elfio REQUIRED GLOBAL)
-+    target_link_libraries(rocprofiler-sdk-elfio INTERFACE elfio::elfio)
- endif()
- 
- #
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
deleted file mode 100644
index 61a2888f79f8..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From d2c8a5872c8d2af1bc8c203ad75f7c1c83cfb919 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:30:13 +1100
-Subject: [PATCH 4/8] allow using system otf2 dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 17 +++++++++--------
- 2 files changed, 11 insertions(+), 8 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index a09af6c2c9..19e092df06 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -69,6 +69,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-                        "Enable building ELFIO library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
-+                       "Enable building OTF2 library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index a75229edf3..e1be3df85e 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -225,14 +225,15 @@ endif()
- #
- # OTF2
- #
--add_subdirectory(otf2)
--
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/json
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/nlohmann/json.git
--    REPO_BRANCH "develop")
-+if(ROCPROFILER_BUILD_OTF2)
-+    add_subdirectory(otf2)
-+else()
-+    find_package(PkgConfig REQUIRED)
-+    pkg_check_modules(OTF2 REQUIRED IMPORTED_TARGET otf2)
-+    add_library(otf2 INTERFACE)
-+    add_library(otf2::otf2 ALIAS otf2)
-+    target_link_libraries(otf2 INTERFACE PkgConfig::OTF2)
-+endif()
- 
- #
- # JSON
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
deleted file mode 100644
index b6cb539682c4..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 3c42b2a8491b44fa58940fcd44b45c64f1b43cf1 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:30:36 +1100
-Subject: [PATCH 5/8] allow using system json dependency
-
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 17 +++++++++++++++++
- 2 files changed, 19 insertions(+)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index 19e092df06..b7a7a6cbdd 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -71,6 +71,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
-                        "Enable building ELFIO library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
-                        "Enable building OTF2 library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_JSON
-+                       "Enable building JSON library internally" ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index e1be3df85e..a282232f22 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -243,6 +243,23 @@ target_include_directories(
-     rocprofiler-sdk-json SYSTEM
-     INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
- 
-+if(ROCPROFILER_BUILD_JSON)
-+    rocprofiler_checkout_git_submodule(
-+        RECURSIVE
-+        RELATIVE_PATH external/json
-+        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
-+        REPO_URL https://github.com/nlohmann/json.git
-+        REPO_BRANCH "develop")
-+
-+    add_subdirectory(json)
-+    target_include_directories(
-+        rocprofiler-sdk-json SYSTEM
-+        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
-+else()
-+    find_package(nlohmann_json REQUIRED GLOBAL)
-+    target_link_libraries(rocprofiler-sdk-json INTERFACE nlohmann_json::nlohmann_json)
-+endif()
-+
- #
- # SQLite3
- #
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
deleted file mode 100644
index 03103ec73461..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
+++ /dev/null
@@ -1,154 +0,0 @@
-From 9977c287e106d9c494546212a3544e238363e219 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 16:52:24 +1100
-Subject: [PATCH 6/8] fix amd-comgr resolution
-
----
- .../lib/att-tool/waitcnt/tests/CMakeLists.txt |  1 +
- source/lib/python/utilities.cmake             |  3 ++-
- .../counters/tests/CMakeLists.txt             |  2 ++
- .../pc_sampling/parser/tests/CMakeLists.txt   | 20 ++++++++++++++-----
- .../lib/rocprofiler-sdk/tests/CMakeLists.txt  |  2 ++
- .../thread_trace/tests/CMakeLists.txt         |  1 +
- 6 files changed, 23 insertions(+), 6 deletions(-)
-
-diff --git a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-index 8a13e80cbe..48b3debc93 100644
---- a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-+++ b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-@@ -10,6 +10,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::rocprofiler-sdk-glog
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             GTest::gtest
-             GTest::gtest_main)
- target_sources(att-decoder-waitcnt-test PRIVATE att_decoder_waitcnt_test.cpp)
-diff --git a/source/lib/python/utilities.cmake b/source/lib/python/utilities.cmake
-index 1bc9171a3e..21bc9cfb3d 100644
---- a/source/lib/python/utilities.cmake
-+++ b/source/lib/python/utilities.cmake
-@@ -209,7 +209,8 @@ function(rocprofiler_rocpd_python_bindings _VERSION)
-                 rocprofiler-sdk::rocprofiler-sdk-gotcha
-                 rocprofiler-sdk::rocprofiler-sdk-dw
-                 rocprofiler-sdk::rocprofiler-sdk-static-library
--                rocprofiler-sdk::rocprofiler-sdk-rocpd-library)
-+                rocprofiler-sdk::rocprofiler-sdk-rocpd-library
-+                rocprofiler-sdk::rocprofiler-sdk-amd-comgr)
- 
-     # if "Development" is specified instead of "Development.Module", we need to link to
-     # python libraries
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-index 5e0d73e0f0..38251a7acc 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-@@ -51,6 +51,7 @@ target_sources(
- target_link_libraries(
-     counter_test_constants
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime)
-@@ -73,6 +74,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             GTest::gtest
-             GTest::gtest_main)
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-index 1c512054d6..3bb64572e1 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-@@ -30,7 +30,9 @@ target_include_directories(pcs_gfx9_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_gfx9_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -52,7 +54,9 @@ target_include_directories(pcs_id_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_id_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -75,7 +79,9 @@ target_include_directories(pcs_bench_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_bench_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- add_executable(pcs_thread_test)
-@@ -88,7 +94,9 @@ target_include_directories(pcs_thread_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_thread_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-@@ -111,7 +119,9 @@ target_include_directories(pcs_gfx12_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_gfx12_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- gtest_add_tests(
-diff --git a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-index d71aa7c297..70dfe3376d 100644
---- a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-@@ -28,6 +28,7 @@ target_sources(rocprofiler-sdk-lib-tests PRIVATE ${rocprofiler_lib_sources}
- target_link_libraries(
-     rocprofiler-sdk-lib-tests
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-static-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::counter-test-constants
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-@@ -59,6 +60,7 @@ target_sources(rocprofiler-sdk-lib-tests-shared PRIVATE ${rocprofiler_shared_lib
- target_link_libraries(
-     rocprofiler-sdk-lib-tests-shared
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-shared-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-drm
-diff --git a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-index 62acae39fb..7e867ba0a7 100644
---- a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-@@ -14,6 +14,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-glog
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             GTest::gtest
-             GTest::gtest_main
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
deleted file mode 100644
index 970e2a89b67d..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
+++ /dev/null
@@ -1,260 +0,0 @@
-From eb68d5d6dcdb085dc3d8d18576fee7cf998f6512 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 16:59:59 +1100
-Subject: [PATCH 7/8] fix missing includes and api changes with fmt v12.2.0
-
----
- source/lib/common/logging.cpp                                 | 1 +
- source/lib/output/generateRocpd.cpp                           | 1 +
- source/lib/output/generateStats.cpp                           | 1 +
- source/lib/output/metadata.cpp                                | 1 -
- source/lib/output/metadata.hpp                                | 2 +-
- source/lib/output/sql/common.hpp                              | 1 +
- source/lib/python/rocpd/libpyrocpd.cpp                        | 1 +
- source/lib/python/rocpd/source/serialization/sql.cpp          | 3 +++
- source/lib/python/rocpd/source/sql_generator.hpp              | 3 +++
- source/lib/rocprofiler-sdk-tool/tool.cpp                      | 3 ++-
- source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp | 1 +
- source/lib/rocprofiler-sdk/counters/tests/dimension.cpp       | 1 +
- source/lib/rocprofiler-sdk/hip/details/format.hpp             | 4 ++--
- source/lib/rocprofiler-sdk/hsa/aql_packet.cpp                 | 2 +-
- source/lib/rocprofiler-sdk/hsa/details/fmt.hpp                | 3 +++
- source/lib/rocprofiler-sdk/ompt.cpp                           | 2 +-
- .../pc_sampling/parser/pc_record_interface.cpp                | 2 ++
- source/lib/tests/common/parse.cpp                             | 1 +
- 18 files changed, 26 insertions(+), 7 deletions(-)
-
-diff --git a/source/lib/common/logging.cpp b/source/lib/common/logging.cpp
-index 6c07322b06..24aecbc23d 100644
---- a/source/lib/common/logging.cpp
-+++ b/source/lib/common/logging.cpp
-@@ -25,6 +25,7 @@
- #include "lib/common/filesystem.hpp"
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <glog/logging.h>
- #include <glog/vlog_is_on.h>
- 
-diff --git a/source/lib/output/generateRocpd.cpp b/source/lib/output/generateRocpd.cpp
-index 564a9bd45f..65d9a5d7cf 100644
---- a/source/lib/output/generateRocpd.cpp
-+++ b/source/lib/output/generateRocpd.cpp
-@@ -56,6 +56,7 @@
- #include <rocprofiler-sdk-rocpd/types.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <sqlite3.h>
- #include <unistd.h>
- 
-diff --git a/source/lib/output/generateStats.cpp b/source/lib/output/generateStats.cpp
-index 22c1a7f425..3860be129b 100644
---- a/source/lib/output/generateStats.cpp
-+++ b/source/lib/output/generateStats.cpp
-@@ -33,6 +33,7 @@
- #include <rocprofiler-sdk/marker/api_id.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- 
- #include <unistd.h>
- #include <cstdint>
-diff --git a/source/lib/output/metadata.cpp b/source/lib/output/metadata.cpp
-index abe9e00b50..f68d46de5b 100644
---- a/source/lib/output/metadata.cpp
-+++ b/source/lib/output/metadata.cpp
-@@ -41,7 +41,6 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
- #include <fmt/format.h>
- 
- #include <dlfcn.h>
-diff --git a/source/lib/output/metadata.hpp b/source/lib/output/metadata.hpp
-index 069401f962..a283896f29 100644
---- a/source/lib/output/metadata.hpp
-+++ b/source/lib/output/metadata.hpp
-@@ -45,7 +45,7 @@
- #include <rocprofiler-sdk/cxx/name_info.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <cstdint>
- #include <map>
-diff --git a/source/lib/output/sql/common.hpp b/source/lib/output/sql/common.hpp
-index 40fb8df9a8..97f96e06c4 100644
---- a/source/lib/output/sql/common.hpp
-+++ b/source/lib/output/sql/common.hpp
-@@ -29,6 +29,7 @@
- #include "lib/common/units.hpp"
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <sqlite3.h>
- 
- #include <chrono>
-diff --git a/source/lib/python/rocpd/libpyrocpd.cpp b/source/lib/python/rocpd/libpyrocpd.cpp
-index 009afd694b..8ad4eb3458 100644
---- a/source/lib/python/rocpd/libpyrocpd.cpp
-+++ b/source/lib/python/rocpd/libpyrocpd.cpp
-@@ -55,6 +55,7 @@
- #include <rocprofiler-sdk-rocpd/sql.h>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <gotcha/gotcha.h>
- #include <pybind11/detail/common.h>
- #include <pybind11/pybind11.h>
-diff --git a/source/lib/python/rocpd/source/serialization/sql.cpp b/source/lib/python/rocpd/source/serialization/sql.cpp
-index d10e878be5..9192abc45b 100644
---- a/source/lib/python/rocpd/source/serialization/sql.cpp
-+++ b/source/lib/python/rocpd/source/serialization/sql.cpp
-@@ -23,6 +23,9 @@
- #include "lib/python/rocpd/source/serialization/sql.hpp"
- #include "lib/output/sql/common.hpp"
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace cereal
- {
- SQLite3InputArchive::SQLite3InputArchive(sqlite3*         conn,
-diff --git a/source/lib/python/rocpd/source/sql_generator.hpp b/source/lib/python/rocpd/source/sql_generator.hpp
-index 6284857afb..881ad23a72 100644
---- a/source/lib/python/rocpd/source/sql_generator.hpp
-+++ b/source/lib/python/rocpd/source/sql_generator.hpp
-@@ -38,6 +38,9 @@
- #include <string_view>
- #include <type_traits>
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace rocpd
- {
- namespace tool = ::rocprofiler::tool;
-diff --git a/source/lib/rocprofiler-sdk-tool/tool.cpp b/source/lib/rocprofiler-sdk-tool/tool.cpp
-index 7b03fa3eb8..6ddb2274e5 100644
---- a/source/lib/rocprofiler-sdk-tool/tool.cpp
-+++ b/source/lib/rocprofiler-sdk-tool/tool.cpp
-@@ -78,7 +78,8 @@
- #include <rocprofiler-sdk/cxx/hash.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
- 
- #include <time.h>
- #include <unistd.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-index 9587b219f3..d82a6ec40b 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-@@ -39,6 +39,7 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- 
- #include <fmt/core.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-index 387c167bd0..22fcda9bf7 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-@@ -39,6 +39,7 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- 
- #include <fmt/core.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
-diff --git a/source/lib/rocprofiler-sdk/hip/details/format.hpp b/source/lib/rocprofiler-sdk/hip/details/format.hpp
-index f65cf016a6..46f734d65d 100644
---- a/source/lib/rocprofiler-sdk/hip/details/format.hpp
-+++ b/source/lib/rocprofiler-sdk/hip/details/format.hpp
-@@ -31,8 +31,8 @@
- #include <hip/hip_deprecated.h>
- #include <hip/hip_version.h>
- 
--#include "fmt/core.h"
--#include "fmt/ranges.h"
-+#include <fmt/core.h>
-+#include <fmt/ranges.h>
- 
- #define ROCP_SDK_HIP_FORMATTER(TYPE, ...)                                                          \
-     template <>                                                                                    \
-diff --git a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-index f1c0c3a56e..389a182e9d 100644
---- a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-+++ b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
-@@ -21,7 +21,7 @@
- // THE SOFTWARE.
- 
- #include "lib/rocprofiler-sdk/hsa/aql_packet.hpp"
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <cstdlib>
- #include <iostream>
- #include "lib/common/logging.hpp"
-diff --git a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-index c136a2739c..f0d7d9e94f 100644
---- a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-+++ b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
-@@ -22,6 +22,9 @@
- 
- #include "lib/rocprofiler-sdk/hsa/queue.hpp"
- 
-+#include <fmt/format.h>
-+#include <fmt/ranges.h>
-+
- namespace fmt
- {
- template <>
-diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
-index a9ccc571c8..0d7166465a 100644
---- a/source/lib/rocprofiler-sdk/ompt.cpp
-+++ b/source/lib/rocprofiler-sdk/ompt.cpp
-@@ -31,7 +31,7 @@
- #include <rocprofiler-sdk/ompt/api_args.h>
- #include <rocprofiler-sdk/ompt/omp-tools.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <cstdint>
- #include <iostream>
- 
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-index 8d418df50e..a4163529c1 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
-@@ -24,6 +24,8 @@
- 
- #include "lib/common/utility.hpp"
- 
-+#include <fmt/format.h>
-+
- template <>
- uint64_t
- PCSamplingParserContext::alloc<rocprofiler_pc_sampling_record_host_trap_v0_t>(
-diff --git a/source/lib/tests/common/parse.cpp b/source/lib/tests/common/parse.cpp
-index 5e3b63c85f..ccfc0912bc 100644
---- a/source/lib/tests/common/parse.cpp
-+++ b/source/lib/tests/common/parse.cpp
-@@ -23,6 +23,7 @@
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
- #include <fmt/format.h>
-+#include <fmt/ranges.h>
- #include <gtest/gtest.h>
- 
- #include <cstddef>
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
deleted file mode 100644
index ab694273ab2c..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-From 3346d7d75513445c19f04a9e972216522752e469 Mon Sep 17 00:00:00 2001
-From: Anund <anundm@gmail.com>
-Date: Sun, 11 Oct 2026 17:00:20 +1100
-Subject: [PATCH 8/8] fix compilation errors from missing includes
-
----
- source/lib/att-tool/att_lib_wrapper.hpp         | 2 ++
- source/lib/att-tool/wave.hpp                    | 1 +
- source/lib/rocprofiler-sdk-rocpd/sql.cpp        | 1 +
- source/lib/rocprofiler-sdk/counters/metrics.cpp | 1 +
- source/lib/rocprofiler-sdk/counters/metrics.hpp | 1 +
- source/lib/rocprofiler-sdk/tests/status.cpp     | 1 +
- 6 files changed, 7 insertions(+)
-
-diff --git a/source/lib/att-tool/att_lib_wrapper.hpp b/source/lib/att-tool/att_lib_wrapper.hpp
-index e7e58c5991..7dcd000a43 100644
---- a/source/lib/att-tool/att_lib_wrapper.hpp
-+++ b/source/lib/att-tool/att_lib_wrapper.hpp
-@@ -28,9 +28,11 @@
- #include <rocprofiler-sdk/experimental/thread-trace/trace_decoder.h>
- 
- #include <algorithm>
-+#include <array>
- #include <fstream>
- #include <iostream>
- #include <map>
-+#include <memory>
- #include <vector>
- 
- namespace rocprofiler
-diff --git a/source/lib/att-tool/wave.hpp b/source/lib/att-tool/wave.hpp
-index 1a7b1adda6..65686d8ea3 100644
---- a/source/lib/att-tool/wave.hpp
-+++ b/source/lib/att-tool/wave.hpp
-@@ -29,6 +29,7 @@
- #include "waitcnt/analysis.hpp"
- #include "wstates.hpp"
- 
-+#include <array>
- #include <map>
- #include <unordered_map>
- #include <vector>
-diff --git a/source/lib/rocprofiler-sdk-rocpd/sql.cpp b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-index b052ec51c3..7e8742686e 100644
---- a/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-+++ b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-@@ -39,6 +39,7 @@
- #include <fmt/ranges.h>
- 
- #include <dlfcn.h>
-+#include <fstream>
- #include <initializer_list>
- #include <unordered_map>
- 
-diff --git a/source/lib/rocprofiler-sdk/counters/metrics.cpp b/source/lib/rocprofiler-sdk/counters/metrics.cpp
-index 201ae4fd25..4780a0ba31 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.cpp
-@@ -45,6 +45,7 @@
- #include <dlfcn.h>  // for dladdr
- #include <cstdint>
- #include <cstdlib>
-+#include <fstream>
- #include <memory>
- #include <vector>
- 
-diff --git a/source/lib/rocprofiler-sdk/counters/metrics.hpp b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-index 7915bc8805..a893c2c9b3 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.hpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-@@ -35,6 +35,7 @@
- #include <unordered_map>
- #include <unordered_set>
- #include <vector>
-+#include <memory>
- 
- namespace rocprofiler
- {
-diff --git a/source/lib/rocprofiler-sdk/tests/status.cpp b/source/lib/rocprofiler-sdk/tests/status.cpp
-index a5a492101d..b01f511b99 100644
---- a/source/lib/rocprofiler-sdk/tests/status.cpp
-+++ b/source/lib/rocprofiler-sdk/tests/status.cpp
-@@ -25,6 +25,7 @@
- 
- #include <gtest/gtest.h>
- 
-+#include <iomanip>
- #include <string_view>
- 
- TEST(rocprofiler_lib, error_string)
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
deleted file mode 100644
index 147d79483318..000000000000
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/0009-rocprofiler-sdk-guard-ompt-auto-start.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 502d2df0ddd84f0f2fa718b9a02ee0f01f36dac1 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Tue, 2 Jun 2026 01:31:05 -0700
-Subject: [PATCH] [rocprofiler-sdk] don't auto-start OMPT tool before glog is
- initialized
-
-The OpenMP runtime resolves its weak ompt_start_tool to the strong symbol we
-export and calls it during OpenMP init. That can fire from an unrelated
-library's constructor (observed: OpenBLAS calling omp_get_num_places) while
-librocprofiler-sdk is still being dlopen'd. init_logging() then dereferences
-glog's gflags FLAGS_vmodule, whose backing pointer is still null until glog's
-static initializers run, and the process segfaults on `import torch`.
-
-The init order is not reliably fixable from here: a dependency cycle among the
-ROCm libraries makes the loader run our constructors before libglog's, so a
-flag set by our own constructor does not imply glog is ready. Instead gate the
-tool start on glog itself, by testing whether gflags has populated FLAGS_vmodule
-yet; reading the raw pointer is safe even before construction. It is read via an
-asm label because the gflags header only exposes it as a reference, which the
-compiler assumes is never null. Declining (nullptr) when glog is not yet ready
-is a valid OMPT "no tool" response; deliberate profiling (rocprofv3 preloads the
-tool early, before such constructors) is unaffected.
----
- source/lib/rocprofiler-sdk/ompt.cpp | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
-index a9ccc57..3231087 100644
---- a/source/lib/rocprofiler-sdk/ompt.cpp
-+++ b/source/lib/rocprofiler-sdk/ompt.cpp
-@@ -199,6 +199,8 @@ finalize_ompt()
- }  // namespace ompt
- }  // namespace rocprofiler
-
-+extern void* const rocprofiler_glog_vmodule_flag asm("_ZN3fLS13FLAGS_vmoduleB5cxx11E");
-+
- extern "C" {
-
- rocprofiler_status_t
-@@ -245,6 +247,8 @@ ompt_start_tool(unsigned int omp_version, const char* runtime_version) ROCPROFIL
- ompt_start_tool_result_t*
- ompt_start_tool(unsigned int omp_version, const char* runtime_version)
- {
-+    if(rocprofiler_glog_vmodule_flag == nullptr) return nullptr;
-+
-     ::rocprofiler::registration::init_logging();
-     ::rocprofiler::registration::initialize();
-     return rocprofiler_ompt_start_tool(omp_version, runtime_version);
---
-2.54.0
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
index a93c5e93c4e3..6da6fe8b9277 100644
--- a/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/default.nix
@@ -25,9 +25,7 @@
   xz,
   numactl,
   fmt,
-  glog,
   gtest,
-  fetchpatch,
   yaml-cpp,
   elfio,
   nlohmann_json,
@@ -46,7 +44,7 @@
 # rocprofiler-sdk is the home of rocprofv3
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-sdk";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -56,8 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-7XCxu917Mgp3SQAKlTWj3ympgwOYW3aJFcOv/GhPk1c=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-UmYHC+87XIW+Z4WVd7k0MQ9baTvFlq/SgCt9Foy1mPI=";
     fetchSubmodules = true;
     sparseCheckout = [
       "projects/rocprofiler-sdk"
@@ -82,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
     rocm-runtime
     rocprofiler-register
     aqlprofile
+    # rocprofiler-sdk-tool does find_package(rocprof-trace-decoder REQUIRED) at
+    # configure time for the ATT quick-scan feature.
+    rocprof-trace-decoder
     rocm-comgr
     libdrm
     elfutils
@@ -92,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     numactl
     fmt
-    glog
     gtest
     yaml-cpp
     elfio
@@ -102,70 +102,40 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    (fetchpatch {
-      # Fix missing amd_comgr linkage in pc-sampling integration test
-      url = "https://github.com/ROCm/rocm-systems/commit/94a4595a5d02bc066f7a32e1b2134a99a5231213.patch";
-      hash = "sha256-86Fx0bKL0pvXTwVN8QJL+yzCbMYkmMaKzcU4PYcW6ig=";
-      relative = "projects/rocprofiler-sdk";
-    })
-  ]
-  ++ [
-    # Just the missing CPackComponent reference sourced from this commit:
-    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7
-    ./0001-fix-missing-CPackComponent-cmake-include.patch
-  ]
-  ++ [
-    # Can be removed when a release contains the changes found in this pr:
-    # https://github.com/ROCm/rocm-systems/pull/4721
-    ./0002-allow-using-system-yaml-dependency.patch
-    ./0003-allow-using-system-elfio-dependency.patch
-    ./0004-allow-using-system-otf2-dependency.patch
-    ./0005-allow-using-system-json-dependency.patch
-    ./0006-fix-amd-comgr-resolution.patch
-  ]
-  ++ [
-    # Sourced from several commits that address issues with fmt, dropping conflicting changes no longer needed to build
-    # https://github.com/ROCm/rocm-systems/commit/36d9d33d90879bfbd406498011070ebd929a56b1
-    # https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a
-    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7 (just the fmt changes)
-    ./0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
-  ]
-  ++ [
-    # One new import failure added to source commit:
-    # https://github.com/ROCm/rocm-systems/pull/4721/changes/f7f24a54cbe55425fbefc87c7a3d0f4c85224948
-    # which is also part of https://github.com/ROCm/rocm-systems/pull/4721
-    ./0008-fix-compilation-errors-from-missing-includes.patch
-  ]
-  ++ [
-    # Prevent a segfault on `import torch` (and other consumers that link
-    # librocprofiler-sdk for tracing) when OpenMP auto-discovers our
-    # ompt_start_tool before glog is initialized. Upstream incidentally fixes
-    # this by dropping glog in rocm-systems d80117889b3f
-    # "[rocprofiler-sdk] Migrate from glog to Abseil Logging (#4668)", which
-    # is too invasive (40 files + new abseil submodule) to backport.
-    ./0009-rocprofiler-sdk-guard-ompt-auto-start.patch
+    ./ompt-explicit-tool.patch
   ];
 
   postPatch = ''
-    # NixOS' ROCm distribution does not support libomptarget yet
-    substituteInPlace samples/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(openmp_target)' '# add_subdirectory(openmp_target)'
-    substituteInPlace tests/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(openmp-tools)' '# add_subdirectory(openmp-tools)'
-    substituteInPlace tests/bin/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(openmp)' '# add_subdirectory(openmp)'
-
-    # This requires building perfetto's trace-processor-shell via a weird external script
-    substituteInPlace tests/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(pytest-packages)' ""
-
-    patchShebangs source/libexec/rocprofiler-sdk/rocprofiler-sdk-launch-compiler/rocprofiler-sdk-launch-compiler.sh
+        # NixOS' ROCm distribution does not support libomptarget yet
+        substituteInPlace samples/CMakeLists.txt \
+          --replace-fail 'add_subdirectory(openmp_target)' '# add_subdirectory(openmp_target)'
+        substituteInPlace tests/CMakeLists.txt \
+          --replace-fail 'add_subdirectory(openmp-tools)' '# add_subdirectory(openmp-tools)'
+        substituteInPlace tests/bin/CMakeLists.txt \
+          --replace-fail 'add_subdirectory(openmp)' '# add_subdirectory(openmp)'
+
+        # This requires building perfetto's trace-processor-shell via a weird external script
+        substituteInPlace tests/CMakeLists.txt \
+          --replace-fail 'add_subdirectory(pytest-packages)' ""
+
+        # The sources have bare system includes (`<sqlite3.h>` in the output/sql +
+        # python-binding sources, `<libdrm/amdgpu*.h>` in the vendored aqlprofile)
+        # that assume a distro-style /usr/include. nixpkgs keeps those headers in the
+        # packages' dev outputs, and the rocm-toolchain clang used here
+        # (-DCMAKE_CXX_COMPILER=clang++, unwrapped) ignores NIX_CFLAGS_COMPILE, so add
+        # them as a real CMake -isystem at the top of the tree. (A global
+        # -DCMAKE_CXX_FLAGS instead would clobber abseil's C++-standard detection.)
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'add_subdirectory(external)' \
+            'include_directories(SYSTEM ${lib.getDev sqlite}/include ${lib.getDev libdrm}/include)
+    add_subdirectory(external)'
+
+        patchShebangs source/libexec/rocprofiler-sdk/rocprofiler-sdk-launch-compiler/rocprofiler-sdk-launch-compiler.sh
   '';
 
   cmakeFlags = [
     (lib.cmakeBool "ROCPROFILER_BUILD_GHC_FS" false)
     (lib.cmakeBool "ROCPROFILER_BUILD_FMT" false)
-    (lib.cmakeBool "ROCPROFILER_BUILD_GLOG" false)
     (lib.cmakeBool "ROCPROFILER_BUILD_GTEST" false)
     (lib.cmakeBool "ROCPROFILER_BUILD_PYBIND11" false)
     (lib.cmakeBool "ROCPROFILER_BUILD_YAML_CPP" false)
@@ -192,9 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
     # building tests or samples.
     (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
   ];
-  cxxCMakeFlags = [
-    "-Wno-unused-variable"
-  ];
 
   doCheck = false; # Requires GPU
 
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-sdk/ompt-explicit-tool.patch b/pkgs/development/rocm-modules/10/rocprofiler-sdk/ompt-explicit-tool.patch
new file mode 100644
index 000000000000..75f57e30e6e4
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-sdk/ompt-explicit-tool.patch
@@ -0,0 +1,76 @@
+Subject: [PATCH] Avoid unsolicited OMPT initialization
+
+OpenMP calls ompt_start_tool from its own initialization, which can run
+inside a library constructor. Registering clients from there dlopens every
+library that defines rocprofiler_configure; if one of them is still being
+loaded (PyTorch's libtorch_cpu, for Kineto), glibc reruns pending
+constructors and OpenBLAS reenters OpenMP initialization, which livelocks
+on its init lock. Decline the tool unless one was requested through
+ROCP_TOOL_LIBRARIES (as rocprofv3 does) or rocprofiler_force_configure.
+Clients found by symbol still register when the HIP runtime starts; they
+only miss OMPT callbacks.
+
+OpenMP queries ompt_start_tool only once, at startup, so attaching a
+profiler to an already running process cannot enable OMPT tracing; the
+other services are unaffected.
+
+--- a/source/lib/rocprofiler-sdk/ompt.cpp
++++ b/source/lib/rocprofiler-sdk/ompt.cpp
+@@ -265,6 +265,9 @@ ompt_start_tool(unsigned int omp_version, const char* runtime_version) ROCPROFIL
+ ompt_start_tool_result_t*
+ ompt_start_tool(unsigned int omp_version, const char* runtime_version)
+ {
++    // Registering clients during OpenMP startup can reenter it (see above).
++    if(!::rocprofiler::registration::is_tool_requested()) return nullptr;
++
+     ::rocprofiler::registration::init_logging();
+     ::rocprofiler::registration::initialize();
+     return rocprofiler_ompt_start_tool(omp_version, runtime_version);
+--- a/source/lib/rocprofiler-sdk/registration.cpp
++++ b/source/lib/rocprofiler-sdk/registration.cpp
+@@ -86,6 +86,7 @@
+ #include <cctype>
+ #include <cstddef>
+ #include <cstdint>
++#include <cstdlib>
+ #include <fstream>
+ #include <iostream>
+ #include <limits>
+@@ -1039,6 +1040,16 @@ get_client_offset()
+     return _v;
+ }
+ 
++static std::atomic<bool> forced_configure_requested{false};
++
++bool
++is_tool_requested()
++{
++    if(forced_configure_requested.load(std::memory_order_acquire)) return true;
++    const auto* tools = secure_getenv("ROCP_TOOL_LIBRARIES");
++    return tools && *tools;
++}
++
+ int
+ get_init_status()
+ {
+@@ -1235,6 +1246,8 @@ rocprofiler_force_configure(rocprofiler_configure_func_t configure_func)
+ 
+     if(rocprofiler::registration::get_fini_status() != 0) return ROCPROFILER_STATUS_ERROR_FINALIZED;
+ 
++    rocprofiler::registration::forced_configure_requested.store(true, std::memory_order_release);
++
+     ROCP_INFO << "forcing rocprofiler configuration";
+ 
+     auto* forced_configs = rocprofiler::registration::get_forced_configures();
+--- a/source/lib/rocprofiler-sdk/registration.hpp
++++ b/source/lib/rocprofiler-sdk/registration.hpp
+@@ -49,6 +49,9 @@ namespace registration
+ void
+ init_logging();
+ 
++bool
++is_tool_requested();
++
+ // initialize the clients
+ void
+ initialize();

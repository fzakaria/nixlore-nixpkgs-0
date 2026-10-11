From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rocmPackages.rocprofiler-sdk: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 10:34:02 +0000
Message-ID: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
In-Reply-To: <572764@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764/commits/a1f37187acd9de60cd495a738731dadeefdcec43
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...missing-CPackComponent-cmake-include.patch |  25 +
 ...rename-consumer-test-for-dependent-c.patch |  42 --
 ...2-allow-using-system-yaml-dependency.patch |  68 +++
 ...profiler-sdk-add-missing-stl-headers.patch |  69 ---
 ...-allow-using-system-elfio-dependency.patch |  70 +++
 ...add-missing-rocprofiler-sdk-rocprofi.patch | 190 -------
 ...4-allow-using-system-otf2-dependency.patch |  54 ++
 ...fix-find_package-dependency-scoping-.patch |  89 ---
 ...5-allow-using-system-json-dependency.patch |  54 ++
 ...-allow-using-system-elfio-dependency.patch |  76 ---
 .../0006-fix-amd-comgr-resolution.patch       | 154 +++++
 ...k-allow-using-system-otf2-dependency.patch |  53 --
 ...udes-and-api-changes-with-fmt-v12.2..patch | 260 +++++++++
 ...k-Allow-using-system-json-dependency.patch |  73 ---
 ...ilation-errors-from-missing-includes.patch |  93 +++
 ...stop-manually-setting-warning-flags-.patch | 269 ---------
 .../0010-fmt-12.2.0-format.h.patch            | 529 ------------------
 .../rocm-modules/rocprofiler-sdk/default.nix  |  70 +--
 18 files changed, 813 insertions(+), 1425 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0001-rocprofiler-sdk-rename-consumer-test-for-dependent-c.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0002-rocprofiler-sdk-add-missing-stl-headers.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0003-rocprofiler-sdk-add-missing-rocprofiler-sdk-rocprofi.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0004-rocprofiler-sdk-fix-find_package-dependency-scoping-.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0005-rocprofiler-sdk-allow-using-system-elfio-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch
 create mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch
 delete mode 100644 pkgs/development/rocm-modules/rocprofiler-sdk/0010-fmt-12.2.0-format.h.patch

diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
new file mode 100644
index 000000000000..1e65ac7a76ee
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0001-fix-missing-CPackComponent-cmake-include.patch
@@ -0,0 +1,25 @@
+From 5ae420cc204d0afb1ad388ddbceec237a4164569 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:28:05 +1100
+Subject: [PATCH 1/8] fix missing CPackComponent cmake include
+
+---
+ cmake/rocprofiler_config_packaging.cmake | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/cmake/rocprofiler_config_packaging.cmake b/cmake/rocprofiler_config_packaging.cmake
+index 84c2ecf230..55d9f58f38 100644
+--- a/cmake/rocprofiler_config_packaging.cmake
++++ b/cmake/rocprofiler_config_packaging.cmake
+@@ -126,6 +126,8 @@ endif()
+ list(APPEND _DEB_PACKAGE_DEPENDS ${ROCPROFILER_CPACK_DEBIAN_PACKAGE_DEPENDS})
+ list(APPEND _RPM_PACKAGE_REQUIRES ${ROCPROFILER_CPACK_RPM_PACKAGE_REQUIRES})
+ 
++include(CPackComponent)
++
+ foreach(COMPONENT_GROUP ${ROCPROFILER_COMPONENT_GROUPS})
+     set(_DEP "${COMPONENT_DEP_${COMPONENT_GROUP}}")
+     set(_NAME "${COMPONENT_NAME_${COMPONENT_GROUP}}")
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0001-rocprofiler-sdk-rename-consumer-test-for-dependent-c.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0001-rocprofiler-sdk-rename-consumer-test-for-dependent-c.patch
deleted file mode 100644
index bf13b730dc86..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0001-rocprofiler-sdk-rename-consumer-test-for-dependent-c.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 2868bcf8a340ecd4c564c1bd3210753fbd6aad8c Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sun, 5 Apr 2026 15:14:12 +0000
-Subject: [PATCH] [rocprofiler-sdk] rename consumer-test for dependent change
-
-This target has been renamed on the develop branch in
-https://github.com/ROCm/rocm-systems/commit/a2288eb50bd805e5d6d7dfa98834972083e4356a,
-however, that commit requires additional commits in order to apply properly. For now
-it is easier to fix this by renaming this target so that the other patch applies
-cleanly.
----
- .../lib/rocprofiler-sdk/counters/tests/CMakeLists.txt     | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-index 66fd9efa5b..d3b5fbe378 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-@@ -104,16 +104,16 @@ set_tests_properties(
- 
- set(ROCPROFILER_LIB_CONSUMER_TEST_SOURCES consumer_test.cpp)
- 
--add_executable(consumer-test)
--target_sources(consumer-test PRIVATE ${ROCPROFILER_LIB_CONSUMER_TEST_SOURCES})
-+add_executable(consumer-tests)
-+target_sources(consumer-tests PRIVATE ${ROCPROFILER_LIB_CONSUMER_TEST_SOURCES})
- 
- target_link_libraries(
--    consumer-test rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-+    consumer-tests rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-     rocprofiler-sdk::rocprofiler-sdk-hip rocprofiler-sdk::rocprofiler-sdk-common-library
-     rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest GTest::gtest_main)
- 
- gtest_add_tests(
--    TARGET consumer-test
-+    TARGET consumer-tests
-     SOURCES ${ROCPROFILER_LIB_CONSUMER_TEST_SOURCES}
-     TEST_LIST consumer-tests_TESTS
-     WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR})
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
new file mode 100644
index 000000000000..3fa335a25eb9
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0002-allow-using-system-yaml-dependency.patch
@@ -0,0 +1,68 @@
+From 0477671140ffc3d1b50e1cca69f107b51112faa8 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:29:27 +1100
+Subject: [PATCH 2/8] allow using system yaml dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 29 +++++++++++++++++------------
+ 2 files changed, 19 insertions(+), 12 deletions(-)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index 08d1032635..faee11049f 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -65,6 +65,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_PYBIND11
+                        "Enable building pybind11 library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
+                        "Enable building gotcha library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
++                       "Enable building yaml-cpp library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index 5bee3dc032..cab59c07bd 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -131,20 +131,25 @@ if(NOT TARGET PTL::ptl-static)
+     add_subdirectory(ptl EXCLUDE_FROM_ALL)
+ endif()
+ 
+-rocprofiler_checkout_git_submodule(
+-    RECURSIVE
+-    RELATIVE_PATH external/yaml-cpp
+-    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-    REPO_URL https://github.com/jbeder/yaml-cpp.git
+-    REPO_BRANCH "master")
++if(ROCPROFILER_BUILD_YAML_CPP)
++    rocprofiler_checkout_git_submodule(
++        RECURSIVE
++        RELATIVE_PATH external/yaml-cpp
++        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
++        REPO_URL https://github.com/jbeder/yaml-cpp.git
++        REPO_BRANCH "master")
+ 
+-add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
++    add_subdirectory(yaml-cpp EXCLUDE_FROM_ALL)
+ 
+-target_link_libraries(rocprofiler-sdk-yaml-cpp
+-                      INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
+-target_include_directories(
+-    rocprofiler-sdk-yaml-cpp
+-    INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
++    target_link_libraries(rocprofiler-sdk-yaml-cpp
++                          INTERFACE $<BUILD_INTERFACE:yaml-cpp::yaml-cpp>)
++    target_include_directories(
++        rocprofiler-sdk-yaml-cpp
++        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
++else()
++    find_package(yaml-cpp 0.8.0 REQUIRED)
++    target_link_libraries(rocprofiler-sdk-yaml-cpp INTERFACE yaml-cpp::yaml-cpp)
++endif()
+ 
+ # checkout submodule if not already checked out or clone repo if no .gitmodules file
+ rocprofiler_checkout_git_submodule(
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0002-rocprofiler-sdk-add-missing-stl-headers.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0002-rocprofiler-sdk-add-missing-stl-headers.patch
deleted file mode 100644
index 3afe49d59248..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0002-rocprofiler-sdk-add-missing-stl-headers.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-From af363337240fb6e4976004900b610317ba459165 Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 21:01:33 +0000
-Subject: [PATCH] [rocprofiler-sdk] add missing stl headers
-
-These missing includes became apparent when building with
-ROCPROFILER_BUILD_GHC_FS=OFF.
----
- source/lib/att-tool/att_lib_wrapper.hpp                | 2 ++
- source/lib/rocprofiler-sdk-rocpd/sql.cpp               | 1 +
- source/lib/rocprofiler-sdk/counters/metrics.cpp        | 1 +
- source/lib/rocprofiler-sdk/tests/status.cpp            | 1 +
- 4 files changed, 5 insertions(+)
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
-index 8adcf0f991..ee3391e904 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.cpp
-@@ -46,6 +46,7 @@
- #include <dlfcn.h>  // for dladdr
- #include <cstdint>
- #include <cstdlib>
-+#include <fstream>
- #include <memory>
- #include <system_error>
- #include <vector>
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
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
new file mode 100644
index 000000000000..702f380edb42
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0003-allow-using-system-elfio-dependency.patch
@@ -0,0 +1,70 @@
+From 27cec58fefe73c26ccca212ebbc002a0b9c1bfa5 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:29:50 +1100
+Subject: [PATCH 3/8] allow using system elfio dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 33 +++++++++++++++++++--------------
+ 2 files changed, 21 insertions(+), 14 deletions(-)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index faee11049f..a09af6c2c9 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -67,6 +67,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
+                        "Enable building gotcha library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
+                        "Enable building yaml-cpp library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
++                       "Enable building ELFIO library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index cab59c07bd..a75229edf3 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -201,20 +201,25 @@ target_link_libraries(
+     INTERFACE $<BUILD_INTERFACE:rocprofiler-sdk-perfetto-static-library>)
+ 
+ # ELFIO
+-rocprofiler_checkout_git_submodule(
+-    RECURSIVE
+-    RELATIVE_PATH external/elfio
+-    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-    REPO_URL https://github.com/serge1/ELFIO.git
+-    REPO_BRANCH "Release_3.12")
+-
+-set(ELFIO_BUILD_EXAMPLES OFF)
+-set(ELFIO_BUILD_TESTS OFF)
+-add_subdirectory(elfio EXCLUDE_FROM_ALL)
+-if(TARGET rocprofiler-sdk-elfio)
+-    get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
+-    target_include_directories(rocprofiler-sdk-elfio SYSTEM
+-                               INTERFACE ${ELFIO_INCLUDE_DIR})
++if(ROCPROFILER_BUILD_ELFIO)
++    rocprofiler_checkout_git_submodule(
++        RECURSIVE
++        RELATIVE_PATH external/elfio
++        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
++        REPO_URL https://github.com/serge1/ELFIO.git
++        REPO_BRANCH "Release_3.12")
++
++    set(ELFIO_BUILD_EXAMPLES OFF)
++    set(ELFIO_BUILD_TESTS OFF)
++    add_subdirectory(elfio EXCLUDE_FROM_ALL)
++    if(TARGET rocprofiler-sdk-elfio)
++        get_target_property(ELFIO_INCLUDE_DIR elfio::elfio INTERFACE_INCLUDE_DIRECTORIES)
++        target_include_directories(rocprofiler-sdk-elfio SYSTEM
++                                   INTERFACE ${ELFIO_INCLUDE_DIR})
++    endif()
++else()
++    find_package(elfio REQUIRED GLOBAL)
++    target_link_libraries(rocprofiler-sdk-elfio INTERFACE elfio::elfio)
+ endif()
+ 
+ #
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0003-rocprofiler-sdk-add-missing-rocprofiler-sdk-rocprofi.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0003-rocprofiler-sdk-add-missing-rocprofiler-sdk-rocprofi.patch
deleted file mode 100644
index 47944043df68..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0003-rocprofiler-sdk-add-missing-rocprofiler-sdk-rocprofi.patch
+++ /dev/null
@@ -1,190 +0,0 @@
-From c767eafb393294214e9d25142a9eebebf234892b Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 21:20:32 +0000
-Subject: [PATCH] [rocprofiler-sdk] add missing
- rocprofiler-sdk::rocprofiler-sdk-amd-comgr dependencies
-
-These targets, mostly tests, were missing dependencies on amd comgr.
----
- .../lib/att-tool/waitcnt/tests/CMakeLists.txt |  1 +
- source/lib/python/utilities.cmake             |  3 ++-
- .../counters/tests/CMakeLists.txt             | 13 +++++++++---
- .../pc_sampling/parser/tests/CMakeLists.txt   | 20 ++++++++++++++-----
- .../pc_sampling/tests/CMakeLists.txt          |  4 +++-
- .../lib/rocprofiler-sdk/tests/CMakeLists.txt  |  2 ++
- .../thread_trace/tests/CMakeLists.txt         |  1 +
- 7 files changed, 34 insertions(+), 10 deletions(-)
-
-diff --git a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-index 4cc800600e..88dbeaf15a 100644
---- a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-+++ b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
-@@ -17,6 +17,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-             rocprofiler-sdk::rocprofiler-sdk-glog
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             GTest::gtest
-             GTest::gtest_main)
- 
-diff --git a/source/lib/python/utilities.cmake b/source/lib/python/utilities.cmake
-index 8f51fe971b..e527278f38 100644
---- a/source/lib/python/utilities.cmake
-+++ b/source/lib/python/utilities.cmake
-@@ -211,7 +211,8 @@ function(rocprofiler_rocpd_python_bindings _VERSION)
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
-index 824a5c7ae0..5f0bdf313f 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
-@@ -55,6 +55,7 @@ target_sources(
- target_link_libraries(
-     counter_test_constants
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime)
-@@ -77,6 +78,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-static-library
-             GTest::gtest
-             GTest::gtest_main)
-@@ -111,9 +113,14 @@ add_executable(consumer-tests)
- target_sources(consumer-tests PRIVATE ${ROCPROFILER_LIB_CONSUMER_TEST_SOURCES})
- 
- target_link_libraries(
--    consumer-tests rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
--    rocprofiler-sdk::rocprofiler-sdk-hip rocprofiler-sdk::rocprofiler-sdk-common-library
--    rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest GTest::gtest_main)
-+    consumer-tests
-+    rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-+    rocprofiler-sdk::rocprofiler-sdk-hip
-+    rocprofiler-sdk::rocprofiler-sdk-common-library
-+    rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+    rocprofiler-sdk::rocprofiler-sdk-static-library
-+    GTest::gtest
-+    GTest::gtest_main)
- 
- rocprofiler_add_unit_test(
-     TARGET consumer-tests
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
-index 46feb0cf51..8a8168186e 100644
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
- rocprofiler_add_unit_test(
-@@ -50,7 +52,9 @@ target_include_directories(pcs_id_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_id_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- rocprofiler_add_unit_test(
-@@ -72,7 +76,9 @@ target_include_directories(pcs_bench_test PRIVATE ${PCTEST_INCLUDE_DIR})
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
-@@ -85,7 +91,9 @@ target_include_directories(pcs_thread_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_thread_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- rocprofiler_add_unit_test(
-@@ -106,7 +114,9 @@ target_include_directories(pcs_gfx12_test PRIVATE ${PCTEST_INCLUDE_DIR})
- target_link_libraries(
-     pcs_gfx12_test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- rocprofiler_add_unit_test(
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
-index 4f91344f06..2268cd9eba 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/tests/CMakeLists.txt
-@@ -16,7 +16,9 @@ target_sources(pcs-test PRIVATE ${ROCPROFILER_LIB_PC_SAMPLING_TEST_SOURCES}
- target_link_libraries(
-     pcs-test
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
--            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-+            rocprofiler-sdk::rocprofiler-sdk-static-library
-+            GTest::gtest
-             GTest::gtest_main)
- 
- rocprofiler_add_unit_test(
-diff --git a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-index 3a33b6b547..15f1728955 100644
---- a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
-@@ -30,6 +30,7 @@ target_link_libraries(
-     rocprofiler-sdk-lib-tests
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-static-library
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::counter-test-constants
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-drm
-@@ -64,6 +65,7 @@ target_link_libraries(
-     rocprofiler-sdk-lib-tests-shared
-     PRIVATE rocprofiler-sdk::rocprofiler-sdk-shared-library
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-drm
-             rocprofiler-sdk::rocprofiler-sdk-roctx-shared-library
-diff --git a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-index 410fa84eb4..7ce4c73e20 100644
---- a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-+++ b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
-@@ -15,6 +15,7 @@ target_link_libraries(
-             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
-             rocprofiler-sdk::rocprofiler-sdk-hip
-             rocprofiler-sdk::rocprofiler-sdk-common-library
-+            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
-             GTest::gtest
-             GTest::gtest_main
-             rocprofiler-sdk::counter-test-constants)
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
new file mode 100644
index 000000000000..61a2888f79f8
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0004-allow-using-system-otf2-dependency.patch
@@ -0,0 +1,54 @@
+From d2c8a5872c8d2af1bc8c203ad75f7c1c83cfb919 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:30:13 +1100
+Subject: [PATCH 4/8] allow using system otf2 dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 17 +++++++++--------
+ 2 files changed, 11 insertions(+), 8 deletions(-)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index a09af6c2c9..19e092df06 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -69,6 +69,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
+                        "Enable building yaml-cpp library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
+                        "Enable building ELFIO library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
++                       "Enable building OTF2 library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index a75229edf3..e1be3df85e 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -225,14 +225,15 @@ endif()
+ #
+ # OTF2
+ #
+-add_subdirectory(otf2)
+-
+-rocprofiler_checkout_git_submodule(
+-    RECURSIVE
+-    RELATIVE_PATH external/json
+-    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
+-    REPO_URL https://github.com/nlohmann/json.git
+-    REPO_BRANCH "develop")
++if(ROCPROFILER_BUILD_OTF2)
++    add_subdirectory(otf2)
++else()
++    find_package(PkgConfig REQUIRED)
++    pkg_check_modules(OTF2 REQUIRED IMPORTED_TARGET otf2)
++    add_library(otf2 INTERFACE)
++    add_library(otf2::otf2 ALIAS otf2)
++    target_link_libraries(otf2 INTERFACE PkgConfig::OTF2)
++endif()
+ 
+ #
+ # JSON
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0004-rocprofiler-sdk-fix-find_package-dependency-scoping-.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0004-rocprofiler-sdk-fix-find_package-dependency-scoping-.patch
deleted file mode 100644
index dd9480b04070..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0004-rocprofiler-sdk-fix-find_package-dependency-scoping-.patch
+++ /dev/null
@@ -1,89 +0,0 @@
-From 33058e85d1ee985f9b622bbb2a48199eb55afc20 Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 21:34:58 +0000
-Subject: [PATCH] [rocprofiler-sdk] fix find_package dependency scoping issues
-
-By default, find_package() packages are only made visible to the current
-scope. add_subdirectory() enters a new scope, so the packages searched for
-in external/CMakeLists.txt are not visible in any other CMake files. This
-causes dependency errors for these dependencies. find_package() packages can
-be made visible to the entire project by supplying the GLOBAL argument.
-
-The GLOBAL keyword was added in CMake version 3.24, hence the minimum required
-version is also bumped. Other projects across rocm-systems (rocprofiler-register)
-also already require CMake 3.24, so that should not cause any problems.
-
-See https://github.com/ROCm/rocm-systems/pull/1243, that change fixes the
-same problem in rocprofiler-register.
----
- CMakeLists.txt          | 2 +-
- external/CMakeLists.txt | 8 ++++----
- requirements.txt        | 2 +-
- 3 files changed, 6 insertions(+), 6 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 25f335afb3..0d86e05170 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.21 FATAL_ERROR)
-+cmake_minimum_required(VERSION 3.24 FATAL_ERROR)
- 
- if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR AND CMAKE_CURRENT_SOURCE_DIR STREQUAL
-                                                   CMAKE_SOURCE_DIR)
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index cab59c07bd..fcc872d118 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -64,7 +64,7 @@ if(ROCPROFILER_BUILD_TESTS)
-         mark_as_advanced(BUILD_GMOCK)
-         mark_as_advanced(GTEST_HAS_ABSL)
-     else()
--        find_package(GTest REQUIRED)
-+        find_package(GTest REQUIRED GLOBAL)
-         target_link_libraries(rocprofiler-sdk-gtest INTERFACE GTest::gtest)
-     endif()
- endif()
-@@ -90,7 +90,7 @@ if(ROCPROFILER_BUILD_GLOG)
-         INTERFACE $<BUILD_INTERFACE:${PROJECT_BINARY_DIR}/external/glog>
-                   $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/glog/src>)
- else()
--    find_package(glog REQUIRED)
-+    find_package(glog REQUIRED GLOBAL)
-     target_link_libraries(rocprofiler-sdk-glog INTERFACE glog::glog)
- endif()
- 
-@@ -111,7 +111,7 @@ if(ROCPROFILER_BUILD_FMT)
-         rocprofiler-sdk-fmt SYSTEM
-         INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/fmt/include>)
- else()
--    find_package(fmt REQUIRED)
-+    find_package(fmt REQUIRED GLOBAL)
-     target_link_libraries(rocprofiler-sdk-fmt INTERFACE fmt::fmt)
- endif()
- 
-@@ -147,7 +147,7 @@ if(ROCPROFILER_BUILD_YAML_CPP)
-         rocprofiler-sdk-yaml-cpp
-         INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/yaml-cpp/include>)
- else()
--    find_package(yaml-cpp 0.8.0 REQUIRED)
-+    find_package(yaml-cpp 0.8.0 REQUIRED GLOBAL)
-     target_link_libraries(rocprofiler-sdk-yaml-cpp INTERFACE yaml-cpp::yaml-cpp)
- endif()
- 
-diff --git a/requirements.txt b/requirements.txt
-index de7421da0d..3eb60c088b 100644
---- a/requirements.txt
-+++ b/requirements.txt
-@@ -1,7 +1,7 @@
- black
- clang-format>=11.0.0,<12.0.0
- clang-tidy>=15.0.0,<20.0.0
--cmake>=3.21.0
-+cmake>=3.24.0
- cmake-format
- dataclasses
- flake8
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
new file mode 100644
index 000000000000..b6cb539682c4
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0005-allow-using-system-json-dependency.patch
@@ -0,0 +1,54 @@
+From 3c42b2a8491b44fa58940fcd44b45c64f1b43cf1 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:30:36 +1100
+Subject: [PATCH 5/8] allow using system json dependency
+
+---
+ cmake/rocprofiler_options.cmake |  2 ++
+ external/CMakeLists.txt         | 17 +++++++++++++++++
+ 2 files changed, 19 insertions(+)
+
+diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
+index 19e092df06..b7a7a6cbdd 100644
+--- a/cmake/rocprofiler_options.cmake
++++ b/cmake/rocprofiler_options.cmake
+@@ -71,6 +71,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO
+                        "Enable building ELFIO library internally" ON)
+ rocprofiler_add_option(ROCPROFILER_BUILD_OTF2
+                        "Enable building OTF2 library internally" ON)
++rocprofiler_add_option(ROCPROFILER_BUILD_JSON
++                       "Enable building JSON library internally" ON)
+ if(ROCPROFILER_BUILD_TESTS)
+     rocprofiler_add_option(
+         ROCPROFILER_BUILD_GTEST
+diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
+index e1be3df85e..a282232f22 100644
+--- a/external/CMakeLists.txt
++++ b/external/CMakeLists.txt
+@@ -243,6 +243,23 @@ target_include_directories(
+     rocprofiler-sdk-json SYSTEM
+     INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
+ 
++if(ROCPROFILER_BUILD_JSON)
++    rocprofiler_checkout_git_submodule(
++        RECURSIVE
++        RELATIVE_PATH external/json
++        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
++        REPO_URL https://github.com/nlohmann/json.git
++        REPO_BRANCH "develop")
++
++    add_subdirectory(json)
++    target_include_directories(
++        rocprofiler-sdk-json SYSTEM
++        INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
++else()
++    find_package(nlohmann_json REQUIRED GLOBAL)
++    target_link_libraries(rocprofiler-sdk-json INTERFACE nlohmann_json::nlohmann_json)
++endif()
++
+ #
+ # SQLite3
+ #
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0005-rocprofiler-sdk-allow-using-system-elfio-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0005-rocprofiler-sdk-allow-using-system-elfio-dependency.patch
deleted file mode 100644
index 9652b8eb2170..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0005-rocprofiler-sdk-allow-using-system-elfio-dependency.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-From 40b1abf9d3ec8eb3f798946263f144988fa3a416 Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 21:50:57 +0000
-Subject: [PATCH] [rocprofiler-sdk] allow using system elfio dependency
-
-This adds a new option, ROCPROFILER_BUILD_ELFIO, which can be set to OFF to
-make rocprofiler use a system dependency for ELFIO instead of trying to build
-it manually. To mimick old behavior, ROCPROFILER_BUILD_ELFIO is set to ON by
-default.
-
-Related: https://github.com/ROCm/rocm-systems/pull/2319
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 33 +++++++++++++++++++--------------
- 2 files changed, 21 insertions(+), 14 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index c29311cc8c..da9ee9ad29 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -67,6 +67,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_GOTCHA
-                        "Enable building gotcha library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO "Enable building ELFIO library internally"
-+                       ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index fcc872d118..ade8d25c1b 100644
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
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
new file mode 100644
index 000000000000..03103ec73461
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
@@ -0,0 +1,154 @@
+From 9977c287e106d9c494546212a3544e238363e219 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 16:52:24 +1100
+Subject: [PATCH 6/8] fix amd-comgr resolution
+
+---
+ .../lib/att-tool/waitcnt/tests/CMakeLists.txt |  1 +
+ source/lib/python/utilities.cmake             |  3 ++-
+ .../counters/tests/CMakeLists.txt             |  2 ++
+ .../pc_sampling/parser/tests/CMakeLists.txt   | 20 ++++++++++++++-----
+ .../lib/rocprofiler-sdk/tests/CMakeLists.txt  |  2 ++
+ .../thread_trace/tests/CMakeLists.txt         |  1 +
+ 6 files changed, 23 insertions(+), 6 deletions(-)
+
+diff --git a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
+index 8a13e80cbe..48b3debc93 100644
+--- a/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
++++ b/source/lib/att-tool/waitcnt/tests/CMakeLists.txt
+@@ -10,6 +10,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-glog
+             rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             GTest::gtest
+             GTest::gtest_main)
+ target_sources(att-decoder-waitcnt-test PRIVATE att_decoder_waitcnt_test.cpp)
+diff --git a/source/lib/python/utilities.cmake b/source/lib/python/utilities.cmake
+index 1bc9171a3e..21bc9cfb3d 100644
+--- a/source/lib/python/utilities.cmake
++++ b/source/lib/python/utilities.cmake
+@@ -209,7 +209,8 @@ function(rocprofiler_rocpd_python_bindings _VERSION)
+                 rocprofiler-sdk::rocprofiler-sdk-gotcha
+                 rocprofiler-sdk::rocprofiler-sdk-dw
+                 rocprofiler-sdk::rocprofiler-sdk-static-library
+-                rocprofiler-sdk::rocprofiler-sdk-rocpd-library)
++                rocprofiler-sdk::rocprofiler-sdk-rocpd-library
++                rocprofiler-sdk::rocprofiler-sdk-amd-comgr)
+ 
+     # if "Development" is specified instead of "Development.Module", we need to link to
+     # python libraries
+diff --git a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
+index 5e0d73e0f0..38251a7acc 100644
+--- a/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/counters/tests/CMakeLists.txt
+@@ -51,6 +51,7 @@ target_sources(
+ target_link_libraries(
+     counter_test_constants
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-static-library
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime)
+@@ -73,6 +74,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-hip
+             rocprofiler-sdk::rocprofiler-sdk-common-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-static-library
+             GTest::gtest
+             GTest::gtest_main)
+diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
+index 1c512054d6..3bb64572e1 100644
+--- a/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/tests/CMakeLists.txt
+@@ -30,7 +30,9 @@ target_include_directories(pcs_gfx9_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_gfx9_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ gtest_add_tests(
+@@ -52,7 +54,9 @@ target_include_directories(pcs_id_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_id_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ gtest_add_tests(
+@@ -75,7 +79,9 @@ target_include_directories(pcs_bench_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_bench_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ add_executable(pcs_thread_test)
+@@ -88,7 +94,9 @@ target_include_directories(pcs_thread_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_thread_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ gtest_add_tests(
+@@ -111,7 +119,9 @@ target_include_directories(pcs_gfx12_test PRIVATE ${PCTEST_INCLUDE_DIR})
+ target_link_libraries(
+     pcs_gfx12_test
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-common-library
+-            rocprofiler-sdk::rocprofiler-sdk-static-library GTest::gtest
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
++            rocprofiler-sdk::rocprofiler-sdk-static-library
++            GTest::gtest
+             GTest::gtest_main)
+ 
+ gtest_add_tests(
+diff --git a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
+index d71aa7c297..70dfe3376d 100644
+--- a/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/tests/CMakeLists.txt
+@@ -28,6 +28,7 @@ target_sources(rocprofiler-sdk-lib-tests PRIVATE ${rocprofiler_lib_sources}
+ target_link_libraries(
+     rocprofiler-sdk-lib-tests
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-static-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::counter-test-constants
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+@@ -59,6 +60,7 @@ target_sources(rocprofiler-sdk-lib-tests-shared PRIVATE ${rocprofiler_shared_lib
+ target_link_libraries(
+     rocprofiler-sdk-lib-tests-shared
+     PRIVATE rocprofiler-sdk::rocprofiler-sdk-shared-library
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-drm
+diff --git a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
+index 62acae39fb..7e867ba0a7 100644
+--- a/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
++++ b/source/lib/rocprofiler-sdk/thread_trace/tests/CMakeLists.txt
+@@ -14,6 +14,7 @@ target_link_libraries(
+             rocprofiler-sdk::rocprofiler-sdk-glog
+             rocprofiler-sdk::rocprofiler-sdk-hsa-runtime
+             rocprofiler-sdk::rocprofiler-sdk-hip
++            rocprofiler-sdk::rocprofiler-sdk-amd-comgr
+             rocprofiler-sdk::rocprofiler-sdk-common-library
+             GTest::gtest
+             GTest::gtest_main
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch
deleted file mode 100644
index 5eab70166b33..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 0f81ad1a46df9da7c9653812eded2165d0cd794d Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 21:58:13 +0000
-Subject: [PATCH] [rocprofiler-sdk] allow using system otf2 dependency
-
-This adds a new option, ROCPROFILER_BUILD_OTF2, which can be set to OFF to
-make rocprofiler-sdk use a system dependency for OTF2 instead of trying to
-build it manually. To mimick old behavior, ROCPROFILER_BUILD_OTF2 is set to
-ON by default.
-
-Related: https://github.com/ROCm/rocm-systems/pull/2319
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 10 +++++++++-
- 2 files changed, 11 insertions(+), 1 deletion(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index da9ee9ad29..077898a520 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -69,6 +69,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_YAML_CPP
-                        "Enable building yaml-cpp library internally" ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO "Enable building ELFIO library internally"
-                        ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_OTF2 "Enable building OTF2 library internally"
-+                       ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index ade8d25c1b..0c5d4e5fe5 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -225,7 +225,15 @@ endif()
- #
- # OTF2
- #
--add_subdirectory(otf2)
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
- rocprofiler_checkout_git_submodule(
-     RECURSIVE
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
new file mode 100644
index 000000000000..970e2a89b67d
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
@@ -0,0 +1,260 @@
+From eb68d5d6dcdb085dc3d8d18576fee7cf998f6512 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 16:59:59 +1100
+Subject: [PATCH 7/8] fix missing includes and api changes with fmt v12.2.0
+
+---
+ source/lib/common/logging.cpp                                 | 1 +
+ source/lib/output/generateRocpd.cpp                           | 1 +
+ source/lib/output/generateStats.cpp                           | 1 +
+ source/lib/output/metadata.cpp                                | 1 -
+ source/lib/output/metadata.hpp                                | 2 +-
+ source/lib/output/sql/common.hpp                              | 1 +
+ source/lib/python/rocpd/libpyrocpd.cpp                        | 1 +
+ source/lib/python/rocpd/source/serialization/sql.cpp          | 3 +++
+ source/lib/python/rocpd/source/sql_generator.hpp              | 3 +++
+ source/lib/rocprofiler-sdk-tool/tool.cpp                      | 3 ++-
+ source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp | 1 +
+ source/lib/rocprofiler-sdk/counters/tests/dimension.cpp       | 1 +
+ source/lib/rocprofiler-sdk/hip/details/format.hpp             | 4 ++--
+ source/lib/rocprofiler-sdk/hsa/aql_packet.cpp                 | 2 +-
+ source/lib/rocprofiler-sdk/hsa/details/fmt.hpp                | 3 +++
+ source/lib/rocprofiler-sdk/ompt.cpp                           | 2 +-
+ .../pc_sampling/parser/pc_record_interface.cpp                | 2 ++
+ source/lib/tests/common/parse.cpp                             | 1 +
+ 18 files changed, 26 insertions(+), 7 deletions(-)
+
+diff --git a/source/lib/common/logging.cpp b/source/lib/common/logging.cpp
+index 6c07322b06..24aecbc23d 100644
+--- a/source/lib/common/logging.cpp
++++ b/source/lib/common/logging.cpp
+@@ -25,6 +25,7 @@
+ #include "lib/common/filesystem.hpp"
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ #include <glog/logging.h>
+ #include <glog/vlog_is_on.h>
+ 
+diff --git a/source/lib/output/generateRocpd.cpp b/source/lib/output/generateRocpd.cpp
+index 564a9bd45f..65d9a5d7cf 100644
+--- a/source/lib/output/generateRocpd.cpp
++++ b/source/lib/output/generateRocpd.cpp
+@@ -56,6 +56,7 @@
+ #include <rocprofiler-sdk-rocpd/types.h>
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ #include <sqlite3.h>
+ #include <unistd.h>
+ 
+diff --git a/source/lib/output/generateStats.cpp b/source/lib/output/generateStats.cpp
+index 22c1a7f425..3860be129b 100644
+--- a/source/lib/output/generateStats.cpp
++++ b/source/lib/output/generateStats.cpp
+@@ -33,6 +33,7 @@
+ #include <rocprofiler-sdk/marker/api_id.h>
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ 
+ #include <unistd.h>
+ #include <cstdint>
+diff --git a/source/lib/output/metadata.cpp b/source/lib/output/metadata.cpp
+index abe9e00b50..f68d46de5b 100644
+--- a/source/lib/output/metadata.cpp
++++ b/source/lib/output/metadata.cpp
+@@ -41,7 +41,6 @@
+ #include <rocprofiler-sdk/rocprofiler.h>
+ #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
+ 
+-#include <fmt/core.h>
+ #include <fmt/format.h>
+ 
+ #include <dlfcn.h>
+diff --git a/source/lib/output/metadata.hpp b/source/lib/output/metadata.hpp
+index 069401f962..a283896f29 100644
+--- a/source/lib/output/metadata.hpp
++++ b/source/lib/output/metadata.hpp
+@@ -45,7 +45,7 @@
+ #include <rocprofiler-sdk/cxx/name_info.hpp>
+ #include <rocprofiler-sdk/cxx/operators.hpp>
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ 
+ #include <cstdint>
+ #include <map>
+diff --git a/source/lib/output/sql/common.hpp b/source/lib/output/sql/common.hpp
+index 40fb8df9a8..97f96e06c4 100644
+--- a/source/lib/output/sql/common.hpp
++++ b/source/lib/output/sql/common.hpp
+@@ -29,6 +29,7 @@
+ #include "lib/common/units.hpp"
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ #include <sqlite3.h>
+ 
+ #include <chrono>
+diff --git a/source/lib/python/rocpd/libpyrocpd.cpp b/source/lib/python/rocpd/libpyrocpd.cpp
+index 009afd694b..8ad4eb3458 100644
+--- a/source/lib/python/rocpd/libpyrocpd.cpp
++++ b/source/lib/python/rocpd/libpyrocpd.cpp
+@@ -55,6 +55,7 @@
+ #include <rocprofiler-sdk-rocpd/sql.h>
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ #include <gotcha/gotcha.h>
+ #include <pybind11/detail/common.h>
+ #include <pybind11/pybind11.h>
+diff --git a/source/lib/python/rocpd/source/serialization/sql.cpp b/source/lib/python/rocpd/source/serialization/sql.cpp
+index d10e878be5..9192abc45b 100644
+--- a/source/lib/python/rocpd/source/serialization/sql.cpp
++++ b/source/lib/python/rocpd/source/serialization/sql.cpp
+@@ -23,6 +23,9 @@
+ #include "lib/python/rocpd/source/serialization/sql.hpp"
+ #include "lib/output/sql/common.hpp"
+ 
++#include <fmt/format.h>
++#include <fmt/ranges.h>
++
+ namespace cereal
+ {
+ SQLite3InputArchive::SQLite3InputArchive(sqlite3*         conn,
+diff --git a/source/lib/python/rocpd/source/sql_generator.hpp b/source/lib/python/rocpd/source/sql_generator.hpp
+index 6284857afb..881ad23a72 100644
+--- a/source/lib/python/rocpd/source/sql_generator.hpp
++++ b/source/lib/python/rocpd/source/sql_generator.hpp
+@@ -38,6 +38,9 @@
+ #include <string_view>
+ #include <type_traits>
+ 
++#include <fmt/format.h>
++#include <fmt/ranges.h>
++
+ namespace rocpd
+ {
+ namespace tool = ::rocprofiler::tool;
+diff --git a/source/lib/rocprofiler-sdk-tool/tool.cpp b/source/lib/rocprofiler-sdk-tool/tool.cpp
+index 7b03fa3eb8..6ddb2274e5 100644
+--- a/source/lib/rocprofiler-sdk-tool/tool.cpp
++++ b/source/lib/rocprofiler-sdk-tool/tool.cpp
+@@ -78,7 +78,8 @@
+ #include <rocprofiler-sdk/cxx/hash.hpp>
+ #include <rocprofiler-sdk/cxx/operators.hpp>
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
++#include <fmt/ranges.h>
+ 
+ #include <time.h>
+ #include <unistd.h>
+diff --git a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
+index 9587b219f3..d82a6ec40b 100644
+--- a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
++++ b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
+@@ -39,6 +39,7 @@
+ #include <rocprofiler-sdk/rocprofiler.h>
+ 
+ #include <fmt/core.h>
++#include <fmt/ranges.h>
+ #include <gtest/gtest.h>
+ #include <hsa/hsa.h>
+ #include <hsa/hsa_api_trace.h>
+diff --git a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
+index 387c167bd0..22fcda9bf7 100644
+--- a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
++++ b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
+@@ -39,6 +39,7 @@
+ #include <rocprofiler-sdk/rocprofiler.h>
+ 
+ #include <fmt/core.h>
++#include <fmt/ranges.h>
+ #include <gtest/gtest.h>
+ #include <hsa/hsa.h>
+ #include <hsa/hsa_api_trace.h>
+diff --git a/source/lib/rocprofiler-sdk/hip/details/format.hpp b/source/lib/rocprofiler-sdk/hip/details/format.hpp
+index f65cf016a6..46f734d65d 100644
+--- a/source/lib/rocprofiler-sdk/hip/details/format.hpp
++++ b/source/lib/rocprofiler-sdk/hip/details/format.hpp
+@@ -31,8 +31,8 @@
+ #include <hip/hip_deprecated.h>
+ #include <hip/hip_version.h>
+ 
+-#include "fmt/core.h"
+-#include "fmt/ranges.h"
++#include <fmt/core.h>
++#include <fmt/ranges.h>
+ 
+ #define ROCP_SDK_HIP_FORMATTER(TYPE, ...)                                                          \
+     template <>                                                                                    \
+diff --git a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
+index f1c0c3a56e..389a182e9d 100644
+--- a/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
++++ b/source/lib/rocprofiler-sdk/hsa/aql_packet.cpp
+@@ -21,7 +21,7 @@
+ // THE SOFTWARE.
+ 
+ #include "lib/rocprofiler-sdk/hsa/aql_packet.hpp"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <cstdlib>
+ #include <iostream>
+ #include "lib/common/logging.hpp"
+diff --git a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
+index c136a2739c..f0d7d9e94f 100644
+--- a/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
++++ b/source/lib/rocprofiler-sdk/hsa/details/fmt.hpp
+@@ -22,6 +22,9 @@
+ 
+ #include "lib/rocprofiler-sdk/hsa/queue.hpp"
+ 
++#include <fmt/format.h>
++#include <fmt/ranges.h>
++
+ namespace fmt
+ {
+ template <>
+diff --git a/source/lib/rocprofiler-sdk/ompt.cpp b/source/lib/rocprofiler-sdk/ompt.cpp
+index a9ccc571c8..0d7166465a 100644
+--- a/source/lib/rocprofiler-sdk/ompt.cpp
++++ b/source/lib/rocprofiler-sdk/ompt.cpp
+@@ -31,7 +31,7 @@
+ #include <rocprofiler-sdk/ompt/api_args.h>
+ #include <rocprofiler-sdk/ompt/omp-tools.h>
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <cstdint>
+ #include <iostream>
+ 
+diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
+index 8d418df50e..a4163529c1 100644
+--- a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
++++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.cpp
+@@ -24,6 +24,8 @@
+ 
+ #include "lib/common/utility.hpp"
+ 
++#include <fmt/format.h>
++
+ template <>
+ uint64_t
+ PCSamplingParserContext::alloc<rocprofiler_pc_sampling_record_host_trap_v0_t>(
+diff --git a/source/lib/tests/common/parse.cpp b/source/lib/tests/common/parse.cpp
+index 5e3b63c85f..ccfc0912bc 100644
+--- a/source/lib/tests/common/parse.cpp
++++ b/source/lib/tests/common/parse.cpp
+@@ -23,6 +23,7 @@
+ #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
+ 
+ #include <fmt/format.h>
++#include <fmt/ranges.h>
+ #include <gtest/gtest.h>
+ 
+ #include <cstddef>
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch
deleted file mode 100644
index 57d77fdf14df..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-From fda4ff3c2389a5a8b57d44fd9be715ade37d576e Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 22:01:44 +0000
-Subject: [PATCH] [rocprofiler-sdk] Allow using system json dependency
-
-This adds a new option, ROCPROFILER_BUILD_JSON, which can be set to OFF to
-make rocprofiler-sdk use a system dependency for nlohmann_json instead of trying
-to build it manually. To mimick old behavior, ROCPROFILER_BUILD_JSON is set to
-ON by default.
-
-Related: https://github.com/ROCm/rocm-systems/pull/2319
----
- cmake/rocprofiler_options.cmake |  2 ++
- external/CMakeLists.txt         | 27 ++++++++++++++++-----------
- 2 files changed, 18 insertions(+), 11 deletions(-)
-
-diff --git a/cmake/rocprofiler_options.cmake b/cmake/rocprofiler_options.cmake
-index 077898a520..e35a41c95c 100644
---- a/cmake/rocprofiler_options.cmake
-+++ b/cmake/rocprofiler_options.cmake
-@@ -71,6 +71,8 @@ rocprofiler_add_option(ROCPROFILER_BUILD_ELFIO "Enable building ELFIO library in
-                        ON)
- rocprofiler_add_option(ROCPROFILER_BUILD_OTF2 "Enable building OTF2 library internally"
-                        ON)
-+rocprofiler_add_option(ROCPROFILER_BUILD_JSON "Enable building JSON library internally"
-+                       ON)
- if(ROCPROFILER_BUILD_TESTS)
-     rocprofiler_add_option(
-         ROCPROFILER_BUILD_GTEST
-diff --git a/external/CMakeLists.txt b/external/CMakeLists.txt
-index 0c5d4e5fe5..b943be5ad6 100644
---- a/external/CMakeLists.txt
-+++ b/external/CMakeLists.txt
-@@ -235,20 +235,25 @@ else()
-     target_link_libraries(otf2 INTERFACE PkgConfig::OTF2)
- endif()
- 
--rocprofiler_checkout_git_submodule(
--    RECURSIVE
--    RELATIVE_PATH external/json
--    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
--    REPO_URL https://github.com/nlohmann/json.git
--    REPO_BRANCH "develop")
--
- #
- # JSON
- #
--add_subdirectory(json)
--target_include_directories(
--    rocprofiler-sdk-json SYSTEM
--    INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/external/json/include>)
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
- 
- #
- # SQLite3
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
new file mode 100644
index 000000000000..ab694273ab2c
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/0008-fix-compilation-errors-from-missing-includes.patch
@@ -0,0 +1,93 @@
+From 3346d7d75513445c19f04a9e972216522752e469 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 11 Oct 2026 17:00:20 +1100
+Subject: [PATCH 8/8] fix compilation errors from missing includes
+
+---
+ source/lib/att-tool/att_lib_wrapper.hpp         | 2 ++
+ source/lib/att-tool/wave.hpp                    | 1 +
+ source/lib/rocprofiler-sdk-rocpd/sql.cpp        | 1 +
+ source/lib/rocprofiler-sdk/counters/metrics.cpp | 1 +
+ source/lib/rocprofiler-sdk/counters/metrics.hpp | 1 +
+ source/lib/rocprofiler-sdk/tests/status.cpp     | 1 +
+ 6 files changed, 7 insertions(+)
+
+diff --git a/source/lib/att-tool/att_lib_wrapper.hpp b/source/lib/att-tool/att_lib_wrapper.hpp
+index e7e58c5991..7dcd000a43 100644
+--- a/source/lib/att-tool/att_lib_wrapper.hpp
++++ b/source/lib/att-tool/att_lib_wrapper.hpp
+@@ -28,9 +28,11 @@
+ #include <rocprofiler-sdk/experimental/thread-trace/trace_decoder.h>
+ 
+ #include <algorithm>
++#include <array>
+ #include <fstream>
+ #include <iostream>
+ #include <map>
++#include <memory>
+ #include <vector>
+ 
+ namespace rocprofiler
+diff --git a/source/lib/att-tool/wave.hpp b/source/lib/att-tool/wave.hpp
+index 1a7b1adda6..65686d8ea3 100644
+--- a/source/lib/att-tool/wave.hpp
++++ b/source/lib/att-tool/wave.hpp
+@@ -29,6 +29,7 @@
+ #include "waitcnt/analysis.hpp"
+ #include "wstates.hpp"
+ 
++#include <array>
+ #include <map>
+ #include <unordered_map>
+ #include <vector>
+diff --git a/source/lib/rocprofiler-sdk-rocpd/sql.cpp b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
+index b052ec51c3..7e8742686e 100644
+--- a/source/lib/rocprofiler-sdk-rocpd/sql.cpp
++++ b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
+@@ -39,6 +39,7 @@
+ #include <fmt/ranges.h>
+ 
+ #include <dlfcn.h>
++#include <fstream>
+ #include <initializer_list>
+ #include <unordered_map>
+ 
+diff --git a/source/lib/rocprofiler-sdk/counters/metrics.cpp b/source/lib/rocprofiler-sdk/counters/metrics.cpp
+index 201ae4fd25..4780a0ba31 100644
+--- a/source/lib/rocprofiler-sdk/counters/metrics.cpp
++++ b/source/lib/rocprofiler-sdk/counters/metrics.cpp
+@@ -45,6 +45,7 @@
+ #include <dlfcn.h>  // for dladdr
+ #include <cstdint>
+ #include <cstdlib>
++#include <fstream>
+ #include <memory>
+ #include <vector>
+ 
+diff --git a/source/lib/rocprofiler-sdk/counters/metrics.hpp b/source/lib/rocprofiler-sdk/counters/metrics.hpp
+index 7915bc8805..a893c2c9b3 100644
+--- a/source/lib/rocprofiler-sdk/counters/metrics.hpp
++++ b/source/lib/rocprofiler-sdk/counters/metrics.hpp
+@@ -35,6 +35,7 @@
+ #include <unordered_map>
+ #include <unordered_set>
+ #include <vector>
++#include <memory>
+ 
+ namespace rocprofiler
+ {
+diff --git a/source/lib/rocprofiler-sdk/tests/status.cpp b/source/lib/rocprofiler-sdk/tests/status.cpp
+index a5a492101d..b01f511b99 100644
+--- a/source/lib/rocprofiler-sdk/tests/status.cpp
++++ b/source/lib/rocprofiler-sdk/tests/status.cpp
+@@ -25,6 +25,7 @@
+ 
+ #include <gtest/gtest.h>
+ 
++#include <iomanip>
+ #include <string_view>
+ 
+ TEST(rocprofiler_lib, error_string)
+-- 
+2.55.0
+
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch
deleted file mode 100644
index 33caf8a3561f..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch
+++ /dev/null
@@ -1,269 +0,0 @@
-From ae4cffc06a368893d91be2739bb6482182681efc Mon Sep 17 00:00:00 2001
-From: Robin Voetter <rvoetter@amd.com>
-Date: Sat, 4 Apr 2026 22:22:56 +0000
-Subject: [PATCH] [rocprofiler-sdk] stop manually setting warning flags on
- integration tests
-
-The primary motivation for this change is that -Werror is added to the compiler
-options unconditionally, which causes problems when compiling these tests during
-downstream packaging builds. The rocprofiler-sdk::tests-build-flags and
-rocprofiler-sdk::tests-common targets already include these warning flags, and this
-target also already handles setting -Werror conditionally based on ROCPROF_BUILD_WERROR.
-Some integration tests also set -Wpedantic, these have been left as-is. When
-ROCPROF_BUILD_WERROR is set to ON (default), behavior is the same as before this commit.
----
- tests/bin/attachment-test/CMakeLists.txt                  | 6 +++---
- tests/bin/hip-graph/CMakeLists.txt                        | 5 +++--
- tests/bin/hip-in-libraries/CMakeLists.txt                 | 6 +++---
- tests/bin/hsa-code-object/CMakeLists.txt                  | 1 -
- tests/bin/hsa-memory-allocation/CMakeLists.txt            | 3 +--
- tests/bin/hsa-queue-dependency/CMakeLists.txt             | 1 -
- tests/bin/multistream/CMakeLists.txt                      | 5 +++--
- .../bin/pc-sampling/exec-mask-manipulation/CMakeLists.txt | 6 +++---
- tests/bin/reproducible-dispatch-count/CMakeLists.txt      | 8 ++++----
- tests/bin/reproducible-runtime/CMakeLists.txt             | 8 ++++----
- tests/bin/scratch-memory/CMakeLists.txt                   | 3 +--
- tests/bin/simple-transpose/CMakeLists.txt                 | 8 ++++----
- tests/bin/transpose/CMakeLists.txt                        | 2 +-
- tests/bin/vector-operations/CMakeLists.txt                | 2 +-
- 14 files changed, 31 insertions(+), 33 deletions(-)
-
-diff --git a/tests/bin/attachment-test/CMakeLists.txt b/tests/bin/attachment-test/CMakeLists.txt
-index 332f5e551a..50c644942d 100644
---- a/tests/bin/attachment-test/CMakeLists.txt
-+++ b/tests/bin/attachment-test/CMakeLists.txt
-@@ -42,8 +42,8 @@ find_package(rocprofiler-sdk-roctx REQUIRED)
- set_source_files_properties(attachment_test.cpp PROPERTIES LANGUAGE HIP)
- add_executable(attachment-test)
- target_sources(attachment-test PRIVATE attachment_test.cpp)
--target_compile_options(attachment-test PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                               -Werror)
-+target_compile_options(attachment-test PRIVATE -Wpedantic)
- 
- target_link_libraries(
--    attachment-test PRIVATE Threads::Threads rocprofiler-sdk-roctx::rocprofiler-sdk-roctx)
-+    attachment-test PRIVATE Threads::Threads rocprofiler-sdk-roctx::rocprofiler-sdk-roctx
-+                            rocprofiler-sdk::tests-build-flags)
-diff --git a/tests/bin/hip-graph/CMakeLists.txt b/tests/bin/hip-graph/CMakeLists.txt
-index e4d984b68a..dfa9233097 100644
---- a/tests/bin/hip-graph/CMakeLists.txt
-+++ b/tests/bin/hip-graph/CMakeLists.txt
-@@ -35,10 +35,11 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(hip-graph.cpp PROPERTIES LANGUAGE HIP)
- add_executable(hip-graph)
- target_sources(hip-graph PRIVATE hip-graph.cpp)
--target_compile_options(hip-graph PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow -Werror)
-+target_compile_options(hip-graph PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
--target_link_libraries(hip-graph PRIVATE Threads::Threads)
-+target_link_libraries(hip-graph PRIVATE Threads::Threads
-+                                        rocprofiler-sdk::tests-build-flags)
- 
- # find_package(rocprofiler-sdk-roctx REQUIRED) target_link_libraries(hip-graph PRIVATE
- # rocprofiler-sdk-roctx::rocprofiler-sdk-roctx)
-diff --git a/tests/bin/hip-in-libraries/CMakeLists.txt b/tests/bin/hip-in-libraries/CMakeLists.txt
-index d908704604..5f5d92b80a 100644
---- a/tests/bin/hip-in-libraries/CMakeLists.txt
-+++ b/tests/bin/hip-in-libraries/CMakeLists.txt
-@@ -11,8 +11,7 @@ set(CMAKE_CXX_STANDARD_REQUIRED ON)
- 
- add_executable(hip-in-libraries)
- target_sources(hip-in-libraries PRIVATE hip-in-libraries.cpp)
--target_compile_options(hip-in-libraries PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                                -Werror)
-+target_compile_options(hip-in-libraries PRIVATE -Wpedantic)
- target_link_libraries(hip-in-libraries PRIVATE transpose-shared-library
-                                                vector-ops-shared-library)
- 
-@@ -20,7 +19,8 @@ find_package(hip REQUIRED)
- target_link_libraries(hip-in-libraries PRIVATE hip::host)
- 
- find_package(Threads REQUIRED)
--target_link_libraries(hip-in-libraries PRIVATE Threads::Threads)
-+target_link_libraries(hip-in-libraries PRIVATE Threads::Threads
-+                                               rocprofiler-sdk::tests-build-flags)
- 
- if(TRANSPOSE_USE_MPI)
-     find_package(MPI REQUIRED)
-diff --git a/tests/bin/hsa-code-object/CMakeLists.txt b/tests/bin/hsa-code-object/CMakeLists.txt
-index 2e11314509..099606dc26 100644
---- a/tests/bin/hsa-code-object/CMakeLists.txt
-+++ b/tests/bin/hsa-code-object/CMakeLists.txt
-@@ -72,7 +72,6 @@ add_custom_target(generate_hsaco_targets_code_object DEPENDS ${HSACO_TARGET_LIST
- 
- add_executable(hsa_code_object_testapp)
- target_sources(hsa_code_object_testapp PRIVATE hsa_code_object_app.cpp)
--target_compile_options(hsa_code_object_testapp PRIVATE -W -Wall -Wextra -Wshadow -Werror)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(hsa_code_object_testapp PRIVATE stdc++fs Threads::Threads)
-diff --git a/tests/bin/hsa-memory-allocation/CMakeLists.txt b/tests/bin/hsa-memory-allocation/CMakeLists.txt
-index 485b866209..b0d12490b6 100644
---- a/tests/bin/hsa-memory-allocation/CMakeLists.txt
-+++ b/tests/bin/hsa-memory-allocation/CMakeLists.txt
-@@ -35,8 +35,7 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(hsa-memory-allocation.cpp PROPERTIES LANGUAGE HIP)
- add_executable(hsa-memory-allocation)
- target_sources(hsa-memory-allocation PRIVATE hsa-memory-allocation.cpp)
--target_compile_options(hsa-memory-allocation PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                                     -Werror)
-+target_compile_options(hsa-memory-allocation PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(hsa-memory-allocation PRIVATE Threads::Threads hsa-runtime64
-diff --git a/tests/bin/hsa-queue-dependency/CMakeLists.txt b/tests/bin/hsa-queue-dependency/CMakeLists.txt
-index 6753da98f2..e02b57f802 100644
---- a/tests/bin/hsa-queue-dependency/CMakeLists.txt
-+++ b/tests/bin/hsa-queue-dependency/CMakeLists.txt
-@@ -49,7 +49,6 @@ add_custom_target(generate_hsaco_targets DEPENDS ${HSACO_TARGET_LIST})
- 
- add_executable(multiqueue_testapp)
- target_sources(multiqueue_testapp PRIVATE multiqueue_app.cpp)
--target_compile_options(multiqueue_testapp PRIVATE -W -Wall -Wextra -Wshadow -Werror)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(multiqueue_testapp PRIVATE stdc++fs Threads::Threads)
-diff --git a/tests/bin/multistream/CMakeLists.txt b/tests/bin/multistream/CMakeLists.txt
-index 13ef8dee31..37c837976d 100644
---- a/tests/bin/multistream/CMakeLists.txt
-+++ b/tests/bin/multistream/CMakeLists.txt
-@@ -35,7 +35,8 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(multistream_app.cpp PROPERTIES LANGUAGE HIP)
- add_executable(multistream)
- target_sources(multistream PRIVATE multistream_app.cpp)
--target_compile_options(multistream PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow -Werror)
-+target_compile_options(multistream PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
--target_link_libraries(multistream PRIVATE Threads::Threads)
-+target_link_libraries(multistream PRIVATE Threads::Threads
-+                                          rocprofiler-sdk::tests-build-flags)
-diff --git a/tests/bin/pc-sampling/exec-mask-manipulation/CMakeLists.txt b/tests/bin/pc-sampling/exec-mask-manipulation/CMakeLists.txt
-index 1e84318f63..aa5d9c88a0 100644
---- a/tests/bin/pc-sampling/exec-mask-manipulation/CMakeLists.txt
-+++ b/tests/bin/pc-sampling/exec-mask-manipulation/CMakeLists.txt
-@@ -36,8 +36,8 @@ set_source_files_properties(exec_mask_manipulation.cpp PROPERTIES LANGUAGE HIP)
- add_executable(exec-mask-manipulation)
- target_sources(exec-mask-manipulation PRIVATE exec_mask_manipulation.cpp)
- # debug symbols required for PC sampling decoding validation
--target_compile_options(exec-mask-manipulation PRIVATE -W -Wall -Wextra -Wpedantic
--                                                      -Wshadow -Werror -g)
-+target_compile_options(exec-mask-manipulation PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
--target_link_libraries(exec-mask-manipulation PRIVATE Threads::Threads)
-+target_link_libraries(exec-mask-manipulation PRIVATE Threads::Threads
-+                                                     rocprofiler-sdk::tests-build-flags)
-diff --git a/tests/bin/reproducible-dispatch-count/CMakeLists.txt b/tests/bin/reproducible-dispatch-count/CMakeLists.txt
-index df10dd7e3f..40fd04cdfc 100644
---- a/tests/bin/reproducible-dispatch-count/CMakeLists.txt
-+++ b/tests/bin/reproducible-dispatch-count/CMakeLists.txt
-@@ -42,15 +42,15 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(reproducible-dispatch-count.cpp PROPERTIES LANGUAGE HIP)
- add_executable(reproducible-dispatch-count)
- target_sources(reproducible-dispatch-count PRIVATE reproducible-dispatch-count.cpp)
--target_compile_options(reproducible-dispatch-count PRIVATE -W -Wall -Wextra -Wpedantic
--                                                           -Wshadow -Werror)
-+target_compile_options(reproducible-dispatch-count PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(reproducible-dispatch-count PRIVATE Threads::Threads)
- 
- find_package(rocprofiler-sdk-roctx REQUIRED)
--target_link_libraries(reproducible-dispatch-count
--                      PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx)
-+target_link_libraries(
-+    reproducible-dispatch-count PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx
-+                                        rocprofiler-sdk::tests-build-flags)
- 
- if(REPRODUCIBLE_DISPATCH_COUNT_USE_MPI)
-     find_package(MPI REQUIRED)
-diff --git a/tests/bin/reproducible-runtime/CMakeLists.txt b/tests/bin/reproducible-runtime/CMakeLists.txt
-index 721b1e190b..4a65e9d60d 100644
---- a/tests/bin/reproducible-runtime/CMakeLists.txt
-+++ b/tests/bin/reproducible-runtime/CMakeLists.txt
-@@ -41,15 +41,15 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(reproducible-runtime.cpp PROPERTIES LANGUAGE HIP)
- add_executable(reproducible-runtime)
- target_sources(reproducible-runtime PRIVATE reproducible-runtime.cpp)
--target_compile_options(reproducible-runtime PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                                    -Werror)
-+target_compile_options(reproducible-runtime PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(reproducible-runtime PRIVATE Threads::Threads)
- 
- find_package(rocprofiler-sdk-roctx REQUIRED)
--target_link_libraries(reproducible-runtime
--                      PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx)
-+target_link_libraries(
-+    reproducible-runtime PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx
-+                                 rocprofiler-sdk::tests-build-flags)
- 
- if(REPRODUCIBLE_RUNTIME_USE_MPI)
-     find_package(MPI REQUIRED)
-diff --git a/tests/bin/scratch-memory/CMakeLists.txt b/tests/bin/scratch-memory/CMakeLists.txt
-index 06ba7ddadb..419830ec51 100644
---- a/tests/bin/scratch-memory/CMakeLists.txt
-+++ b/tests/bin/scratch-memory/CMakeLists.txt
-@@ -35,8 +35,7 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(scratch-memory.cpp PROPERTIES LANGUAGE HIP)
- add_executable(scratch-memory)
- target_sources(scratch-memory PRIVATE scratch-memory.cpp)
--target_compile_options(scratch-memory PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                              -Werror)
-+target_compile_options(scratch-memory PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(scratch-memory PRIVATE Threads::Threads hsa-runtime64
-diff --git a/tests/bin/simple-transpose/CMakeLists.txt b/tests/bin/simple-transpose/CMakeLists.txt
-index 41f4954e79..6370289c4a 100644
---- a/tests/bin/simple-transpose/CMakeLists.txt
-+++ b/tests/bin/simple-transpose/CMakeLists.txt
-@@ -35,12 +35,12 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(simple-transpose.cpp PROPERTIES LANGUAGE HIP)
- add_executable(simple-transpose)
- target_sources(simple-transpose PRIVATE simple-transpose.cpp)
--target_compile_options(simple-transpose PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow
--                                                -Werror)
-+target_compile_options(simple-transpose PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(simple-transpose PRIVATE Threads::Threads)
- 
- find_package(rocprofiler-sdk-roctx REQUIRED)
--target_link_libraries(simple-transpose
--                      PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx)
-+target_link_libraries(
-+    simple-transpose PRIVATE rocprofiler-sdk-roctx::rocprofiler-sdk-roctx
-+                             rocprofiler-sdk::tests-build-flags)
-diff --git a/tests/bin/transpose/CMakeLists.txt b/tests/bin/transpose/CMakeLists.txt
-index 7d85195a9a..8c98307329 100644
---- a/tests/bin/transpose/CMakeLists.txt
-+++ b/tests/bin/transpose/CMakeLists.txt
-@@ -40,7 +40,7 @@ function(transpose_build_target _NAME _COMPILE_DEFS _LINK_TARGETS)
-     add_executable(${_NAME})
-     target_sources(${_NAME} PRIVATE transpose.cpp)
-     target_compile_definitions(${_NAME} PRIVATE ${_COMPILE_DEFS})
--    target_compile_options(${_NAME} PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow -Werror)
-+    target_compile_options(${_NAME} PRIVATE -Wpedantic)
-     target_link_libraries(
-         ${_NAME} PRIVATE Threads::Threads rocprofiler-sdk::tests-build-flags
-                          ${_LINK_TARGETS})
-diff --git a/tests/bin/vector-operations/CMakeLists.txt b/tests/bin/vector-operations/CMakeLists.txt
-index efd16ab04d..9fa1d8fb96 100644
---- a/tests/bin/vector-operations/CMakeLists.txt
-+++ b/tests/bin/vector-operations/CMakeLists.txt
-@@ -35,7 +35,7 @@ set(CMAKE_HIP_STANDARD_REQUIRED ON)
- set_source_files_properties(vector-ops.cpp PROPERTIES LANGUAGE HIP)
- add_executable(vector-ops)
- target_sources(vector-ops PRIVATE vector-ops.cpp)
--target_compile_options(vector-ops PRIVATE -W -Wall -Wextra -Wpedantic -Wshadow -Werror)
-+target_compile_options(vector-ops PRIVATE -Wpedantic)
- 
- find_package(Threads REQUIRED)
- target_link_libraries(vector-ops PRIVATE Threads::Threads
--- 
-2.43.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0010-fmt-12.2.0-format.h.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0010-fmt-12.2.0-format.h.patch
deleted file mode 100644
index 15d0b8e15ef9..000000000000
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/0010-fmt-12.2.0-format.h.patch
+++ /dev/null
@@ -1,529 +0,0 @@
-From 4a06d995696453b4c65217e0b11228112fb444be Mon Sep 17 00:00:00 2001
-From: Darren Lao <Darren.Lao@amd.com>
-Date: Wed, 22 Jul 2026 11:46:17 -0400
-Subject: [PATCH] fix(rocprofiler-sdk): include fmt/format.h instead of
- fmt/core.h for fmt::format (#8203)
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-## Motivation
-
-Since fmt v12.2.0, `<fmt/core.h>` was made equivalent to `<fmt/base.h>`
-by default (fmtlib/fmt@0007426c). `base.h` is a lightweight subset that
-no longer declares the `std::string`-returning `fmt::format` /
-`fmt::vformat`, which now live only in `<fmt/format.h>`.
-
-As a result, any source that does `#include <fmt/core.h>` and calls
-`fmt::format(...)` fails to compile against system fmt 12.2.0:
-
-```
-error: 'format' is not a member of 'fmt'
-```
-
-Resolves ROCm/rocm-systems#8183.
-
-## Technical Details
-
-Replace `#include <fmt/core.h>` with `#include <fmt/format.h>` in the
-files that call `fmt::format` / `fmt::vformat`, across
-`rocprofiler-register`, `rocprofiler-sdk`, and `profiler-hub` (44
-files).
-
-- Only files that use the format.h-only symbols are changed; files that
-use just `fmt::print` / `fmt::format_to` (satisfied by `base.h`) are
-left on `core.h`.
-- Where a file already included `<fmt/format.h>` next to `<fmt/core.h>`,
-the redundant `core.h` line is dropped.
-- The change is backward compatible: `<fmt/format.h>` is a strict
-superset of `<fmt/core.h>` and has provided `fmt::format` in every fmt
-version these components build against. Verified against the pinned
-submodule (fmt 11.1.4) and system fmt 12.2.0.
-
-## Test Plan
-
-Built each affected component against a locally-installed fmt 12.2.0,
-forcing the `find_package(fmt)` path (`*_BUILD_FMT=OFF`) that the report
-hits:
-
-- `rocprofiler-register` — full library build
-- `rocprofiler-sdk` — full object/shared libraries plus the changed test
-targets (`counter-tests`, `aql-test`, `parser-test`)
-- `profiler-hub` — full static + shared library build
-
-## Test Result
-
-- With the fix: all three components build cleanly against fmt 12.2.0 (0
-compile errors).
-
-## Submission Checklist
-
-- [x] Look over the contributing guidelines at
-https://github.com/ROCm/ROCm/blob/develop/CONTRIBUTING.md#pull-requests.
-
----------
----
- source/lib/common/stringize_arg.hpp                             | 2 +-
- source/lib/output/format_path.cpp                               | 2 +-
- source/lib/output/generatePerfetto.cpp                          | 2 +-
- source/lib/output/metadata.cpp                                  | 1 -
- source/lib/output/metadata.hpp                                  | 2 +-
- source/lib/output/output_stream.cpp                             | 1 -
- source/lib/rocprofiler-sdk-rocpd/sql.cpp                        | 2 +-
- source/lib/rocprofiler-sdk-tool/config.cpp                      | 2 +-
- source/lib/rocprofiler-sdk-tool/tool.cpp                        | 2 +-
- source/lib/rocprofiler-sdk/agent.cpp                            | 1 -
- source/lib/rocprofiler-sdk/aql/helpers.cpp                      | 2 +-
- source/lib/rocprofiler-sdk/aql/packet_construct.cpp             | 2 +-
- source/lib/rocprofiler-sdk/counters.cpp                         | 2 +-
- source/lib/rocprofiler-sdk/counters/evaluate_ast.cpp            | 2 +-
- source/lib/rocprofiler-sdk/counters/metrics.hpp                 | 2 +-
- source/lib/rocprofiler-sdk/counters/parser/raw_ast.hpp          | 2 +-
- source/lib/rocprofiler-sdk/counters/parser/scanner.cpp          | 2 +-
- source/lib/rocprofiler-sdk/counters/parser/scanner.l            | 2 +-
- source/lib/rocprofiler-sdk/counters/tests/core.cpp              | 2 +-
- source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp   | 2 +-
- source/lib/rocprofiler-sdk/counters/tests/dimension.cpp         | 2 +-
- source/lib/rocprofiler-sdk/counters/tests/evaluate_ast_test.cpp | 2 +-
- source/lib/rocprofiler-sdk/hip/utils.hpp                        | 2 +-
- source/lib/rocprofiler-sdk/hsa/agent_cache.cpp                  | 2 +-
- source/lib/rocprofiler-sdk/hsa/aql_packet.cpp                   | 2 +-
- source/lib/rocprofiler-sdk/hsa/utils.hpp                        | 2 +-
- source/lib/rocprofiler-sdk/kfd/kfd.cpp                          | 2 +-
- source/lib/rocprofiler-sdk/marker/utils.hpp                     | 2 +-
- source/lib/rocprofiler-sdk/ompt.cpp                             | 2 +-
- source/lib/rocprofiler-sdk/ompt/utils.hpp                       | 2 +-
- .../rocprofiler-sdk/pc_sampling/parser/pc_record_interface.hpp  | 2 +-
- source/lib/rocprofiler-sdk/rocdecode/utils.hpp                  | 2 +-
- source/lib/rocprofiler-sdk/tests/agent.cpp                      | 2 +-
- 33 files changed, 30 insertions(+), 33 deletions(-)
-
-diff --git a/source/lib/common/stringize_arg.hpp b/source/lib/common/stringize_arg.hpp
-index d211fdd549..6b4b3ebdc5 100644
---- a/source/lib/common/stringize_arg.hpp
-+++ b/source/lib/common/stringize_arg.hpp
-@@ -25,7 +25,7 @@
- #include "lib/common/container/small_vector.hpp"
- #include "lib/common/mpl.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <cstdint>
-diff --git a/source/lib/output/format_path.cpp b/source/lib/output/format_path.cpp
-index 19d6f14737..9e5816903f 100644
---- a/source/lib/output/format_path.cpp
-+++ b/source/lib/output/format_path.cpp
-@@ -35,7 +35,7 @@
- 
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <linux/limits.h>
- #include <unistd.h>
-diff --git a/source/lib/output/generatePerfetto.cpp b/source/lib/output/generatePerfetto.cpp
-index 7935aae95a..998f05281f 100644
---- a/source/lib/output/generatePerfetto.cpp
-+++ b/source/lib/output/generatePerfetto.cpp
-@@ -33,7 +33,7 @@
- #include <rocprofiler-sdk/cxx/operators.hpp>
- #include <rocprofiler-sdk/cxx/perfetto.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <atomic>
- #include <future>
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
-diff --git a/source/lib/output/output_stream.cpp b/source/lib/output/output_stream.cpp
-index 7c1307e5e7..fbfffe5014 100644
---- a/source/lib/output/output_stream.cpp
-+++ b/source/lib/output/output_stream.cpp
-@@ -25,7 +25,6 @@
- #include "lib/common/filesystem.hpp"
- #include "lib/common/logging.hpp"
- 
--#include <fmt/core.h>
- #include <fmt/format.h>
- 
- #include <string_view>
-diff --git a/source/lib/rocprofiler-sdk-rocpd/sql.cpp b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-index b052ec51c3..7fd5421fe3 100644
---- a/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-+++ b/source/lib/rocprofiler-sdk-rocpd/sql.cpp
-@@ -35,7 +35,7 @@
- 
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <dlfcn.h>
-diff --git a/source/lib/rocprofiler-sdk-tool/config.cpp b/source/lib/rocprofiler-sdk-tool/config.cpp
-index f172d74c1b..35fff5b170 100644
---- a/source/lib/rocprofiler-sdk-tool/config.cpp
-+++ b/source/lib/rocprofiler-sdk-tool/config.cpp
-@@ -34,7 +34,7 @@
- 
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <linux/limits.h>
- #include <unistd.h>
-diff --git a/source/lib/rocprofiler-sdk-tool/tool.cpp b/source/lib/rocprofiler-sdk-tool/tool.cpp
-index e36582550d..6ddb2274e5 100644
---- a/source/lib/rocprofiler-sdk-tool/tool.cpp
-+++ b/source/lib/rocprofiler-sdk-tool/tool.cpp
-@@ -78,7 +78,7 @@
- #include <rocprofiler-sdk/cxx/hash.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <time.h>
-diff --git a/source/lib/rocprofiler-sdk/agent.cpp b/source/lib/rocprofiler-sdk/agent.cpp
-index fe5af0c1d6..89b912b822 100644
---- a/source/lib/rocprofiler-sdk/agent.cpp
-+++ b/source/lib/rocprofiler-sdk/agent.cpp
-@@ -34,7 +34,6 @@
- #include <rocprofiler-sdk/fwd.h>
- #include <rocprofiler-sdk/cxx/details/tokenize.hpp>
- 
--#include <fmt/core.h>
- #include <fmt/format.h>
- #include <fmt/ranges.h>
- #include <hsa/hsa.h>
-diff --git a/source/lib/rocprofiler-sdk/aql/helpers.cpp b/source/lib/rocprofiler-sdk/aql/helpers.cpp
-index 35842b1233..eaf7f5dd2a 100644
---- a/source/lib/rocprofiler-sdk/aql/helpers.cpp
-+++ b/source/lib/rocprofiler-sdk/aql/helpers.cpp
-@@ -30,7 +30,7 @@
- 
- #include <rocprofiler-sdk/fwd.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- namespace rocprofiler
- {
-diff --git a/source/lib/rocprofiler-sdk/aql/packet_construct.cpp b/source/lib/rocprofiler-sdk/aql/packet_construct.cpp
-index 3417bd090d..e51f103ff5 100644
---- a/source/lib/rocprofiler-sdk/aql/packet_construct.cpp
-+++ b/source/lib/rocprofiler-sdk/aql/packet_construct.cpp
-@@ -24,7 +24,7 @@
- #include "lib/common/logging.hpp"
- #include "lib/rocprofiler-sdk/hsa/details/fmt.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <hsa/hsa_ext_amd.h>
- #include "glog/logging.h"
- 
-diff --git a/source/lib/rocprofiler-sdk/counters.cpp b/source/lib/rocprofiler-sdk/counters.cpp
-index 96667ee75e..026dcab909 100644
---- a/source/lib/rocprofiler-sdk/counters.cpp
-+++ b/source/lib/rocprofiler-sdk/counters.cpp
-@@ -41,7 +41,7 @@
- #include <rocprofiler-sdk/cxx/constants.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- namespace rocprofiler
- {
-diff --git a/source/lib/rocprofiler-sdk/counters/evaluate_ast.cpp b/source/lib/rocprofiler-sdk/counters/evaluate_ast.cpp
-index bbc3ea1a95..61d9a6c492 100644
---- a/source/lib/rocprofiler-sdk/counters/evaluate_ast.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/evaluate_ast.cpp
-@@ -34,7 +34,7 @@
- #include <rocprofiler-sdk/fwd.h>
- #include <rocprofiler-sdk/rocprofiler.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <algorithm>
-diff --git a/source/lib/rocprofiler-sdk/counters/metrics.hpp b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-index 7915bc8805..a65b98f6ad 100644
---- a/source/lib/rocprofiler-sdk/counters/metrics.hpp
-+++ b/source/lib/rocprofiler-sdk/counters/metrics.hpp
-@@ -25,7 +25,7 @@
- #include <rocprofiler-sdk/agent.h>
- #include <rocprofiler-sdk/fwd.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- #include <hsa/hsa_ven_amd_aqlprofile.h>
- 
-diff --git a/source/lib/rocprofiler-sdk/counters/parser/raw_ast.hpp b/source/lib/rocprofiler-sdk/counters/parser/raw_ast.hpp
-index 2f1d6f4dd4..ff5ea7abd9 100644
---- a/source/lib/rocprofiler-sdk/counters/parser/raw_ast.hpp
-+++ b/source/lib/rocprofiler-sdk/counters/parser/raw_ast.hpp
-@@ -26,7 +26,7 @@
- #include "lib/common/utility.hpp"
- #include "lib/rocprofiler-sdk/counters/id_decode.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <map>
-diff --git a/source/lib/rocprofiler-sdk/counters/parser/scanner.cpp b/source/lib/rocprofiler-sdk/counters/parser/scanner.cpp
-index 57acd7186d..c08171e866 100644
---- a/source/lib/rocprofiler-sdk/counters/parser/scanner.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/parser/scanner.cpp
-@@ -470,7 +470,7 @@ int        yy_flex_debug = 0;
- char* yytext;
- #line 1 "scanner.l"
- #line 4 "scanner.l"
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include "parser.h"
- #include "raw_ast.hpp"
-diff --git a/source/lib/rocprofiler-sdk/counters/parser/scanner.l b/source/lib/rocprofiler-sdk/counters/parser/scanner.l
-index a1f7edf7ea..196bf2c3a1 100644
---- a/source/lib/rocprofiler-sdk/counters/parser/scanner.l
-+++ b/source/lib/rocprofiler-sdk/counters/parser/scanner.l
-@@ -1,7 +1,7 @@
- %option noyywrap nodefault yylineno nounput
- 
- %{
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include "raw_ast.hpp"
- #include "parser.h"
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/core.cpp b/source/lib/rocprofiler-sdk/counters/tests/core.cpp
-index 5ecbf5e3cc..61d2721c87 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/core.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/core.cpp
-@@ -41,7 +41,7 @@
- #include <rocprofiler-sdk/rocprofiler.h>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-index d82a6ec40b..514e129ad3 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/device_counting.cpp
-@@ -38,7 +38,7 @@
- #include <rocprofiler-sdk/registration.h>
- #include <rocprofiler-sdk/rocprofiler.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-index 22fcda9bf7..6583ae0897 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/dimension.cpp
-@@ -38,7 +38,7 @@
- #include <rocprofiler-sdk/registration.h>
- #include <rocprofiler-sdk/rocprofiler.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
-diff --git a/source/lib/rocprofiler-sdk/counters/tests/evaluate_ast_test.cpp b/source/lib/rocprofiler-sdk/counters/tests/evaluate_ast_test.cpp
-index b7aca0c638..40c4c88bbf 100644
---- a/source/lib/rocprofiler-sdk/counters/tests/evaluate_ast_test.cpp
-+++ b/source/lib/rocprofiler-sdk/counters/tests/evaluate_ast_test.cpp
-@@ -28,7 +28,7 @@
- 
- #include <rocprofiler-sdk/fwd.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <gtest/gtest.h>
- 
- #include <algorithm>
-diff --git a/source/lib/rocprofiler-sdk/hip/utils.hpp b/source/lib/rocprofiler-sdk/hip/utils.hpp
-index 53916cbb5d..360577a5e8 100644
---- a/source/lib/rocprofiler-sdk/hip/utils.hpp
-+++ b/source/lib/rocprofiler-sdk/hip/utils.hpp
-@@ -29,7 +29,7 @@
- #include "lib/rocprofiler-sdk/hip/details/format.hpp"
- #include "lib/rocprofiler-sdk/hip/details/ostream.hpp"
- 
--#include "fmt/core.h"
-+#include "fmt/format.h"
- #include "fmt/ranges.h"
- 
- #include <sstream>
-diff --git a/source/lib/rocprofiler-sdk/hsa/agent_cache.cpp b/source/lib/rocprofiler-sdk/hsa/agent_cache.cpp
-index 196a122abc..251ddaf75c 100644
---- a/source/lib/rocprofiler-sdk/hsa/agent_cache.cpp
-+++ b/source/lib/rocprofiler-sdk/hsa/agent_cache.cpp
-@@ -24,7 +24,7 @@
- #include "lib/common/environment.hpp"
- #include "lib/common/logging.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <stdexcept>
- 
- #include "lib/rocprofiler-sdk/context/context.hpp"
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
-diff --git a/source/lib/rocprofiler-sdk/hsa/utils.hpp b/source/lib/rocprofiler-sdk/hsa/utils.hpp
-index 004cb466b9..1560ef6a9e 100644
---- a/source/lib/rocprofiler-sdk/hsa/utils.hpp
-+++ b/source/lib/rocprofiler-sdk/hsa/utils.hpp
-@@ -27,7 +27,7 @@
- #include "lib/common/stringize_arg.hpp"
- #include "lib/rocprofiler-sdk/hsa/details/fmt.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_ext_amd.h>
-diff --git a/source/lib/rocprofiler-sdk/kfd/kfd.cpp b/source/lib/rocprofiler-sdk/kfd/kfd.cpp
-index 83fef31bbc..fdeb6f9bd5 100644
---- a/source/lib/rocprofiler-sdk/kfd/kfd.cpp
-+++ b/source/lib/rocprofiler-sdk/kfd/kfd.cpp
-@@ -40,7 +40,7 @@
- #include <rocprofiler-sdk/hsa/api_id.h>
- #include <rocprofiler-sdk/hsa/table_id.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- 
- #include <sys/poll.h>
- #include <unistd.h>
-diff --git a/source/lib/rocprofiler-sdk/marker/utils.hpp b/source/lib/rocprofiler-sdk/marker/utils.hpp
-index c0dd168575..4a50b91d83 100644
---- a/source/lib/rocprofiler-sdk/marker/utils.hpp
-+++ b/source/lib/rocprofiler-sdk/marker/utils.hpp
-@@ -28,7 +28,7 @@
- #include "lib/common/mpl.hpp"
- #include "lib/common/stringize_arg.hpp"
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <sstream>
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
-diff --git a/source/lib/rocprofiler-sdk/ompt/utils.hpp b/source/lib/rocprofiler-sdk/ompt/utils.hpp
-index 32da94c011..29f3780448 100644
---- a/source/lib/rocprofiler-sdk/ompt/utils.hpp
-+++ b/source/lib/rocprofiler-sdk/ompt/utils.hpp
-@@ -27,7 +27,7 @@
- 
- #include <rocprofiler-sdk/ompt/omp-tools.h>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <fmt/ranges.h>
- 
- #include <sstream>
-diff --git a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.hpp b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.hpp
-index 9652c8426c..736e6bc65f 100644
---- a/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.hpp
-+++ b/source/lib/rocprofiler-sdk/pc_sampling/parser/pc_record_interface.hpp
-@@ -31,7 +31,7 @@
- #include <rocprofiler-sdk/cxx/hash.hpp>
- #include <rocprofiler-sdk/cxx/operators.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <sys/types.h>
- #include <cassert>
- #include <condition_variable>
-diff --git a/source/lib/rocprofiler-sdk/rocdecode/utils.hpp b/source/lib/rocprofiler-sdk/rocdecode/utils.hpp
-index 996419c015..42e5bbe0fc 100644
---- a/source/lib/rocprofiler-sdk/rocdecode/utils.hpp
-+++ b/source/lib/rocprofiler-sdk/rocdecode/utils.hpp
-@@ -25,7 +25,7 @@
- #include "lib/common/stringize_arg.hpp"
- #include "lib/rocprofiler-sdk/rocdecode/details/format.hpp"
- 
--#include "fmt/core.h"
-+#include "fmt/format.h"
- #include "fmt/ranges.h"
- 
- #include <sstream>
-diff --git a/source/lib/rocprofiler-sdk/tests/agent.cpp b/source/lib/rocprofiler-sdk/tests/agent.cpp
-index e951160899..7f6689b73f 100644
---- a/source/lib/rocprofiler-sdk/tests/agent.cpp
-+++ b/source/lib/rocprofiler-sdk/tests/agent.cpp
-@@ -31,7 +31,7 @@
- #include <rocprofiler-sdk/cxx/operators.hpp>
- #include <rocprofiler-sdk/cxx/utility.hpp>
- 
--#include <fmt/core.h>
-+#include <fmt/format.h>
- #include <gtest/gtest.h>
- #include <hsa/hsa.h>
- #include <hsa/hsa_api_trace.h>
--- 
-2.55.0
-
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
index 395fc5edff9e..a93c5e93c4e3 100644
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
@@ -46,7 +46,7 @@
 # rocprofiler-sdk is the home of rocprofv3
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-sdk";
-  version = "7.2.3";
+  version = "7.2.4";
 
   outputs = [
     "out"
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocm-systems";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-SQjV1FnAgnK1LS5SiApgfvDSjB3AKpucja+PBZSmLvQ=";
+    hash = "sha256-7XCxu917Mgp3SQAKlTWj3ympgwOYW3aJFcOv/GhPk1c=";
     fetchSubmodules = true;
     sparseCheckout = [
       "projects/rocprofiler-sdk"
@@ -102,39 +102,41 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    (fetchpatch {
-      # [rocprofiler-sdk] Improve build with system libraries.
-      # https://github.com/ROCm/rocm-systems/pull/2319
-      # Merged in develop branch, but not yet in ROCm 7.2.1.
-      url = "https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7.patch";
-      hash = "sha256-PRmv8SI90jmO6MgJmk1DWf/WVmFy18nUTZClfOvI6a8=";
-      excludes = [ "external/fmt" ];
-      relative = "projects/rocprofiler-sdk";
-    })
-    (fetchpatch {
-      # Users/mkuriche/rocprofiler sdk fmt build fix memory header
-      url = "https://github.com/ROCm/rocm-systems/commit/36d9d33d90879bfbd406498011070ebd929a56b1.patch";
-      hash = "sha256-yRy5pmCX9hd4eeZIz/g3B5VFCL9idkEaGK+S5+2sOsk=";
-      relative = "projects/rocprofiler-sdk";
-    })
     (fetchpatch {
       # Fix missing amd_comgr linkage in pc-sampling integration test
       url = "https://github.com/ROCm/rocm-systems/commit/94a4595a5d02bc066f7a32e1b2134a99a5231213.patch";
       hash = "sha256-86Fx0bKL0pvXTwVN8QJL+yzCbMYkmMaKzcU4PYcW6ig=";
       relative = "projects/rocprofiler-sdk";
     })
-    # See https://github.com/ROCm/rocm-systems/pull/4721
-    # First change is separate and required to make the patches from that pull request
-    # apply cleanly. Its something that was changed on the develop branch, but requires
-    # more effort to backport.
-    ./0001-rocprofiler-sdk-rename-consumer-test-for-dependent-c.patch
-    ./0002-rocprofiler-sdk-add-missing-stl-headers.patch
-    ./0003-rocprofiler-sdk-add-missing-rocprofiler-sdk-rocprofi.patch
-    ./0004-rocprofiler-sdk-fix-find_package-dependency-scoping-.patch
-    ./0005-rocprofiler-sdk-allow-using-system-elfio-dependency.patch
-    ./0006-rocprofiler-sdk-allow-using-system-otf2-dependency.patch
-    ./0007-rocprofiler-sdk-Allow-using-system-json-dependency.patch
-    ./0008-rocprofiler-sdk-stop-manually-setting-warning-flags-.patch
+  ]
+  ++ [
+    # Just the missing CPackComponent reference sourced from this commit:
+    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7
+    ./0001-fix-missing-CPackComponent-cmake-include.patch
+  ]
+  ++ [
+    # Can be removed when a release contains the changes found in this pr:
+    # https://github.com/ROCm/rocm-systems/pull/4721
+    ./0002-allow-using-system-yaml-dependency.patch
+    ./0003-allow-using-system-elfio-dependency.patch
+    ./0004-allow-using-system-otf2-dependency.patch
+    ./0005-allow-using-system-json-dependency.patch
+    ./0006-fix-amd-comgr-resolution.patch
+  ]
+  ++ [
+    # Sourced from several commits that address issues with fmt, dropping conflicting changes no longer needed to build
+    # https://github.com/ROCm/rocm-systems/commit/36d9d33d90879bfbd406498011070ebd929a56b1
+    # https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a
+    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7 (just the fmt changes)
+    ./0007-fix-missing-includes-and-api-changes-with-fmt-v12.2..patch
+  ]
+  ++ [
+    # One new import failure added to source commit:
+    # https://github.com/ROCm/rocm-systems/pull/4721/changes/f7f24a54cbe55425fbefc87c7a3d0f4c85224948
+    # which is also part of https://github.com/ROCm/rocm-systems/pull/4721
+    ./0008-fix-compilation-errors-from-missing-includes.patch
+  ]
+  ++ [
     # Prevent a segfault on `import torch` (and other consumers that link
     # librocprofiler-sdk for tracing) when OpenMP auto-discovers our
     # ompt_start_tool before glog is initialized. Upstream incidentally fixes
@@ -142,12 +144,6 @@ stdenv.mkDerivation (finalAttrs: {
     # "[rocprofiler-sdk] Migrate from glog to Abseil Logging (#4668)", which
     # is too invasive (40 files + new abseil submodule) to backport.
     ./0009-rocprofiler-sdk-guard-ompt-auto-start.patch
-
-    # fmt v12.2.0 changed the structure of fmt/core.h, so this switches uses of
-    # fmt/core.h to fmt/format.h. backport of the relevant parts of
-    # https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a
-    # as upstream has changed significantly since 7.2.3.
-    ./0010-fmt-12.2.0-format.h.patch
   ];
 
   postPatch = ''
@@ -196,6 +192,9 @@ stdenv.mkDerivation (finalAttrs: {
     # building tests or samples.
     (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
   ];
+  cxxCMakeFlags = [
+    "-Wno-unused-variable"
+  ];
 
   doCheck = false; # Requires GPU
 
@@ -221,6 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ROCm GPU performance analysis SDK";
     homepage = "https://github.com/ROCm/rocprofiler-sdk";
     license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
 })

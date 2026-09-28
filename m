From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dcgm: 4.3.1 -> 4.6.1
Date: Mon, 28 Sep 2026 04:39:02 +0000
Message-ID: <567739.patch.8c3c0f526fab@nixpkgs.nixlore.dev>
In-Reply-To: <567739@nixpkgs.nixlore.dev>
References: <567739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567739/commits/8c3c0f526fab068e56054518d700aef4758e6098
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the tagged v4.6.1 release (4.3.1 was an untagged rev).

Build against cudaPackages_13 (CUDA 13). CUDA 13 split the CRT headers
(crt/host_defines.h, pulled in by cudart's driver_types.h) out of cuda_nvcc
into their own cuda_crt package, so add cuda_crt to the redist set that
feeds the combined-headers dir (it stays build-time only, excluded from the
runtime closure via disallowedReferences).

Regenerate all patches against 4.6.1, which refactored substantially:
- remove-cuda-11.patch -> remove-non-cuda13.patch: upstream now builds
  plugins/proftesters for CUDA 11, 12 and 13; nixpkgs only wires up
  cudaPackages_13, so strip both the 11 and 12 build targets, restrict
  FindCuda's version list and SUPPORTED_CUDA_VERSIONS to 13, and re-point
  the test targets that hardcode ${CUDA12_INCLUDE_DIR} at ${CUDA13_INCLUDE_DIR}.
- drop-lfs-prebuilt-binaries.patch: DCGM ships prebuilt helper binaries
  (mnubergemm, nvbandwidth) and a vendored libcurand via Git LFS;
  fetchFromGitHub does not resolve LFS, leaving only pointer stubs, so drop
  the install rules that would install and RPATH-patch these absent blobs.
- dynamic-libs.patch: point FindJsoncpp at the shared jsoncpp_lib target
  (and the targets that link jsoncpp_static directly), and FindLibevent
  at shared (.so) libraries.
- fix-gcc15.patch: fix the EntityListHelpers iterator member typo and add
  a missing <unistd.h> include to gettid.h (needed for gettid() on
  glibc >= 2.30); the missing <algorithm>/<optional> includes are fixed
  upstream.
- fix-paths.patch: re-map the hardcoded FHS paths (lshw, lscpu, mpirun,
  nvvs and plugin libexec dirs) that moved in 4.6.1, plus the coreutils
  binaries (echo/false/sleep/true) that new unit tests exec directly.

Also disable two new PermissionCheck unit tests that assert ownership of
FHS system files (/usr/bin/ls, /etc/passwd), which the sandbox lacks.

https://github.com/NVIDIA/DCGM/releases/tag/v4.6.1

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../dc/dcgm/drop-lfs-prebuilt-binaries.patch  | 170 +++++
 pkgs/by-name/dc/dcgm/dynamic-libs.patch       |  92 ++-
 pkgs/by-name/dc/dcgm/fix-gcc15.patch          |  48 +-
 pkgs/by-name/dc/dcgm/fix-paths.patch          | 195 +++---
 pkgs/by-name/dc/dcgm/package.nix              |  27 +-
 pkgs/by-name/dc/dcgm/remove-cuda-11.patch     | 289 ---------
 pkgs/by-name/dc/dcgm/remove-non-cuda13.patch  | 595 ++++++++++++++++++
 7 files changed, 958 insertions(+), 458 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcgm/drop-lfs-prebuilt-binaries.patch
 delete mode 100644 pkgs/by-name/dc/dcgm/remove-cuda-11.patch
 create mode 100644 pkgs/by-name/dc/dcgm/remove-non-cuda13.patch

diff --git a/pkgs/by-name/dc/dcgm/drop-lfs-prebuilt-binaries.patch b/pkgs/by-name/dc/dcgm/drop-lfs-prebuilt-binaries.patch
new file mode 100644
index 000000000000..00da5ddd281f
--- /dev/null
+++ b/pkgs/by-name/dc/dcgm/drop-lfs-prebuilt-binaries.patch
@@ -0,0 +1,170 @@
+diff --git a/modules/mndiag/CMakeLists.txt b/modules/mndiag/CMakeLists.txt
+index e5e19c5..d7048ab 100644
+--- a/modules/mndiag/CMakeLists.txt
++++ b/modules/mndiag/CMakeLists.txt
+@@ -95,145 +95,3 @@ target_link_libraries(dcgmmodulemndiag
+ target_sources(dcgmmodulemndiag
+     PRIVATE
+         ${SRCS})
+-
+-install(CODE "
+-    file(INSTALL
+-        DESTINATION \"$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12\"
+-        TYPE SHARED_LIBRARY
+-        FILES \"${CMAKE_CURRENT_SOURCE_DIR}/cuda12/${CMAKE_SYSTEM_PROCESSOR}/libcurand.so.10.3.10.19\")
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10.3.10.19 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10 libcurand.so
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E make_directory updated
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+- 
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink ../libcurand.so.10.3.10.19 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12/updated\"
+-        COMMAND_ERROR_IS_FATAL ANY)"
+-    COMPONENT Cuda12)
+-
+-install(
+-    PROGRAMS cuda12/${CMAKE_SYSTEM_PROCESSOR}/mnubergemm
+-    DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12/"
+-    COMPONENT Multinode_Cuda12)
+-
+-install(CODE "
+-    file(RPATH_CHANGE
+-        FILE \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/datacenter-gpu-manager-4/plugins/cuda12/mnubergemm\"
+-        OLD_RPATH \"::::::::::::::::::::::::::::::::::::::::::::::::::::\"
+-        NEW_RPATH \"$ORIGIN:$ORIGIN/../../../../${CMAKE_INSTALL_LIBDIR}\")"
+-    COMPONENT Multinode_Cuda12)
+-
+-install(CODE "
+-    file(INSTALL
+-        DESTINATION \"$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13\"
+-        TYPE SHARED_LIBRARY
+-        FILES \"${CMAKE_CURRENT_SOURCE_DIR}/cuda13/${CMAKE_SYSTEM_PROCESSOR}/libcurand.so.10.4.0.35\")
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10.4.0.35 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10 libcurand.so
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E make_directory updated
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink ../libcurand.so.10.4.0.35 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13/updated\"
+-        COMMAND_ERROR_IS_FATAL ANY)"
+-    COMPONENT Cuda13)
+-
+-install(
+-    PROGRAMS cuda13/${CMAKE_SYSTEM_PROCESSOR}/mnubergemm
+-    DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda13"
+-    COMPONENT Multinode_Cuda13)
+-
+-install(CODE "
+-    file(RPATH_CHANGE
+-        FILE \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/libexec/datacenter-gpu-manager-4/plugins/cuda13/mnubergemm\"
+-        OLD_RPATH \"::::::::::::::::::::::::::::::::::::::::::::::::::::\"
+-        NEW_RPATH \"$ORIGIN:$ORIGIN/../../../../${CMAKE_INSTALL_LIBDIR}\")"
+-    COMPONENT Multinode_Cuda13)
+-
+-install(
+-    PROGRAMS cuda12/${CMAKE_SYSTEM_PROCESSOR}/mnubergemm
+-    DESTINATION ${DCGM_TESTS_INSTALL_DIR}/apps/nvvs/plugins/cuda12
+-    COMPONENT Tests)
+-
+-install(
+-    PROGRAMS cuda13/${CMAKE_SYSTEM_PROCESSOR}/mnubergemm
+-    DESTINATION ${DCGM_TESTS_INSTALL_DIR}/apps/nvvs/plugins/cuda13
+-    COMPONENT Tests)
+-
+-install(CODE "
+-    file(INSTALL
+-        DESTINATION \"$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12\"
+-        TYPE SHARED_LIBRARY
+-        FILES \"${CMAKE_CURRENT_SOURCE_DIR}/cuda12/${CMAKE_SYSTEM_PROCESSOR}/libcurand.so.10.3.10.19\")
+-
+-    file(INSTALL
+-        DESTINATION \"$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda13\"
+-        TYPE SHARED_LIBRARY
+-        FILES \"${CMAKE_CURRENT_SOURCE_DIR}/cuda13/${CMAKE_SYSTEM_PROCESSOR}/libcurand.so.10.4.0.35\")
+-
+-    file(RPATH_CHANGE
+-        FILE \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12/mnubergemm\"
+-        OLD_RPATH \"::::::::::::::::::::::::::::::::::::::::::::::::::::\"
+-        NEW_RPATH \"$ORIGIN:$ORIGIN/../../../${DCGM_TESTS_ARCH}\")
+-
+-    file(RPATH_CHANGE
+-        FILE \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda13/mnubergemm\"
+-        OLD_RPATH \"::::::::::::::::::::::::::::::::::::::::::::::::::::\"
+-        NEW_RPATH \"$ORIGIN:$ORIGIN/../../../${DCGM_TESTS_ARCH}\")
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10.3.10.19 libcurand.so.10
+-        COMMAND \"${CMAKE_COMMAND}\" -E make_directory updated
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10 libcurand.so
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink ../libcurand.so.10.3.10.19 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12/updated\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10.4.0.35 libcurand.so.10
+-        COMMAND \"${CMAKE_COMMAND}\" -E make_directory updated
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda13\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink libcurand.so.10 libcurand.so
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda13\"
+-        COMMAND_ERROR_IS_FATAL ANY)
+-
+-    execute_process(
+-        COMMAND \"${CMAKE_COMMAND}\" -E create_symlink ../libcurand.so.10.4.0.35 libcurand.so.10
+-        WORKING_DIRECTORY \"\$ENV{DESTDIR}$<INSTALL_PREFIX>/${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda13/updated\"
+-        COMMAND_ERROR_IS_FATAL ANY)"
+-    COMPONENT Tests)
+diff --git a/nvvs/plugin_src/nvbandwidth/Cuda13/CMakeLists.txt b/nvvs/plugin_src/nvbandwidth/Cuda13/CMakeLists.txt
+index 7e90b2e..f3968a5 100644
+--- a/nvvs/plugin_src/nvbandwidth/Cuda13/CMakeLists.txt
++++ b/nvvs/plugin_src/nvbandwidth/Cuda13/CMakeLists.txt
+@@ -13,12 +13,4 @@
+ # limitations under the License.
+ define_plugin(NVBandwidth 13)
+ 
+-install(
+-    PROGRAMS "bin/${CMAKE_SYSTEM_PROCESSOR}/nvbandwidth"
+-    DESTINATION ${DCGM_NVVS_PLUGINS_INSTALL_DIR}/cuda13
+-    COMPONENT Cuda13)
+-
+-install(
+-    PROGRAMS "bin/${CMAKE_SYSTEM_PROCESSOR}/nvbandwidth"
+-    DESTINATION ${DCGM_TESTS_INSTALL_DIR}/apps/nvvs/plugins/cuda13
+-    COMPONENT Tests) 
+\ No newline at end of file
++ 
+\ No newline at end of file
diff --git a/pkgs/by-name/dc/dcgm/dynamic-libs.patch b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
index fcc544c75bed..83aa80e11371 100644
--- a/pkgs/by-name/dc/dcgm/dynamic-libs.patch
+++ b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
@@ -1,40 +1,70 @@
 diff --git a/cmake/FindJsoncpp.cmake b/cmake/FindJsoncpp.cmake
-index abedf7bb85..d7a52f5c7b 100644
+index 908dba4..261223a 100644
 --- a/cmake/FindJsoncpp.cmake
 +++ b/cmake/FindJsoncpp.cmake
-@@ -16,8 +16,8 @@
+@@ -16,10 +16,10 @@
  
- if (NOT TARGET JsonCpp::JsonCpp)
-     find_package(jsoncpp REQUIRED CONFIG)
+ find_package(jsoncpp REQUIRED CONFIG)
+ 
+-if (TARGET jsoncpp_static)
++if (TARGET jsoncpp_lib)
+     set(Jsoncpp_FOUND TRUE)
 -    set(JSONCPP_STATIC_LIBS jsoncpp_static)
 -    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp_static,INTERFACE_INCLUDE_DIRECTORIES>)
-+    set(JSONCPP_STATIC_LIBS jsoncpp)
-+    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp,INTERFACE_INCLUDE_DIRECTORIES>)
- endif()
- # set(Jsoncpp_PATH_PREFIXES /usr/local "${Jsoncpp_ROOT}" "$ENV{HOME}")
- # foreach(prefix ${Jsoncpp_PATH_PREFIXES})
++    set(JSONCPP_STATIC_LIBS jsoncpp_lib)
++    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp_lib,INTERFACE_INCLUDE_DIRECTORIES>)
+     mark_as_advanced(JSONCPP_INCLUDE_PATH JSONCPP_STATIC_LIBS)
+ else()
+     set(Jsoncpp_FOUND FALSE)
 diff --git a/cmake/FindLibevent.cmake b/cmake/FindLibevent.cmake
-index 354d6f9b99..38aca9534e 100644
+index 93ef27c..28d4555 100644
 --- a/cmake/FindLibevent.cmake
 +++ b/cmake/FindLibevent.cmake
-@@ -26,16 +26,12 @@
- endforeach()
- 
- find_path(LIBEVENT_INCLUDE_DIR evhttp.h event.h PATHS ${Libevent_INCLUDE_PATHS})
--find_library(LIBEVENT_STATIC_LIB NAMES libevent.a libevent_core.a libevent_extra.a PATHS ${Libevent_LIB_PATHS})
--find_library(LIBEVENT_PTHREAD_STATIC_LIB NAMES libevent_pthreads.a PATHS ${Libevent_LIB_PATHS})
-+find_library(LIBEVENT_STATIC_LIB NAMES libevent.so libevent_core.so libevent_extra.so PATHS ${Libevent_LIB_PATHS})
-+find_library(LIBEVENT_PTHREAD_STATIC_LIB NAMES libevent_pthreads.so PATHS ${Libevent_LIB_PATHS})
- 
--if (LIBEVENT_INCLUDE_DIR AND LIBEVENT_STATIC_LIB AND LIBEVENT_PTHREAD_STATIC_LIB)
-+if (LIBEVENT_INCLUDE_DIR AND LIBEVENT_STATIC_LIB)
-     set(Libevent_FOUND TRUE)
--    add_library(libevent_event_static STATIC IMPORTED)
--    set_target_properties(libevent_event_static PROPERTIES IMPORTED_LOCATION ${LIBEVENT_STATIC_LIB})
--    add_library(libevent_event_pthread STATIC IMPORTED)
--    set_target_properties(libevent_event_pthread PROPERTIES IMPORTED_LOCATION ${LIBEVENT_PTHREAD_STATIC_LIB})
--    set(LIBEVENT_STATIC_LIBS libevent_event_static libevent_event_pthread)
-+    set(LIBEVENT_STATIC_LIBS ${LIBEVENT_STATIC_LIB} ${LIBEVENT_PTHREAD_STATIC_LIB})
- else ()
-     set(Libevent_FOUND FALSE)
- endif ()
+@@ -28,7 +28,7 @@ if (Libevent_INCLUDE_DIR)
+     # TODO: Add dispatching based on ``Libevent_USE_STATIC_LIBS`` variable
+ 
+     set(_Libevent_LIBRARY_PREFIX ${CMAKE_STATIC_LIBRARY_PREFIX})
+-    set(_Libevent_LIBRARY_SUFFIX ${CMAKE_STATIC_LIBRARY_SUFFIX})
++    set(_Libevent_LIBRARY_SUFFIX ${CMAKE_SHARED_LIBRARY_SUFFIX})
+ 
+     find_library(Libevent_core_LIBRARY
+         NAMES ${_Libevent_LIBRARY_PREFIX}event_core${_Libevent_LIBRARY_SUFFIX}
+diff --git a/common/CMakeLists.txt b/common/CMakeLists.txt
+index d4b5ae0..2997ac0 100644
+--- a/common/CMakeLists.txt
++++ b/common/CMakeLists.txt
+@@ -110,7 +110,7 @@ target_sources(dcgm_common PRIVATE
+     EnvConfig.cpp)
+ 
+ target_link_libraries(dcgm_common PUBLIC
+-    jsoncpp_static
++    jsoncpp_lib
+     childprocess
+     buildinfo_objects
+     common_interface
+diff --git a/nvvs/plugin_src/test_common/CMakeLists.txt b/nvvs/plugin_src/test_common/CMakeLists.txt
+index 2326fc7..dd6e472 100644
+--- a/nvvs/plugin_src/test_common/CMakeLists.txt
++++ b/nvvs/plugin_src/test_common/CMakeLists.txt
+@@ -23,7 +23,7 @@ target_include_directories(testing_cuda_stubs
+ target_link_libraries(testing_cuda_stubs
+     PUBLIC
+         nvvs_interface
+-        jsoncpp_static
++        jsoncpp_lib
+     PRIVATE
+         nvvs_plugins_common_interface)
+ 
+diff --git a/nvvs/plugin_src/CMakeLists.txt b/nvvs/plugin_src/CMakeLists.txt
+index 5fc9aa9..bf40981 100644
+--- a/nvvs/plugin_src/CMakeLists.txt
++++ b/nvvs/plugin_src/CMakeLists.txt
+@@ -13,7 +13,7 @@
+ # limitations under the License.
+ 
+ target_include_directories(nvvs_plugins_interface INTERFACE include)
+-target_link_libraries(nvvs_plugins_interface INTERFACE jsoncpp_static)
++target_link_libraries(nvvs_plugins_interface INTERFACE jsoncpp_lib)
+ 
+ macro(declare_nvvs_plugin plugin_name dirpath)
+     target_include_directories(nvvs_plugins_${plugin_name}_interface INTERFACE ${dirpath})
diff --git a/pkgs/by-name/dc/dcgm/fix-gcc15.patch b/pkgs/by-name/dc/dcgm/fix-gcc15.patch
index d764ece57c44..c94b46e39a6f 100644
--- a/pkgs/by-name/dc/dcgm/fix-gcc15.patch
+++ b/pkgs/by-name/dc/dcgm/fix-gcc15.patch
@@ -1,32 +1,8 @@
-diff --git a/common/CudaLib/mock/CudaLibMock.cpp b/common/CudaLib/mock/CudaLibMock.cpp
-index f79a74b..a3a43e9 100644
---- a/common/CudaLib/mock/CudaLibMock.cpp
-+++ b/common/CudaLib/mock/CudaLibMock.cpp
-@@ -15,6 +15,7 @@
-  */
- 
- #include "CudaLibMock.h"
-+#include <algorithm>
- 
- #include <fmt/format.h>
- #include <stdexcept>
-diff --git a/common/DcgmStringHelpers.cpp b/common/DcgmStringHelpers.cpp
-index 8bf1f05..5f72267 100644
---- a/common/DcgmStringHelpers.cpp
-+++ b/common/DcgmStringHelpers.cpp
-@@ -14,6 +14,7 @@
-  * limitations under the License.
-  */
- #include "DcgmStringHelpers.h"
-+#include <algorithm>
- 
- #include <cstring>
- #include <set>
 diff --git a/common/EntityListHelpers.cpp b/common/EntityListHelpers.cpp
-index a10bb1b..6f65efa 100644
+index 570e2b0..99894ed 100644
 --- a/common/EntityListHelpers.cpp
 +++ b/common/EntityListHelpers.cpp
-@@ -98,7 +98,7 @@ struct EntityMapTypedIterator
+@@ -267,7 +267,7 @@ struct EntityMapTypedIterator
  
      bool operator==(EntityMapTypedIterator const &other) const
      {
@@ -35,15 +11,15 @@ index a10bb1b..6f65efa 100644
      }
  
      template <typename Y>
-diff --git a/nvvs/include/IgnoreErrorCodesHelper.h b/nvvs/include/IgnoreErrorCodesHelper.h
-index 4c94581..4e101ea 100644
---- a/nvvs/include/IgnoreErrorCodesHelper.h
-+++ b/nvvs/include/IgnoreErrorCodesHelper.h
-@@ -18,6 +18,7 @@
+diff --git a/common/gettid.h b/common/gettid.h
+index f441925..1dd5844 100644
+--- a/common/gettid.h
++++ b/common/gettid.h
+@@ -17,6 +17,7 @@
+ #pragma once
  
- #include "DcgmGroupEntityPairHelpers.h"
- #include "DcgmStringHelpers.h"
-+#include <optional>
+ #include <sys/types.h>
++#include <unistd.h>
  
- #include <exception>
- #include <map>
+ #if !defined(_GNU_SOURCE) || !defined(__GLIBC__) || (__GLIBC__ < 2) || (__GLIBC__ == 2 && __GLIBC_MINOR__ < 30)
+ /**
diff --git a/pkgs/by-name/dc/dcgm/fix-paths.patch b/pkgs/by-name/dc/dcgm/fix-paths.patch
index 86581f406986..54535e5b96b3 100644
--- a/pkgs/by-name/dc/dcgm/fix-paths.patch
+++ b/pkgs/by-name/dc/dcgm/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/common/LsHw.cpp b/common/LsHw.cpp
-index 8d0f35cd89..12fe26957f 100644
+index f657505..0375b46 100644
 --- a/common/LsHw.cpp
 +++ b/common/LsHw.cpp
-@@ -145,7 +145,7 @@
+@@ -141,7 +141,7 @@ std::optional<std::string> LsHw::Exec() const
  {
      static std::string const cmd = "lshw -json";
      std::string cmdOutput;
@@ -11,18 +11,58 @@ index 8d0f35cd89..12fe26957f 100644
  
      dcgmReturn_t result = DCGM_ST_OK;
      for (auto const &prefix : cmdPathPrefix)
-@@ -162,4 +162,4 @@
+diff --git a/common/tests/DcgmUtilitiesTests.cpp b/common/tests/DcgmUtilitiesTests.cpp
+index c1e2d9e..d86e9c8 100644
+--- a/common/tests/DcgmUtilitiesTests.cpp
++++ b/common/tests/DcgmUtilitiesTests.cpp
+@@ -273,7 +273,7 @@ TEST_CASE("Utils: RunCmdAndGetOutputWithTimeout")
+         std::string output;
+ 
+         auto result
+-            = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("/bin/echo dcgm", output, std::chrono::seconds { 1 });
++            = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("@coreutils@/bin/echo dcgm", output, std::chrono::seconds { 1 });
+ 
+         REQUIRE(result == DCGM_ST_OK);
+         REQUIRE(output == "dcgm\n");
+@@ -283,7 +283,7 @@ TEST_CASE("Utils: RunCmdAndGetOutputWithTimeout")
+     {
+         std::string output;
+ 
+-        auto result = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("/bin/false", output, std::chrono::seconds { 1 });
++        auto result = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("@coreutils@/bin/false", output, std::chrono::seconds { 1 });
+ 
+         REQUIRE(result == DCGM_ST_INIT_ERROR);
+     }
+@@ -293,7 +293,7 @@ TEST_CASE("Utils: RunCmdAndGetOutputWithTimeout")
+         std::string output;
+ 
+         auto result
+-            = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("/bin/sleep 1", output, std::chrono::milliseconds { 1 });
++            = DcgmNs::Utils::RunCmdAndGetOutputWithTimeout("@coreutils@/bin/sleep 1", output, std::chrono::milliseconds { 1 });
+ 
+         REQUIRE(result == DCGM_ST_TIMEOUT);
+     }
+@@ -306,13 +306,13 @@ TEST_CASE("Utils: RunCmdHelper wrappers")
+ 
+     SECTION("GIVEN helper wrapper WHEN command succeeds without timeout THEN output is returned")
+     {
+-        REQUIRE(helper.RunCmdAndGetOutput("/bin/echo wrapper", output) == DCGM_ST_OK);
++        REQUIRE(helper.RunCmdAndGetOutput("@coreutils@/bin/echo wrapper", output) == DCGM_ST_OK);
+         CHECK(output == "wrapper\n");
      }
  
-     return cmdOutput;
--}
-\ No newline at end of file
-+}
+     SECTION("GIVEN helper wrapper WHEN command succeeds with timeout THEN output is returned")
+     {
+-        REQUIRE(helper.RunCmdAndGetOutputWithTimeout("/bin/echo timed", output, std::chrono::seconds { 1 })
++        REQUIRE(helper.RunCmdAndGetOutputWithTimeout("@coreutils@/bin/echo timed", output, std::chrono::seconds { 1 })
+                 == DCGM_ST_OK);
+         CHECK(output == "timed\n");
+     }
 diff --git a/common/tests/LsHwTests.cpp b/common/tests/LsHwTests.cpp
-index edb65e599e..5950fb8d9e 100644
+index 9e083e3..1e7d04a 100644
 --- a/common/tests/LsHwTests.cpp
 +++ b/common/tests/LsHwTests.cpp
-@@ -609,7 +609,7 @@
+@@ -626,7 +626,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -31,7 +71,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -626,7 +626,7 @@
+@@ -643,7 +643,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -40,7 +80,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -642,7 +642,7 @@
+@@ -659,7 +659,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -49,7 +89,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -658,7 +658,7 @@
+@@ -675,7 +675,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -58,7 +98,16 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -673,7 +673,7 @@
+@@ -691,7 +691,7 @@ TEST_CASE("LsHw::GetCpuSerials")
+         std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
+         checker->MockIsRoot(true);
+         std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
+-        runCmdHelper->MockCmdOutput("/usr/bin/lshw -json", DCGM_ST_OK, lshwSingleNonNvidiaCpuAbridgedValidJson);
++        runCmdHelper->MockCmdOutput("@lshw@/bin/lshw -json", DCGM_ST_OK, lshwSingleNonNvidiaCpuAbridgedValidJson);
+ 
+         LsHw lshw;
+         lshw.SetEnvConfig(std::move(envConfig));
+@@ -708,7 +708,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -67,7 +116,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -687,7 +687,7 @@
+@@ -722,7 +722,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -76,7 +125,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -702,7 +702,7 @@
+@@ -737,7 +737,7 @@ TEST_CASE("LsHw::GetCpuSerials")
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
@@ -85,7 +134,7 @@ index edb65e599e..5950fb8d9e 100644
  
          LsHw lshw;
          lshw.SetChecker(std::move(checker));
-@@ -716,6 +716,7 @@
+@@ -751,6 +751,7 @@ TEST_CASE("LsHw::Exec")
  {
      SECTION("Will try /usr/sbin/")
      {
@@ -93,18 +142,11 @@ index edb65e599e..5950fb8d9e 100644
          std::unique_ptr<MockRunningUserChecker> checker = std::make_unique<MockRunningUserChecker>();
          checker->MockIsRoot(true);
          std::unique_ptr<MockRunCmdHelper> runCmdHelper = std::make_unique<MockRunCmdHelper>();
-@@ -730,4 +731,4 @@
-         REQUIRE(cpuSerials.value()[0] == "0x000000017820B1C80400000015FF81C0");
-         REQUIRE(cpuSerials.value()[1] == "0x000000017820B1C8040000000A0200C0");
-     }
--}
-\ No newline at end of file
-+}
 diff --git a/modules/diag/DcgmDiagManager.cpp b/modules/diag/DcgmDiagManager.cpp
-index d0a75dcede..ccd4347719 100644
+index 6da4a90..f860a5d 100644
 --- a/modules/diag/DcgmDiagManager.cpp
 +++ b/modules/diag/DcgmDiagManager.cpp
-@@ -253,7 +253,7 @@
+@@ -286,7 +286,7 @@ std::string DcgmDiagManager::GetNvvsBinPath()
      int result;
  
      // Default NVVS binary path
@@ -114,26 +156,24 @@ index d0a75dcede..ccd4347719 100644
      // Check for NVVS binary path enviroment variable
      value = std::getenv("NVVS_BIN_PATH");
 diff --git a/modules/mndiag/dcgm_mndiag_structs.hpp b/modules/mndiag/dcgm_mndiag_structs.hpp
-index 40e61a8fd0..7e43ce8bed 100644
+index 42e36a2..380fd1f 100644
 --- a/modules/mndiag/dcgm_mndiag_structs.hpp
 +++ b/modules/mndiag/dcgm_mndiag_structs.hpp
-@@ -33,8 +33,8 @@
+@@ -35,7 +35,7 @@ constexpr std::string_view ENV_SUPPORTED_SKUS    = "DCGM_MNDIAG_SUPPORTED_SKUS";
  constexpr std::string_view ENV_ALLOW_RUN_AS_ROOT = "DCGM_MPIRUN_ALLOW_RUN_AS_ROOT";
  
- // Default paths
--constexpr std::string_view DEFAULT_MPIRUN_PATH     = "/usr/bin/mpirun";
--constexpr std::string_view DEFAULT_MNUBERGEMM_PATH = "/usr/libexec/datacenter-gpu-manager-4/plugins/cuda12/mnubergemm";
-+constexpr std::string_view DEFAULT_MPIRUN_PATH     = "@mpi@/bin/mpirun";
-+constexpr std::string_view DEFAULT_MNUBERGEMM_PATH = "@dcgm_out@/libexec/datacenter-gpu-manager-4/plugins/cuda12/mnubergemm";
- } //namespace MnDiagConstants
+ //! Default paths
+-constexpr std::string_view DEFAULT_MPIRUN_PATH             = "/usr/bin/mpirun";
++constexpr std::string_view DEFAULT_MPIRUN_PATH             = "@mpi@/bin/mpirun";
+ constexpr std::array<std::string_view, 3> TRUSTED_IP_PATHS = { "/sbin/ip", "/usr/sbin/ip", "/bin/ip" };
  
- // Message types
+ //! Default CUDA versions
 diff --git a/modules/mndiag/tests/MnDiagManagerTests.cpp b/modules/mndiag/tests/MnDiagManagerTests.cpp
-index 40dbda3b72..5ec8dafa1c 100644
+index ed7eda9..6d11d2e 100644
 --- a/modules/mndiag/tests/MnDiagManagerTests.cpp
 +++ b/modules/mndiag/tests/MnDiagManagerTests.cpp
-@@ -2228,7 +2228,7 @@
-         mockStateMachine->SetMnubergemmPathCallback([&capturedPath](std::string const &path) { capturedPath = path; });
+@@ -2537,7 +2537,7 @@ TEST_CASE_METHOD(MnDiagManagerTests, "RunHeadNode Tests [mndiag]")
+             [&capturedStateMachinePath](std::string const &path) { capturedStateMachinePath = path; });
  
          // Set env to custom path
 -        std::string customPath = "/bin/true";
@@ -141,7 +181,7 @@ index 40dbda3b72..5ec8dafa1c 100644
          setenv(MnDiagConstants::ENV_MNUBERGEMM_PATH.data(), customPath.c_str(), 1);
  
          auto mockCoreProxy = std::make_unique<MockDcgmCoreProxy>();
-@@ -3112,7 +3112,7 @@
+@@ -3641,7 +3641,7 @@ TEST_CASE_METHOD(MnDiagManagerTests, "BroadcastRunParametersToRemoteNodes [mndia
      {
          // Save current environment state
          auto savedPath         = saveEnvVar(MnDiagConstants::ENV_MNUBERGEMM_PATH.data());
@@ -150,20 +190,24 @@ index 40dbda3b72..5ec8dafa1c 100644
          setenv(MnDiagConstants::ENV_MNUBERGEMM_PATH.data(), customPath.c_str(), 1);
  
          // Setup mock DCGM API with callback to inspect request
-@@ -3251,7 +3251,7 @@
-         auto savedPath = saveEnvVar(MnDiagConstants::ENV_MNUBERGEMM_PATH.data());
- 
-         // Use a known executable that exists
+diff --git a/modules/mndiag/tests/MnDiagMpiMnubergemmRunnerTests.cpp b/modules/mndiag/tests/MnDiagMpiMnubergemmRunnerTests.cpp
+index 5db3d31..b3809d7 100644
+--- a/modules/mndiag/tests/MnDiagMpiMnubergemmRunnerTests.cpp
++++ b/modules/mndiag/tests/MnDiagMpiMnubergemmRunnerTests.cpp
+@@ -1935,7 +1935,7 @@ TEST_CASE("MnDiagMpiMnubergemmRunner ResolveTestBinaryPath [mndiag]")
+     SECTION("Should use custom path when environment variable points to valid executable")
+     {
+         auto savedPath         = saveEnvVar(MnDiagConstants::ENV_MNUBERGEMM_PATH.data());
 -        std::string customPath = "/bin/true";
 +        std::string customPath = "@coreutils@/bin/true";
          setenv(MnDiagConstants::ENV_MNUBERGEMM_PATH.data(), customPath.c_str(), 1);
  
-         // Call the method and verify path
+         auto mockCoreProxy = std::make_unique<MockDcgmCoreProxy>();
 diff --git a/modules/mndiag/tests/MnDiagProcessUtilsTests.cpp b/modules/mndiag/tests/MnDiagProcessUtilsTests.cpp
-index 633e327c42..168ed91db2 100644
+index 914ee72..4991c0e 100644
 --- a/modules/mndiag/tests/MnDiagProcessUtilsTests.cpp
 +++ b/modules/mndiag/tests/MnDiagProcessUtilsTests.cpp
-@@ -71,7 +71,7 @@
+@@ -71,7 +71,7 @@ SCENARIO("Testing process management utilities")
      {
          // Start a long-running process
          DcgmNs::Common::Subprocess::ChildProcessBuilder builder;
@@ -172,18 +216,11 @@ index 633e327c42..168ed91db2 100644
  
          IoContext ioContext {};
          auto process = std::make_unique<DcgmNs::Common::Subprocess::ChildProcess>(builder.Build(ioContext));
-@@ -155,4 +155,4 @@
- 
-         REQUIRE(result.empty());
-     }
--}
-\ No newline at end of file
-+}
 diff --git a/modules/mndiag/tests/MpiRunnerTests.cpp b/modules/mndiag/tests/MpiRunnerTests.cpp
-index 526c80fd47..1e8596d3b7 100755
+index a4a601a..0c4d1ec 100644
 --- a/modules/mndiag/tests/MpiRunnerTests.cpp
 +++ b/modules/mndiag/tests/MpiRunnerTests.cpp
-@@ -60,7 +60,7 @@
+@@ -66,7 +66,7 @@ public:
  
      std::string GetMpiBinPath() const override
      {
@@ -192,7 +229,7 @@ index 526c80fd47..1e8596d3b7 100755
      }
  
  private:
-@@ -138,9 +138,9 @@
+@@ -144,9 +144,9 @@ TEST_CASE("MpiRunner process lifecycle with Wait")
          runner.ConstructMpiCommand(&config);
  
          // Verify command construction
@@ -204,18 +241,11 @@ index 526c80fd47..1e8596d3b7 100755
          REQUIRE(fullCommand.find("sleep 1") != std::string::npos);
          REQUIRE(fullCommand.find("Output from sleep process") != std::string::npos);
  
-@@ -244,4 +244,4 @@
-         // Test with invalid parameter (null pointer)
-         REQUIRE(runner.PopulateResponse(nullptr, nodeInfoMap_t()) == DCGM_ST_BADPARAM);
-     }
--}
-\ No newline at end of file
-+}
 diff --git a/modules/sysmon/DcgmCpuTopology.cpp b/modules/sysmon/DcgmCpuTopology.cpp
-index 786d3877fc..ccbeccc81d 100644
+index 786d387..ccbeccc 100644
 --- a/modules/sysmon/DcgmCpuTopology.cpp
 +++ b/modules/sysmon/DcgmCpuTopology.cpp
-@@ -136,7 +136,7 @@
+@@ -136,7 +136,7 @@ dcgmReturn_t DcgmCpuTopology::GetLscpuData()
  {
      static std::string cmd = "lscpu --json";
      std::string cmdOutput;
@@ -224,29 +254,14 @@ index 786d3877fc..ccbeccc81d 100644
  
      dcgmReturn_t result = DCGM_ST_OK;
      for (auto const &prefix : cmdPathPrefix)
-diff --git a/nvvs/plugin_src/nvbandwidth/NVBandwidthPlugin.cpp b/nvvs/plugin_src/nvbandwidth/NVBandwidthPlugin.cpp
-index 261bba4490..4d439ad452 100644
---- a/nvvs/plugin_src/nvbandwidth/NVBandwidthPlugin.cpp
-+++ b/nvvs/plugin_src/nvbandwidth/NVBandwidthPlugin.cpp
-@@ -238,7 +238,7 @@
-     std::vector<std::string> const search_paths
-         = { GetCurrentModuleLocation(),
-             fmt::format("./apps/nvvs/plugins/cuda{}", m_cudaDriverMajorVersion),
--            fmt::format("/usr/libexec/datacenter-gpu-manager-4/plugins/cuda{}", m_cudaDriverMajorVersion),
-+            fmt::format("@dcgm_out@/libexec/datacenter-gpu-manager-4/plugins/cuda{}", m_cudaDriverMajorVersion),
-             GetNvvsBinCheckPath(m_cudaDriverMajorVersion) };
-     std::stringstream path_buf;
- 
-diff --git a/testing/TestDiagManager.cpp b/testing/TestDiagManager.cpp
-index 8087123a49..a6333b3a3d 100644
---- a/testing/TestDiagManager.cpp
-+++ b/testing/TestDiagManager.cpp
-@@ -236,7 +236,7 @@
-     if (nvvsPathEnv)
-         nvvsBinPath = std::string(nvvsPathEnv) + "/nvvs";
-     else
--        nvvsBinPath = "/usr/libexec/datacenter-gpu-manager-4/nvvs";
-+        nvvsBinPath = "@dcgm_out@/libexec/datacenter-gpu-manager-4/nvvs";
- 
-     std::string diagResponseVersionArg = fmt::format("--response-version {}", dcgmDiagResponse_version12);
-     expected.push_back(nvvsBinPath + " --channel-fd 3 " + diagResponseVersionArg
+diff --git a/nvvs/plugin_src/common/PluginCommon.cpp b/nvvs/plugin_src/common/PluginCommon.cpp
+index 7492155..ec3d3bb 100644
+--- a/nvvs/plugin_src/common/PluginCommon.cpp
++++ b/nvvs/plugin_src/common/PluginCommon.cpp
+@@ -202,5 +202,5 @@ std::vector<std::string> GetDefaultSearchPaths(unsigned int cudaDriverMajorVersi
+              GetNvvsBinPath(cudaDriverMajorVersion, updatedPath),
+              fmt::format("./apps/nvvs/plugins/cuda{}{}", cudaDriverMajorVersion, updatedPath),
+              fmt::format(
+-                 "/usr/libexec/datacenter-gpu-manager-4/plugins/cuda{}{}", cudaDriverMajorVersion, updatedPath) };
++                 "@dcgm_out@/libexec/datacenter-gpu-manager-4/plugins/cuda{}{}", cudaDriverMajorVersion, updatedPath) };
+ }
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index 78240426d56c..9ccdc301d20e 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -10,9 +10,9 @@
   mpi,
   mpiCheckPhaseHook,
   ninja,
-  cudaPackages_12,
+  cudaPackages_13,
   boost186,
-  fmt_10,
+  fmt_12,
   git,
   jsoncpp,
   libevent,
@@ -30,7 +30,7 @@ let
   # The runtime closure, thankfully, is quite small as it does not
   # include the CUDA libraries.
   cudaPackageSets = [
-    cudaPackages_12
+    cudaPackages_13
   ];
 
   # Select needed redist packages from cudaPackages
@@ -39,6 +39,7 @@ let
     p: with p; [
       cccl
       cuda_cudart
+      cuda_crt
       cuda_nvcc
       cuda_nvml_dev
       libcublas
@@ -70,21 +71,20 @@ let
       ))
     ];
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dcgm";
-  version = "4.3.1"; # N.B: If you change this, be sure prometheus-dcgm-exporter supports this version.
+  version = "4.6.1"; # N.B: If you change this, be sure prometheus-dcgm-exporter supports this version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "DCGM";
-    # No tag for 4.3.1 yet.
-    #tag = "v${version}";
-    rev = "1477d8785e899ab3450fdff2b486102e9bed096b";
-    hash = "sha256-FebqG28aodENGLNBBbiGpckzzeuP+y44dCALtYnN1yU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Diru85WoWqbDnNRR/CIvUioJfxcVSJ6+kQ86MPhUGDs=";
   };
 
   patches = [
-    ./remove-cuda-11.patch
+    ./remove-non-cuda13.patch
+    ./drop-lfs-prebuilt-binaries.patch
     ./dynamic-libs.patch
     ./fix-gcc15.patch
     (replaceVars ./fix-paths.patch {
@@ -120,7 +120,7 @@ stdenv.mkDerivation {
     plog.dev
     tclap_1_4
 
-    fmt_10
+    fmt_12
     yaml-cpp
     jsoncpp
     libevent
@@ -149,6 +149,9 @@ stdenv.mkDerivation {
     # Test assumes plugins are installed relative to the binary with a
     # populated `cudaless/` directory
     "GetPluginCudalessDir returns cudaless directory in plugin directory"
+    # Ownership/permission checks against FHS system files absent from the sandbox.
+    "PermissionCheck: Valid executable"
+    "PermissionCheck: Not Executable"
   ];
 
   # Add our paths to the CMake flags so FindCuda.cmake can find them.
@@ -182,4 +185,4 @@ stdenv.mkDerivation {
     mainProgram = "dcgmi";
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/dc/dcgm/remove-cuda-11.patch b/pkgs/by-name/dc/dcgm/remove-cuda-11.patch
deleted file mode 100644
index 81a49ad0a888..000000000000
--- a/pkgs/by-name/dc/dcgm/remove-cuda-11.patch
+++ /dev/null
@@ -1,289 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 11317ae20f..7a6b1d5b75 100755
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -269,10 +269,8 @@
-     add_library(testing_dcgm_cublas_stubs STATIC)
- endif()
- 
--add_executable(BwChecker_11)
- add_executable(BwChecker_12)
- add_executable(dcgmi)
--add_executable(dcgmproftester11)
- add_executable(dcgmproftester12)
- add_executable(nv-hostengine)
- add_executable(nvvs)
-@@ -327,9 +325,7 @@
- add_library(childprocess STATIC)
- add_library(common_watch_objects STATIC)
- add_library(dcgm_common STATIC)
--add_library(dcgm_cuda_worker11 STATIC)
- add_library(dcgm_cuda_worker12 STATIC)
--add_library(dcgm_cuda_lib11 STATIC)
- add_library(dcgm_cuda_lib12 STATIC)
- add_library(dcgm_entity_types STATIC)
- add_library(dcgm_logging STATIC)
-@@ -342,7 +338,6 @@
- add_library(nvvs_without_main_objects OBJECT)
- add_library(nvvs_main_objects OBJECT)
- add_library(nvvs_plugins_common_objects OBJECT)
--add_library(pluginCudaCommon_11 STATIC)
- add_library(pluginCudaCommon_12 STATIC)
- add_library(remoteconn STATIC)
- add_library(sdk_nvml_essentials_objects STATIC)
-@@ -368,24 +363,16 @@
- add_library(dcgmmodulepolicy SHARED)
- add_library(dcgmmodulesysmon SHARED)
- 
--add_library(ContextCreate_11 SHARED)
- add_library(ContextCreate_12 SHARED)
--add_library(Diagnostic_11 SHARED)
- add_library(Diagnostic_12 SHARED)
--add_library(Memory_11 SHARED)
- add_library(Memory_12 SHARED)
--add_library(Memtest_11 SHARED)
- add_library(Memtest_12 SHARED)
- add_library(NVBandwidth_12 SHARED)
--add_library(Pcie_11 SHARED)
- add_library(Pcie_12 SHARED)
--add_library(TargetedPower_11 SHARED)
- add_library(TargetedPower_12 SHARED)
--add_library(TargetedStress_11 SHARED)
- add_library(TargetedStress_12 SHARED)
- 
- add_library(dcgm SHARED)
--add_library(dcgm_cublas_proxy11 SHARED)
- add_library(dcgm_cublas_proxy12 SHARED)
- add_library(pluginCommon SHARED)
- 
-@@ -395,20 +382,13 @@
- add_library(DCGM::dcgm ALIAS dcgm)
- 
- set_target_properties(
--    ContextCreate_11
-     ContextCreate_12
--    Diagnostic_11
-     Diagnostic_12
--    Memory_11
-     Memory_12
--    Memtest_11
-     Memtest_12
-     NVBandwidth_12
--    Pcie_11
-     Pcie_12
--    TargetedPower_11
-     TargetedPower_12
--    TargetedStress_11
-     TargetedStress_12
-     dcgm
-     dcgmmoduleconfig
-@@ -419,7 +399,6 @@
-     dcgmmodulenvswitch
-     dcgmmodulepolicy
-     dcgmmodulesysmon
--    dcgm_cublas_proxy11
-     dcgm_cublas_proxy12
-     pluginCommon
-     PROPERTIES
-@@ -433,7 +412,6 @@
-     RUNTIME_OUTPUT_DIRECTORY nvvs)
- 
- set_target_properties(
--    BwChecker_11
-     BwChecker_12
-     PROPERTIES
-         INSTALL_RPATH "${DCGM_RPATH}:$ORIGIN/../../../${DCGM_TESTS_ARCH}")
-@@ -441,27 +419,19 @@
- set_target_properties(dcgmi PROPERTIES RUNTIME_OUTPUT_DIRECTORY dcgmi)
- 
- set_target_properties(
--    ContextCreate_11
-     ContextCreate_12
--    Diagnostic_11
-     Diagnostic_12
--    Memory_11
-     Memory_12
--    Memtest_11
-     Memtest_12
-     NVBandwidth_12
--    Pcie_11
-     Pcie_12
--    TargetedPower_11
-     TargetedPower_12
--    TargetedStress_11
-     TargetedStress_12
-     nvml_injection
-     nvmli_public
-     nvvs_without_main_objects
-     nvvs_plugins_common_objects
-     pluginCommon
--    pluginCudaCommon_11
-     pluginCudaCommon_12
-     PROPERTIES
-         C_VISIBILITY_PRESET default
-@@ -594,18 +564,6 @@
-         COMPONENT Core)
- 
- install(
--    TARGETS
--        dcgm_cublas_proxy11
--        dcgmproftester11
--    LIBRARY
--        DESTINATION "${CMAKE_INSTALL_LIBDIR}"
--        COMPONENT Cuda11
--        NAMELINK_SKIP
--    RUNTIME
--        DESTINATION "${CMAKE_INSTALL_BINDIR}"
--        COMPONENT Cuda11)
--
--install(
-     TARGETS pluginCommon
-     LIBRARY
-         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cudaless"
-@@ -618,29 +576,6 @@
-     LIBRARY
-         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cudaless"
-         COMPONENT Core)
--
--install(
--    TARGETS
--        BwChecker_11
--        ContextCreate_11
--        Diagnostic_11
--        Memory_11
--        Memtest_11
--        Pcie_11
--        TargetedPower_11
--        TargetedStress_11
--    LIBRARY
--        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda11"
--        PERMISSIONS
--            OWNER_READ OWNER_WRITE OWNER_EXECUTE
--            GROUP_READ GROUP_EXECUTE
--            WORLD_READ WORLD_EXECUTE
--        COMPONENT Cuda11
--        NAMELINK_SKIP
--    RUNTIME
--        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda11"
--        COMPONENT Cuda11)
--
- install(
-     TARGETS
-         dcgm_cublas_proxy12
-@@ -686,7 +621,6 @@
- install(
-     TARGETS
-         dcgm
--        dcgm_cublas_proxy11
-         dcgm_cublas_proxy12
-         dcgmi
-         dcgmmoduleconfig
-@@ -697,7 +631,6 @@
-         dcgmmodulenvswitch
-         dcgmmodulepolicy
-         dcgmmodulesysmon
--        dcgmproftester11
-         dcgmproftester12
-         nv-hostengine
-         nvml_injection
-@@ -725,28 +658,6 @@
- 
- install(
-     TARGETS
--        BwChecker_11
--        ContextCreate_11
--        Diagnostic_11
--        Memory_11
--        Memtest_11
--        Pcie_11
--        TargetedPower_11
--        TargetedStress_11
--    LIBRARY
--        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda11"
--        PERMISSIONS
--            OWNER_READ OWNER_WRITE OWNER_EXECUTE
--            GROUP_READ GROUP_EXECUTE
--            WORLD_READ WORLD_EXECUTE
--        COMPONENT Tests
--        NAMELINK_SKIP
--    RUNTIME
--        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda11"
--        COMPONENT Tests)
--
--install(
--    TARGETS
-         BwChecker_12
-         ContextCreate_12
-         Diagnostic_12
-diff --git a/cmake/FindCuda.cmake b/cmake/FindCuda.cmake
-index 3c1769597a..cf3e54d332 100644
---- a/cmake/FindCuda.cmake
-+++ b/cmake/FindCuda.cmake
-@@ -94,10 +94,6 @@
- 
- endmacro()
- 
--if (NOT DEFINED CUDA11_INCLUDE_DIR)
--    load_cuda(11)
--endif()
--
- if (NOT DEFINED CUDA12_INCLUDE_DIR)
-     load_cuda(12)
- endif()
-diff --git a/common/CudaLib/CMakeLists.txt b/common/CudaLib/CMakeLists.txt
-index 0b2b0e0217..ea6fd17d8d 100644
---- a/common/CudaLib/CMakeLists.txt
-+++ b/common/CudaLib/CMakeLists.txt
-@@ -40,7 +40,6 @@
-         CudaLib.h)
- endmacro()
- 
--define_dcgm_cuda_lib(11)
- define_dcgm_cuda_lib(12)
- 
- target_include_directories(cuda_lib_base_interface INTERFACE
-diff --git a/common/CudaWorker/CMakeLists.txt b/common/CudaWorker/CMakeLists.txt
-index 958ace542f..f2c6ae748e 100644
---- a/common/CudaWorker/CMakeLists.txt
-+++ b/common/CudaWorker/CMakeLists.txt
-@@ -35,5 +35,4 @@
-         DcgmDgemm.cpp)
- endmacro()
- 
--define_dcgm_cuda_worker(11)
- define_dcgm_cuda_worker(12)
-diff --git a/cublas_proxy/CMakeLists.txt b/cublas_proxy/CMakeLists.txt
-index 90dff9e0d2..fe6dd40861 100755
---- a/cublas_proxy/CMakeLists.txt
-+++ b/cublas_proxy/CMakeLists.txt
-@@ -38,5 +38,4 @@
-         rt)
- endmacro()
- 
--add_subdirectory(Cuda11)
- add_subdirectory(Cuda12)
-diff --git a/dcgmproftester/CMakeLists.txt b/dcgmproftester/CMakeLists.txt
-index 9d18940bf1..97aa78321f 100755
---- a/dcgmproftester/CMakeLists.txt
-+++ b/dcgmproftester/CMakeLists.txt
-@@ -62,7 +62,6 @@
-             ${COMMON_SRCS})
- endmacro()
- 
--define_dcgmproftester(11)
- define_dcgmproftester(12)
- 
- install(
-diff --git a/nvvs/plugin_src/CMakeLists.txt b/nvvs/plugin_src/CMakeLists.txt
-index 21d0131c4a..5a3d371c29 100644
---- a/nvvs/plugin_src/CMakeLists.txt
-+++ b/nvvs/plugin_src/CMakeLists.txt
-@@ -71,7 +71,7 @@
-     target_link_libraries(nvvs_plugins INTERFACE "${PLUGIN_NAME}_${CUDA_VER}")
- endmacro()
- 
--set(SUPPORTED_CUDA_VERSIONS 11 12)
-+set(SUPPORTED_CUDA_VERSIONS 12)
- 
- add_subdirectory(common)
- add_subdirectory(contextcreate)
diff --git a/pkgs/by-name/dc/dcgm/remove-non-cuda13.patch b/pkgs/by-name/dc/dcgm/remove-non-cuda13.patch
new file mode 100644
index 000000000000..97eec3ea1995
--- /dev/null
+++ b/pkgs/by-name/dc/dcgm/remove-non-cuda13.patch
@@ -0,0 +1,595 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 48493d1..c9f09f1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -291,12 +291,8 @@ if (BUILD_TESTING)
+     add_library(testing_dcgm_cublas_stubs STATIC)
+ endif()
+ 
+-add_executable(BwChecker_11)
+-add_executable(BwChecker_12)
+ add_executable(BwChecker_13)
+ add_executable(dcgmi)
+-add_executable(dcgmproftester11)
+-add_executable(dcgmproftester12)
+ add_executable(dcgmproftester13)
+ add_executable(nv-hostengine)
+ add_executable(nvvs)
+@@ -350,8 +346,6 @@ add_library(childprocess STATIC)
+ add_library(common_watch_objects STATIC)
+ add_library(cuda_lib_base STATIC)
+ add_library(dcgm_common STATIC)
+-add_library(dcgm_cuda_worker11 STATIC)
+-add_library(dcgm_cuda_worker12 STATIC)
+ add_library(dcgm_cuda_worker13 STATIC)
+ add_library(dcgm_entity_types STATIC)
+ add_library(dcgm_logging STATIC)
+@@ -363,8 +357,6 @@ add_library(dcgmi_objects_without_main STATIC)
+ add_library(nvvs_without_main_objects OBJECT)
+ add_library(nvvs_main_objects OBJECT)
+ add_library(nvvs_plugins_common_objects OBJECT)
+-add_library(pluginCudaCommon_11 STATIC)
+-add_library(pluginCudaCommon_12 STATIC)
+ add_library(pluginCudaCommon_13 STATIC)
+ add_library(remoteconn STATIC)
+ add_library(sdk_nvml_essentials_objects STATIC)
+@@ -390,35 +382,17 @@ add_library(dcgmmodulenvswitch SHARED)
+ add_library(dcgmmodulepolicy SHARED)
+ add_library(dcgmmodulesysmon SHARED)
+ 
+-add_library(ContextCreate_11 SHARED)
+-add_library(ContextCreate_12 SHARED)
+ add_library(ContextCreate_13 SHARED)
+-add_library(Diagnostic_11 SHARED)
+-add_library(Diagnostic_12 SHARED)
+ add_library(Diagnostic_13 SHARED)
+-add_library(Memory_11 SHARED)
+-add_library(Memory_12 SHARED)
+ add_library(Memory_13 SHARED)
+-add_library(Memtest_11 SHARED)
+-add_library(Memtest_12 SHARED)
+ add_library(Memtest_13 SHARED)
+-add_library(NcclTests_12 SHARED)
+ add_library(NcclTests_13 SHARED)
+-add_library(NVBandwidth_12 SHARED)
+ add_library(NVBandwidth_13 SHARED)
+-add_library(Pcie_11 SHARED)
+-add_library(Pcie_12 SHARED)
+ add_library(Pcie_13 SHARED)
+-add_library(TargetedPower_11 SHARED)
+-add_library(TargetedPower_12 SHARED)
+ add_library(TargetedPower_13 SHARED)
+-add_library(TargetedStress_11 SHARED)
+-add_library(TargetedStress_12 SHARED)
+ add_library(TargetedStress_13 SHARED)
+ 
+ add_library(dcgm SHARED)
+-add_library(dcgm_cublas_proxy11 SHARED)
+-add_library(dcgm_cublas_proxy12 SHARED)
+ add_library(dcgm_cublas_proxy13 SHARED)
+ add_library(pluginCommon SHARED)
+ 
+@@ -428,30 +402,14 @@ add_library(sdk_nvsdm_loader)
+ add_library(DCGM::dcgm ALIAS dcgm)
+ 
+ set_target_properties(
+-    ContextCreate_11
+-    ContextCreate_12
+     ContextCreate_13
+-    Diagnostic_11
+-    Diagnostic_12
+     Diagnostic_13
+-    Memory_11
+-    Memory_12
+     Memory_13
+-    Memtest_11
+-    Memtest_12
+     Memtest_13
+-    NcclTests_12
+     NcclTests_13
+-    NVBandwidth_12
+     NVBandwidth_13
+-    Pcie_11
+-    Pcie_12
+     Pcie_13
+-    TargetedPower_11
+-    TargetedPower_12
+     TargetedPower_13
+-    TargetedStress_11
+-    TargetedStress_12
+     TargetedStress_13
+     dcgm
+     dcgmmoduleconfig
+@@ -462,8 +420,6 @@ set_target_properties(
+     dcgmmodulenvswitch
+     dcgmmodulepolicy
+     dcgmmodulesysmon
+-    dcgm_cublas_proxy11
+-    dcgm_cublas_proxy12
+     dcgm_cublas_proxy13
+     pluginCommon
+     PROPERTIES
+@@ -477,8 +433,6 @@ set_target_properties(nvvs PROPERTIES
+     RUNTIME_OUTPUT_DIRECTORY nvvs)
+ 
+ set_target_properties(
+-    BwChecker_11
+-    BwChecker_12
+     BwChecker_13
+     PROPERTIES
+         INSTALL_RPATH "${DCGM_RPATH}:$ORIGIN/../../../${DCGM_TESTS_ARCH}")
+@@ -486,38 +440,20 @@ set_target_properties(
+ set_target_properties(dcgmi PROPERTIES RUNTIME_OUTPUT_DIRECTORY dcgmi)
+ 
+ set_target_properties(
+-    ContextCreate_11
+-    ContextCreate_12
+     ContextCreate_13
+-    Diagnostic_11
+-    Diagnostic_12
+     Diagnostic_13
+-    Memory_11
+-    Memory_12
+     Memory_13
+-    Memtest_11
+-    Memtest_12
+     Memtest_13
+-    NcclTests_12
+     NcclTests_13
+-    NVBandwidth_12
+     NVBandwidth_13
+-    Pcie_11
+-    Pcie_12
+     Pcie_13
+-    TargetedPower_11
+-    TargetedPower_12
+     TargetedPower_13
+-    TargetedStress_11
+-    TargetedStress_12
+     TargetedStress_13
+     nvml_injection
+     nvmli_public
+     nvvs_without_main_objects
+     nvvs_plugins_common_objects
+     pluginCommon
+-    pluginCudaCommon_11
+-    pluginCudaCommon_12
+     pluginCudaCommon_13
+     PROPERTIES
+         C_VISIBILITY_PRESET default
+@@ -636,18 +572,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}"
+         COMPONENT Core)
+ 
+-install(
+-    TARGETS
+-        dcgm_cublas_proxy11
+-        dcgmproftester11
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-        COMPONENT Cuda11
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_BINDIR}"
+-        COMPONENT Cuda11)
+-
+ install(
+     TARGETS pluginCommon
+     LIBRARY
+@@ -658,36 +582,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cudaless"
+         COMPONENT Core)
+ 
+-install(
+-    TARGETS
+-        BwChecker_11
+-        ContextCreate_11
+-        Diagnostic_11
+-        Memory_11
+-        Memtest_11
+-        Pcie_11
+-        TargetedPower_11
+-        TargetedStress_11
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda11"
+-        COMPONENT Cuda11
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda11"
+-        COMPONENT Cuda11)
+-
+-install(
+-    TARGETS
+-        dcgm_cublas_proxy12
+-        dcgmproftester12
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-        COMPONENT Cuda12
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_BINDIR}"
+-        COMPONENT Cuda12)
+-
+ install(
+     TARGETS
+         dcgm_cublas_proxy13
+@@ -700,26 +594,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_BINDIR}"
+         COMPONENT Cuda13)
+ 
+-install(
+-    TARGETS
+-        BwChecker_12
+-        ContextCreate_12
+-        Diagnostic_12
+-        Memory_12
+-        Memtest_12
+-        NcclTests_12
+-        NVBandwidth_12
+-        Pcie_12
+-        TargetedPower_12
+-        TargetedStress_12
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12"
+-        COMPONENT Cuda12
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cuda12"
+-        COMPONENT Cuda12)
+-
+  install(
+     TARGETS
+         BwChecker_13
+@@ -750,8 +624,6 @@ install(
+ install(
+     TARGETS
+         dcgm
+-        dcgm_cublas_proxy11
+-        dcgm_cublas_proxy12
+         dcgm_cublas_proxy13
+         dcgmi
+         dcgmmoduleconfig
+@@ -762,8 +634,6 @@ install(
+         dcgmmodulenvswitch
+         dcgmmodulepolicy
+         dcgmmodulesysmon
+-        dcgmproftester11
+-        dcgmproftester12
+         dcgmproftester13
+         nv-hostengine
+         nvml_injection
+@@ -785,44 +655,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cudaless"
+         COMPONENT Tests)
+ 
+-install(
+-    TARGETS
+-        BwChecker_11
+-        ContextCreate_11
+-        Diagnostic_11
+-        Memory_11
+-        Memtest_11
+-        Pcie_11
+-        TargetedPower_11
+-        TargetedStress_11
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda11"
+-        COMPONENT Tests
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda11"
+-        COMPONENT Tests)
+-
+-install(
+-    TARGETS
+-        BwChecker_12
+-        ContextCreate_12
+-        Diagnostic_12
+-        Memory_12
+-        Memtest_12
+-        NVBandwidth_12
+-        NcclTests_12
+-        Pcie_12
+-        TargetedPower_12
+-        TargetedStress_12
+-    LIBRARY
+-        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12"
+-        COMPONENT Tests
+-        NAMELINK_SKIP
+-    RUNTIME
+-        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda12"
+-        COMPONENT Tests)
+-
+ install(
+     TARGETS
+         BwChecker_13
+diff --git a/cmake/FindCuda.cmake b/cmake/FindCuda.cmake
+index c3f42f8..5b5da72 100644
+--- a/cmake/FindCuda.cmake
++++ b/cmake/FindCuda.cmake
+@@ -14,7 +14,7 @@
+ # limitations under the License.
+ #
+ 
+-set(_Cuda_VERSIONS 11.8 12.9 13.2)
++set(_Cuda_VERSIONS 13.3)
+ 
+ if (CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64")
+     set(_Cuda_TARGET_DIR "targets/x86_64-linux")
+diff --git a/common/CudaLib/CMakeLists.txt b/common/CudaLib/CMakeLists.txt
+index ecd7d7f..83aec6f 100644
+--- a/common/CudaLib/CMakeLists.txt
++++ b/common/CudaLib/CMakeLists.txt
+@@ -15,7 +15,7 @@
+ add_subdirectory(mock)
+ 
+ target_include_directories(cuda_lib_base PUBLIC
+-    "${CUDA12_INCLUDE_DIR}")
++    "${CUDA13_INCLUDE_DIR}")
+ target_include_directories(cuda_lib_base PUBLIC
+     "${CMAKE_CURRENT_SOURCE_DIR}")
+ 
+diff --git a/common/CudaLib/mock/CMakeLists.txt b/common/CudaLib/mock/CMakeLists.txt
+index 6661593..ebde471 100644
+--- a/common/CudaLib/mock/CMakeLists.txt
++++ b/common/CudaLib/mock/CMakeLists.txt
+@@ -25,7 +25,7 @@ target_compile_definitions(mock_cuda_lib PUBLIC
+     CUDA_VERSION_USED=12)
+ 
+ target_include_directories(mock_cuda_lib PUBLIC
+-    "${CUDA12_INCLUDE_DIR}"
++    "${CUDA13_INCLUDE_DIR}"
+     "${CMAKE_CURRENT_SOURCE_DIR}")
+ 
+ target_link_libraries(mock_cuda_lib PUBLIC
+diff --git a/common/CudaLib/mock/tests/CMakeLists.txt b/common/CudaLib/mock/tests/CMakeLists.txt
+index ec13beb..3da23c3 100644
+--- a/common/CudaLib/mock/tests/CMakeLists.txt
++++ b/common/CudaLib/mock/tests/CMakeLists.txt
+@@ -21,7 +21,7 @@ target_sources(cudalibmocktests
+     PRIVATE
+         MockCudaLibTests.cpp)
+ 
+-target_include_directories(cudalibmocktests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(cudalibmocktests PRIVATE ${CUDA13_INCLUDE_DIR})
+ 
+ target_link_libraries(cudalibmocktests
+     PRIVATE
+diff --git a/common/CudaWorker/CMakeLists.txt b/common/CudaWorker/CMakeLists.txt
+index 406f5a9..a915e84 100644
+--- a/common/CudaWorker/CMakeLists.txt
++++ b/common/CudaWorker/CMakeLists.txt
+@@ -35,6 +35,4 @@ macro(define_dcgm_cuda_worker cuda_version)
+         DcgmDgemm.cpp)
+ endmacro()
+ 
+-define_dcgm_cuda_worker(11)
+-define_dcgm_cuda_worker(12)
+ define_dcgm_cuda_worker(13)
+diff --git a/cublas_proxy/CMakeLists.txt b/cublas_proxy/CMakeLists.txt
+index 7a79b12..ee0020d 100644
+--- a/cublas_proxy/CMakeLists.txt
++++ b/cublas_proxy/CMakeLists.txt
+@@ -38,6 +38,4 @@ macro(define_proxy_lib CUDA_VER)
+         rt)
+ endmacro()
+ 
+-add_subdirectory(Cuda11)
+-add_subdirectory(Cuda12)
+ add_subdirectory(Cuda13)
+diff --git a/dcgmproftester/CMakeLists.txt b/dcgmproftester/CMakeLists.txt
+index fc95413..d42ae5a 100644
+--- a/dcgmproftester/CMakeLists.txt
++++ b/dcgmproftester/CMakeLists.txt
+@@ -64,8 +64,6 @@ macro(define_dcgmproftester cuda_version)
+             ${COMMON_SRCS})
+ endmacro()
+ 
+-define_dcgmproftester(11)
+-define_dcgmproftester(12)
+ define_dcgmproftester(13)
+ 
+ install(
+diff --git a/dcgmproftester/tests/CMakeLists.txt b/dcgmproftester/tests/CMakeLists.txt
+index 0cdbc15..5dfb430 100644
+--- a/dcgmproftester/tests/CMakeLists.txt
++++ b/dcgmproftester/tests/CMakeLists.txt
+@@ -53,7 +53,7 @@ target_link_libraries(dcgmproftester_tests
+ target_include_directories(dcgmproftester_tests
+     PRIVATE
+         ${CMAKE_CURRENT_SOURCE_DIR}/..  # Include parent directory for dcgmproftester headers
+-        ${CUDA12_INCLUDE_DIR}          # Include CUDA headers for compilation
++        ${CUDA13_INCLUDE_DIR}          # Include CUDA headers for compilation
+         ${PROJECT_SOURCE_DIR}/cublas_proxy  # Include cublas_proxy headers
+         ${PROJECT_SOURCE_DIR}/common   # Include common headers
+         ${PROJECT_SOURCE_DIR}/common/tests  # Include common test helpers
+diff --git a/nvvs/plugin_src/contextcreate/tests/CMakeLists.txt b/nvvs/plugin_src/contextcreate/tests/CMakeLists.txt
+index 4570577..747293c 100644
+--- a/nvvs/plugin_src/contextcreate/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/contextcreate/tests/CMakeLists.txt
+@@ -26,7 +26,7 @@ target_sources(contextcreatetests
+ 
+ target_include_directories(contextcreatetests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(contextcreatetests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(contextcreatetests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(contextcreatetests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(contextcreatetests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(contextcreatetests PRIVATE ..) # include the plugin dir
+ target_include_directories(contextcreatetests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/cuda_common/tests/CMakeLists.txt b/nvvs/plugin_src/cuda_common/tests/CMakeLists.txt
+index 9ea7e05..ae4c1d4 100644
+--- a/nvvs/plugin_src/cuda_common/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/cuda_common/tests/CMakeLists.txt
+@@ -25,7 +25,7 @@ target_sources(cudacommontests
+ 
+ target_include_directories(cudacommontests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(cudacommontests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(cudacommontests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(cudacommontests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(cudacommontests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(cudacommontests PRIVATE ..) # include the plugin dir
+ target_include_directories(cudacommontests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/diagnostic/tests/CMakeLists.txt b/nvvs/plugin_src/diagnostic/tests/CMakeLists.txt
+index 93d6db5..fafabbf 100644
+--- a/nvvs/plugin_src/diagnostic/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/diagnostic/tests/CMakeLists.txt
+@@ -25,7 +25,7 @@ target_sources(diagnostictests
+ 
+ target_include_directories(diagnostictests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(diagnostictests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(diagnostictests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(diagnostictests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(diagnostictests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(diagnostictests PRIVATE ..) # include the plugin dir
+ target_include_directories(diagnostictests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/memory/tests/CMakeLists.txt b/nvvs/plugin_src/memory/tests/CMakeLists.txt
+index 0a0bfc6..2a4983e 100644
+--- a/nvvs/plugin_src/memory/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/memory/tests/CMakeLists.txt
+@@ -28,7 +28,7 @@ target_sources(memorytests
+ 
+ target_include_directories(memorytests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(memorytests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(memorytests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(memorytests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(memorytests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(memorytests PRIVATE ..) # include the plugin dir
+ target_include_directories(memorytests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/memtest/tests/CMakeLists.txt b/nvvs/plugin_src/memtest/tests/CMakeLists.txt
+index 9c6059a..7704393 100644
+--- a/nvvs/plugin_src/memtest/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/memtest/tests/CMakeLists.txt
+@@ -26,7 +26,7 @@ target_sources(memtesttests
+         ../MemoryChunkManager.cpp
+ )
+ 
+-target_include_directories(memtesttests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(memtesttests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(memtesttests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(memtesttests PRIVATE ..) # include the plugin dir
+ target_include_directories(memtesttests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/nccl_tests/CMakeLists.txt b/nvvs/plugin_src/nccl_tests/CMakeLists.txt
+index 5beead5..7f3960e 100644
+--- a/nvvs/plugin_src/nccl_tests/CMakeLists.txt
++++ b/nvvs/plugin_src/nccl_tests/CMakeLists.txt
+@@ -16,5 +16,4 @@ add_subdirectory(tests)
+ 
+ declare_nvvs_plugin(nccl_tests .)
+ 
+-add_subdirectory(Cuda12)
+ add_subdirectory(Cuda13)
+diff --git a/nvvs/plugin_src/nvbandwidth/CMakeLists.txt b/nvvs/plugin_src/nvbandwidth/CMakeLists.txt
+index f3dacef..36e4249 100644
+--- a/nvvs/plugin_src/nvbandwidth/CMakeLists.txt
++++ b/nvvs/plugin_src/nvbandwidth/CMakeLists.txt
+@@ -16,17 +16,7 @@ add_subdirectory(tests)
+ 
+ declare_nvvs_plugin(nvbandwidth .)
+ 
+-add_subdirectory(Cuda12)
+ add_subdirectory(Cuda13)
+-target_link_libraries(NVBandwidth_12 PRIVATE
+-    serialize
+-    fmt::fmt
+-    dcgm_common
+-    dcgm_logging
+-    Boost::stacktrace_basic
+-    dl
+-    rt)
+-
+ target_link_libraries(NVBandwidth_13 PRIVATE
+     serialize
+     fmt::fmt
+diff --git a/nvvs/plugin_src/nvbandwidth/tests/CMakeLists.txt b/nvvs/plugin_src/nvbandwidth/tests/CMakeLists.txt
+index afb50fd..1b3c633 100644
+--- a/nvvs/plugin_src/nvbandwidth/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/nvbandwidth/tests/CMakeLists.txt
+@@ -28,7 +28,7 @@ target_sources(nvbandwidthtests
+ 
+ target_include_directories(nvbandwidthtests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(nvbandwidthtests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(nvbandwidthtests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(nvbandwidthtests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(nvbandwidthtests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(nvbandwidthtests PRIVATE ..) # include the plugin dir
+ target_include_directories(nvbandwidthtests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/pcie/tests/CMakeLists.txt b/nvvs/plugin_src/pcie/tests/CMakeLists.txt
+index e185c67..5ab28eb 100644
+--- a/nvvs/plugin_src/pcie/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/pcie/tests/CMakeLists.txt
+@@ -28,7 +28,7 @@ target_sources(pcietests
+ 
+ target_include_directories(pcietests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(pcietests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(pcietests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(pcietests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(pcietests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(pcietests PRIVATE ..) # include the plugin dir
+ target_include_directories(pcietests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/targetedpower/tests/CMakeLists.txt b/nvvs/plugin_src/targetedpower/tests/CMakeLists.txt
+index 2cf6df2..9db7526 100644
+--- a/nvvs/plugin_src/targetedpower/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/targetedpower/tests/CMakeLists.txt
+@@ -25,7 +25,7 @@ target_sources(targetedpowertests
+ 
+ target_include_directories(targetedpowertests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(targetedpowertests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(targetedpowertests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(targetedpowertests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(targetedpowertests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(targetedpowertests PRIVATE ..) # include the plugin dir
+ target_include_directories(targetedpowertests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/targetedstress/tests/CMakeLists.txt b/nvvs/plugin_src/targetedstress/tests/CMakeLists.txt
+index 820a06c..3f037d9 100644
+--- a/nvvs/plugin_src/targetedstress/tests/CMakeLists.txt
++++ b/nvvs/plugin_src/targetedstress/tests/CMakeLists.txt
+@@ -25,7 +25,7 @@ target_sources(targetedstresstests
+ 
+ target_include_directories(targetedstresstests PRIVATE ${YAML_INCLUDE_DIR})
+ target_include_directories(targetedstresstests PRIVATE ${JSONCPP_INCLUDE_DIR})
+-target_include_directories(targetedstresstests PRIVATE ${CUDA12_INCLUDE_DIR})
++target_include_directories(targetedstresstests PRIVATE ${CUDA13_INCLUDE_DIR})
+ target_include_directories(targetedstresstests PRIVATE ${PROJECT_SOURCE_DIR}/cublas_proxy)
+ target_include_directories(targetedstresstests PRIVATE ..) # include the plugin dir
+ target_include_directories(targetedstresstests PRIVATE ../../include) # include the plugin_src/include dir
+diff --git a/nvvs/plugin_src/test_common/CMakeLists.txt b/nvvs/plugin_src/test_common/CMakeLists.txt
+index 2326fc7..7b14467 100644
+--- a/nvvs/plugin_src/test_common/CMakeLists.txt
++++ b/nvvs/plugin_src/test_common/CMakeLists.txt
+@@ -18,7 +18,7 @@ endif()
+ 
+ target_include_directories(testing_cuda_stubs
+     PRIVATE
+-        "${CUDA12_INCLUDE_DIR}")
++        "${CUDA13_INCLUDE_DIR}")
+ 
+ target_link_libraries(testing_cuda_stubs
+     PUBLIC
+@@ -36,12 +36,12 @@ target_sources(testing_cuda_stubs
+ target_include_directories(testing_cuda_stubs_interface
+     INTERFACE
+         "${CMAKE_CURRENT_SOURCE_DIR}"
+-        "${CUDA12_INCLUDE_DIR}")
++        "${CUDA13_INCLUDE_DIR}")
+ 
+ target_include_directories(testing_dcgm_cublas_stubs
+     PRIVATE
+         "${CMAKE_SOURCE_DIR}/cublas_proxy"
+-        "${CUDA12_INCLUDE_DIR}")
++        "${CUDA13_INCLUDE_DIR}")
+ 
+ target_sources(testing_dcgm_cublas_stubs
+     PRIVATE
+diff --git a/nvvs/plugin_src/CMakeLists.txt b/nvvs/plugin_src/CMakeLists.txt
+index 5fc9aa9..5fdf995 100644
+--- a/nvvs/plugin_src/CMakeLists.txt
++++ b/nvvs/plugin_src/CMakeLists.txt
+@@ -74,7 +74,7 @@ macro(define_plugin PLUGIN_NAME CUDA_VER)
+     target_link_libraries(nvvs_plugins INTERFACE "${PLUGIN_NAME}_${CUDA_VER}")
+ endmacro()
+ 
+-set(SUPPORTED_CUDA_VERSIONS 11 12 13)
++set(SUPPORTED_CUDA_VERSIONS 13)
+ 
+ add_subdirectory(common)
+ add_subdirectory(contextcreate)

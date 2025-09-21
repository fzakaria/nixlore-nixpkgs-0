From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tt-mlir: init at 0.4.0.dev20250920
Date: Sun, 21 Sep 2025 00:32:11 +0000
Message-ID: <444813.patch.4be766dae854@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813/commits/4be766dae854609db60f583b4b46c1308222d2a7
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tt/tt-mlir/add-metal-config-args.diff     |  30 ++
 .../tt/tt-mlir/add-model-explorer-source.diff |  13 +
 .../tt/tt-mlir/fix-linking-order.patch        |  21 +
 pkgs/by-name/tt/tt-mlir/fix-metal.diff        | 121 ++++++
 pkgs/by-name/tt/tt-mlir/fix-python.diff       |  12 +
 pkgs/by-name/tt/tt-mlir/fix-runtime.diff      |  65 +++
 .../tt/tt-mlir/fix-system-header-prefix.diff  |  11 +
 pkgs/by-name/tt/tt-mlir/fix-tt-stl.diff       |  35 ++
 .../tt-mlir/fix-ttnn-dialect-pipelines.diff   |  93 +++++
 pkgs/by-name/tt/tt-mlir/fix-version.diff      |  70 ++++
 pkgs/by-name/tt/tt-mlir/package.nix           | 378 ++++++++++++++++++
 pkgs/by-name/tt/tt-mlir/sfpi-version.sh       |  13 +
 12 files changed, 862 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-mlir/add-metal-config-args.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/add-model-explorer-source.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-linking-order.patch
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-metal.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-python.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-runtime.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-system-header-prefix.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-tt-stl.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-ttnn-dialect-pipelines.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/fix-version.diff
 create mode 100644 pkgs/by-name/tt/tt-mlir/package.nix
 create mode 100644 pkgs/by-name/tt/tt-mlir/sfpi-version.sh

diff --git a/pkgs/by-name/tt/tt-mlir/add-metal-config-args.diff b/pkgs/by-name/tt/tt-mlir/add-metal-config-args.diff
new file mode 100644
index 000000000000..a6b7fdf727f5
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/add-metal-config-args.diff
@@ -0,0 +1,30 @@
+diff --git a/third_party/CMakeLists.txt b/third_party/CMakeLists.txt
+index 626ebdb8..cf2546e1 100644
+--- a/third_party/CMakeLists.txt
++++ b/third_party/CMakeLists.txt
+@@ -97,6 +97,7 @@ set(METAL_INSTALL_PREFIX "${METAL_BUILD_DIR}")
+ ExternalProject_Add(
+   tt-metal
+   PREFIX ${TTMLIR_SOURCE_DIR}/third_party/tt-metal
++  SOURCE_DIR ${METAL_SOURCE_DIR}
+   BINARY_DIR ${METAL_BUILD_DIR}
+   # This patch command creates the build dir that otherwise doesn't get created
+   PATCH_COMMAND ${CMAKE_COMMAND} -E make_directory ${METAL_BUILD_DIR}
+@@ -110,16 +111,11 @@ ExternalProject_Add(
+     -DCMAKE_CXX_COMPILER=${CMAKE_CXX_COMPILER}
+     -DCMAKE_CXX_COMPILER_LAUNCHER=${CMAKE_CXX_COMPILER_LAUNCHER}
+     -DCMAKE_LINKER_TYPE=${CMAKE_LINKER_TYPE}
+-    -DCPM_SOURCE_CACHE=${CPM_SOURCE_CACHE}
+     -DENABLE_CCACHE=${TTMETAL_ENABLE_CCACHE}
+     -DWITH_PYTHON_BINDINGS=ON
+-    -DCMAKE_DISABLE_PRECOMPILE_HEADERS=${TTMETAL_DISABLE_PRECOMPILE_HEADERS}
+     -DENABLE_TRACY=${TT_RUNTIME_ENABLE_PERF_TRACE}
+-    -DENABLE_LIBCXX=OFF
+     -DENABLE_DISTRIBUTED=${ENABLE_DISTRIBUTED}
+-  GIT_REPOSITORY https://github.com/tenstorrent/tt-metal.git
+-  GIT_TAG ${TT_METAL_VERSION}
+-  GIT_PROGRESS OFF
++    ${METAL_CONFIG_ARGS}
+   BUILD_BYPRODUCTS ${TTNN_LIBRARY_PATH} ${TTNN_PY_LIBRARY_PATH} ${TTMETAL_LIBRARY_PATH} ${TRACY_LIBRARY_PATH} ${DEVICE_LIBRARY_PATH} ${TT_STL_LIBRARY_PATH}
+ )
+ 
diff --git a/pkgs/by-name/tt/tt-mlir/add-model-explorer-source.diff b/pkgs/by-name/tt/tt-mlir/add-model-explorer-source.diff
new file mode 100644
index 000000000000..e51c7d3c9ef5
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/add-model-explorer-source.diff
@@ -0,0 +1,13 @@
+--- source/tools/explorer/CMakeLists.txt.orig	2025-09-20 21:14:54.983800412 -0700
++++ source/tools/explorer/CMakeLists.txt	2025-09-20 21:17:36.216543630 -0700
+@@ -8,9 +8,7 @@
+ ExternalProject_Add(
+   model-explorer
+   PREFIX ${CMAKE_CURRENT_SOURCE_DIR}/model-explorer
+-  GIT_REPOSITORY https://github.com/tenstorrent/model-explorer.git
+-  GIT_TAG ${MODEL_EXPLORER_VERSION}
+-  GIT_PROGRESS OFF
++  SOURCE_DIR ${MODEL_EXPLORER_SOURCE_DIR}
+   CONFIGURE_COMMAND ""
+   BUILD_COMMAND ""
+   INSTALL_COMMAND ""
diff --git a/pkgs/by-name/tt/tt-mlir/fix-linking-order.patch b/pkgs/by-name/tt/tt-mlir/fix-linking-order.patch
new file mode 100644
index 000000000000..97e6a1fec256
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-linking-order.patch
@@ -0,0 +1,21 @@
+From d2e66209e9a5a8b542d32faa6585d99583959f66 Mon Sep 17 00:00:00 2001
+From: Aleksandar Zecevic <azecevic@tenstorrent.com>
+Date: Tue, 23 Sep 2025 02:01:28 +0000
+Subject: [PATCH] fix linking ordering
+
+---
+ runtime/lib/ttnn/utils/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/runtime/lib/ttnn/utils/CMakeLists.txt b/runtime/lib/ttnn/utils/CMakeLists.txt
+index f887b7501a..2ef8e7d3dc 100644
+--- a/runtime/lib/ttnn/utils/CMakeLists.txt
++++ b/runtime/lib/ttnn/utils/CMakeLists.txt
+@@ -17,5 +17,5 @@ target_include_directories(TTRuntimeTTNNUtils PUBLIC
+ )
+ target_include_directories(TTRuntimeTTNNUtils SYSTEM PUBLIC "$<BUILD_INTERFACE:${TTMETAL_INCLUDE_DIRS}>")
+ add_dependencies(TTRuntimeTTNNUtils TTNN_LIBRARY tt-metal FBS_GENERATION)
+-target_link_libraries(TTRuntimeTTNNUtils PUBLIC TTNN_LIBRARY)
++target_link_libraries(TTRuntimeTTNNUtils PUBLIC TTNN_LIBRARY PRIVATE TTRuntimeTypes)
+ target_link_libraries(TTRuntimeTTNNUtils PUBLIC coverage_config)
+
diff --git a/pkgs/by-name/tt/tt-mlir/fix-metal.diff b/pkgs/by-name/tt/tt-mlir/fix-metal.diff
new file mode 100644
index 000000000000..5952dd2d3a69
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-metal.diff
@@ -0,0 +1,121 @@
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/CMakeLists.txt
+index 8af209dcb4..ae02d04742 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/CMakeLists.txt
+@@ -150,7 +150,7 @@ target_link_libraries(
+         distributed
+         fabric
+         lite_fabric
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+         TT::Metalium::Logging
+ )
+ 
+@@ -236,7 +236,6 @@ if(TT_INSTALL)
+             reflect
+             enchantum
+             TracyClient
+-            tt-logger
+         EXPORT Metalium
+         FILE_SET
+         api
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/distributed/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/distributed/CMakeLists.txt
+index 80164e1460..d4d327c612 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/distributed/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/distributed/CMakeLists.txt
+@@ -91,7 +91,7 @@ target_link_libraries(
+         Metalium::Metal::Impl
+         Metalium::Metal::LLRT
+         TT::Metalium::HostDevCommon
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+ )
+ add_dependencies(distributed metalium_GeneratedHeaders)
+ 
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/fabric/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/fabric/CMakeLists.txt
+index 564c6bc2c8..f8dfa9ee33 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/fabric/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/fabric/CMakeLists.txt
+@@ -97,7 +97,7 @@ target_link_libraries(
+         yaml-cpp::yaml-cpp
+         Metalium::Metal::Impl
+         TT::Metalium::HostDevCommon
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+         protobuf::libprotobuf
+ )
+ 
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/impl/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/impl/CMakeLists.txt
+index cd5083783c..e5e6c7263a 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/impl/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/impl/CMakeLists.txt
+@@ -109,7 +109,7 @@ target_link_libraries(
+         common
+         Tracy::TracyClient
+     PRIVATE
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+         range-v3::range-v3
+         TT::Metalium::Common
+         TT::Metalium::HostDevCommon
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/lite_fabric/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/lite_fabric/CMakeLists.txt
+index a46cb62baf..e4f7e1d062 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/lite_fabric/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/lite_fabric/CMakeLists.txt
+@@ -44,7 +44,7 @@ target_link_libraries(
+         fmt::fmt-header-only
+         Metalium::Metal::Impl
+         TT::Metalium::HostDevCommon
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+ )
+ 
+ target_precompile_headers(lite_fabric REUSE_FROM TT::CommonPCH)
+diff --git a/third_party/tt-metal/src/tt-metal/tt_metal/tools/lightmetal_runner/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/tt_metal/tools/lightmetal_runner/CMakeLists.txt
+index 840448bda4..bfb6b8bc55 100644
+--- a/third_party/tt-metal/src/tt-metal/tt_metal/tools/lightmetal_runner/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/tt_metal/tools/lightmetal_runner/CMakeLists.txt
+@@ -4,7 +4,7 @@ target_link_libraries(
+     PRIVATE
+         Metalium::Metal
+         TT::STL
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+ )
+ target_include_directories(
+     lightmetal_runner
+diff --git a/third_party/tt-metal/src/tt-metal/ttnn/CMakeLists.txt b/third_party/tt-metal/src/tt-metal/ttnn/CMakeLists.txt
+index c87bd44b4b..aa65fd3d62 100644
+--- a/third_party/tt-metal/src/tt-metal/ttnn/CMakeLists.txt
++++ b/third_party/tt-metal/src/tt-metal/ttnn/CMakeLists.txt
+@@ -111,7 +111,7 @@ target_link_libraries(
+         TT::Metalium
+     PRIVATE
+         xtensor
+-        FlatBuffers::FlatBuffers
++        flatbuffers
+         Boost::algorithm
+ )
+
+diff --git a/third_party/tt-metal/src/tt-metal/cmake/tracy.cmake b/third_party/tt-metal/src/tt-metal/cmake/tracy.cmake
+index d44cb086f5..0f00cc6a8f 100644
+--- a/third_party/tt-metal/src/tt-metal/cmake/tracy.cmake
++++ b/third_party/tt-metal/src/tt-metal/cmake/tracy.cmake
+@@ -60,7 +60,7 @@ ExternalProject_Add(
+     INSTALL_COMMAND
+         cp ${TRACY_HOME}/csvexport/build/unix/csvexport-release .
+     BUILD_COMMAND
+-        cd ${TRACY_HOME}/csvexport/build/unix && CXX=g++ TRACY_NO_LTO=1 make -f
++        cd ${TRACY_HOME}/csvexport/build/unix && CFLAGS=-lcapstone TRACY_NO_LTO=1 make -f
+         ${TRACY_HOME}/csvexport/build/unix/Makefile
+ )
+ ExternalProject_Add(
+@@ -78,7 +78,7 @@ ExternalProject_Add(
+     INSTALL_COMMAND
+         cp ${TRACY_HOME}/capture/build/unix/capture-release .
+     BUILD_COMMAND
+-        cd ${TRACY_HOME}/capture/build/unix && CXX=g++ TRACY_NO_LTO=1 make -f ${TRACY_HOME}/capture/build/unix/Makefile
++        cd ${TRACY_HOME}/capture/build/unix && TRACY_NO_LTO=1 make -f ${TRACY_HOME}/capture/build/unix/Makefile
+ )
+ add_custom_target(
+     tracy_tools
diff --git a/pkgs/by-name/tt/tt-mlir/fix-python.diff b/pkgs/by-name/tt/tt-mlir/fix-python.diff
new file mode 100644
index 000000000000..839ef83a5e6f
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-python.diff
@@ -0,0 +1,12 @@
+--- a/CMakeLists.txt	2025-09-20 13:49:33.574145987 -0700
++++ b/CMakeLists.txt	2025-09-20 13:50:18.504693928 -0700
+@@ -112,8 +112,7 @@
+   message(FATAL_ERROR "In-source builds are not allowed. Please make a new directory (called a build directory) and run CMake from there.")
+ endif()
+
+-# If there are multiple python env we need to explicitly set the python3 executable
+-set(Python3_EXECUTABLE $ENV{TTMLIR_VENV_DIR}/bin/python3)
++find_package(Python COMPONENTS Interpreter Development REQUIRED)
+
+ include(FindMLIR)
+ include(TTMLIRVersion)
diff --git a/pkgs/by-name/tt/tt-mlir/fix-runtime.diff b/pkgs/by-name/tt/tt-mlir/fix-runtime.diff
new file mode 100644
index 000000000000..c4c02e2aa912
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-runtime.diff
@@ -0,0 +1,65 @@
+diff --git a/runtime/include/tt/runtime/perf.h b/runtime/include/tt/runtime/perf.h
+index 998b9499..d408cd0d 100644
+--- a/runtime/include/tt/runtime/perf.h
++++ b/runtime/include/tt/runtime/perf.h
+@@ -6,6 +6,7 @@
+ #define TT_RUNTIME_PERF_H
+
+ #include <ostream>
++#include <cstdint>
+
+ namespace tt::runtime::perf {
+
+diff --git a/tools/ttrt/CMakeLists.txt b/tools/ttrt/CMakeLists.txt
+index 9b14e863..013eaf48 100644
+--- a/tools/ttrt/CMakeLists.txt
++++ b/tools/ttrt/CMakeLists.txt
+@@ -10,7 +10,6 @@ endforeach (filename)
+
+ add_custom_command(
+   COMMAND rm -rf build
+-  COMMAND python -m pip install -r "${CMAKE_CURRENT_BINARY_DIR}/requirements.txt"
+   COMMAND TTMLIR_ENABLE_RUNTIME=${TTMLIR_ENABLE_RUNTIME}
+           TT_RUNTIME_ENABLE_TTNN=${TT_RUNTIME_ENABLE_TTNN}
+           TT_RUNTIME_ENABLE_TTMETAL=${TT_RUNTIME_ENABLE_TTMETAL}
+@@ -23,8 +22,7 @@ add_custom_command(
+           TTMLIR_VERSION_PATCH=${TTMLIR_VERSION_PATCH}
+           CMAKE_SYSTEM_PROCESSOR=${CMAKE_SYSTEM_PROCESSOR}
+           SOURCE_ROOT=${TTMLIR_SOURCE_DIR}
+-          python -m pip wheel . --wheel-dir build
+-  COMMAND python -m pip install build/*.whl --force-reinstall
++          python3 -m build --skip-dependency-check --outdir build
+   COMMAND touch ${CMAKE_CURRENT_BINARY_DIR}/build/.installed
+   WORKING_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}"
+   DEPENDS ${TTRT_SOURCES} ${TTRT_FILES} TTMLIRRuntime TTRuntimeTTNNTypes TTRuntimeTTNNUtils _ttmlir_runtime
+diff --git a/tools/explorer/CMakeLists.txt b/tools/explorer/CMakeLists.txt
+index e650cb13..1f022857 100644
+--- a/tools/explorer/CMakeLists.txt
++++ b/tools/explorer/CMakeLists.txt
+@@ -36,12 +36,8 @@ endforeach()
+
+ add_custom_target(explorer
+   COMMENT "Building tt-explorer... ${TTMLIR_BIN_DIR}"
+-  COMMAND pip install ${PIP_EDITABLE_FLAG} ${CMAKE_CURRENT_SOURCE_DIR}/tt_adapter
+-  COMMAND pip uninstall -y ai-edge-model-explorer
+-  COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_CURRENT_SOURCE_DIR}/model-explorer/src/model-explorer/src/server/package/build
+-  COMMAND pip install --upgrade ${CMAKE_CURRENT_SOURCE_DIR}/model-explorer/src/model-explorer/src/server/package
+-  COMMAND python -m pip wheel ${CMAKE_CURRENT_SOURCE_DIR}/tt_adapter --wheel-dir ${TTMLIR_BUILD_BIN_DIR}/wheels
+-  COMMAND python -m pip wheel ${CMAKE_CURRENT_SOURCE_DIR}/model-explorer/src/model-explorer/src/server/package --wheel-dir ${TTMLIR_BUILD_BIN_DIR}/wheels
++  COMMAND python -m build ${CMAKE_CURRENT_SOURCE_DIR}/tt_adapter --outdir ${TTMLIR_BUILD_BIN_DIR}/wheels
++  COMMAND python -m build ${CMAKE_CURRENT_SOURCE_DIR}/model-explorer/src/model-explorer/src/server/package --outdir ${TTMLIR_BUILD_BIN_DIR}/wheels
+
+   DEPENDS TTMLIRPythonModules model-explorer ttrt ttmlir-opt ttmlir-translate
+ )
+diff --git a/tools/explorer/model-explorer/src/model-explorer/src/server/package/pyproject.toml b/tools/explorer/model-explorer/src/model-explorer/src/server/package/pyproject.toml
+index 16960bb..cf63f06 100644
+--- a/tools/explorer/model-explorer/src/model-explorer/src/server/package/pyproject.toml
++++ b/tools/explorer/model-explorer/src/model-explorer/src/server/package/pyproject.toml
+@@ -12,7 +12,6 @@ classifiers = [
+    "Programming Language :: Python :: 3.10",
+    "Programming Language :: Python :: 3.11",
+    "Programming Language :: Python :: 3.12",
+-   "License :: OSI Approved :: Apache Software License",
+ ]
+ dependencies = [
+   "flask",
diff --git a/pkgs/by-name/tt/tt-mlir/fix-system-header-prefix.diff b/pkgs/by-name/tt/tt-mlir/fix-system-header-prefix.diff
new file mode 100644
index 000000000000..dea36a633c6c
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-system-header-prefix.diff
@@ -0,0 +1,11 @@
+--- a/CMakeLists.txt	2025-09-20 14:27:54.008381773 -0700
++++ b/CMakeLists.txt	2025-09-20 14:30:56.681248692 -0700
+@@ -86,7 +86,7 @@
+     add_compile_definitions(TTMLIR_ENABLE_DEBUG_LOGS)
+ endif()
+ 
+-add_compile_options(-Wall -Wextra -Wpedantic -Werror -Wno-unused-parameter --system-header-prefix=ENV{TTMLIR_TOOLCHAIN_DIR})
++add_compile_options(-Wall -Wextra -Wpedantic -Werror -Wno-unused-parameter --system-header-prefix=$ENV{TTMLIR_TOOLCHAIN_DIR})
+ 
+ set(CMAKE_LINKER_TYPE DEFAULT)
+ if(CMAKE_CXX_COMPILER_ID MATCHES "Clang")
diff --git a/pkgs/by-name/tt/tt-mlir/fix-tt-stl.diff b/pkgs/by-name/tt/tt-mlir/fix-tt-stl.diff
new file mode 100644
index 000000000000..618dad254a39
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-tt-stl.diff
@@ -0,0 +1,35 @@
+diff --git a/tools/tt-alchemist/csrc/CMakeLists.txt b/tools/tt-alchemist/csrc/CMakeLists.txt
+index 68276470..2a44081d 100644
+--- a/tools/tt-alchemist/csrc/CMakeLists.txt
++++ b/tools/tt-alchemist/csrc/CMakeLists.txt
+@@ -131,14 +131,12 @@ add_custom_command(
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libtt_metal.so
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/_ttnncpp.so
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libdevice.so
+-    ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libtt_stl.so
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libtracy.so.0.10.0
+   DEPENDS ${ALCHEMIST_LIBRARY_NAME} ${PYTHON_BUILD_DIR}/tt_alchemist/lib
+   COMMAND ${CMAKE_COMMAND} -E copy $<TARGET_FILE:${ALCHEMIST_LIBRARY_NAME}> ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+   COMMAND ${CMAKE_COMMAND} -E copy ${TTMETAL_LIBRARY_DIR}/libtt_metal.so ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+   COMMAND ${CMAKE_COMMAND} -E copy ${TTMETAL_LIBRARY_DIR}/_ttnncpp.so ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+   COMMAND ${CMAKE_COMMAND} -E copy ${TTMETAL_LIBRARY_DIR}/libdevice.so ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+-  COMMAND ${CMAKE_COMMAND} -E copy ${TTMETAL_LIBRARY_DIR}/libtt_stl.so ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+   COMMAND ${CMAKE_COMMAND} -E copy ${TTMETAL_LIBRARY_DIR}/libtracy.so.0.10.0 ${PYTHON_BUILD_DIR}/tt_alchemist/lib/
+   COMMENT "Copying shared libraries to Python package"
+ )
+@@ -170,14 +168,7 @@ add_custom_target(build-wheel-tt-alchemist
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libdevice.so
+     ${PYTHON_BUILD_DIR}/tt_alchemist/lib/libtracy.so.0.10.0
+     tt_alchemist_copy_templates
+-  COMMAND ${Python3_EXECUTABLE} -m pip wheel -w ${CMAKE_CURRENT_BINARY_DIR}/dist ${PYTHON_BUILD_DIR}
++  COMMAND ${Python3_EXECUTABLE} -m build --skip-dependency-check --outdir ${CMAKE_CURRENT_BINARY_DIR}/dist
+   WORKING_DIRECTORY ${PYTHON_BUILD_DIR}
+   COMMENT "Building tt-alchemist wheel"
+ )
+-
+-# Install tt-alchemist wheel
+-add_custom_target(tt-alchemist
+-  DEPENDS build-wheel-tt-alchemist
+-  COMMAND ${Python3_EXECUTABLE} -m pip install --force-reinstall ${CMAKE_CURRENT_BINARY_DIR}/dist/*.whl
+-  COMMENT "Installing tt-alchemist wheel"
+-)
diff --git a/pkgs/by-name/tt/tt-mlir/fix-ttnn-dialect-pipelines.diff b/pkgs/by-name/tt/tt-mlir/fix-ttnn-dialect-pipelines.diff
new file mode 100644
index 000000000000..08368ced8e0e
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-ttnn-dialect-pipelines.diff
@@ -0,0 +1,93 @@
+diff --git a/include/ttmlir/Dialect/TTNN/Pipelines/TTNNPipelines.h b/include/ttmlir/Dialect/TTNN/Pipelines/TTNNPipelines.h
+index 2e9f5611..06c871f1 100644
+--- a/include/ttmlir/Dialect/TTNN/Pipelines/TTNNPipelines.h
++++ b/include/ttmlir/Dialect/TTNN/Pipelines/TTNNPipelines.h
+@@ -333,15 +333,24 @@ struct TTNNBackendToEmitPyPipelineOptions
+ // Inherit from TTIRToTTNNBackendPipelineOptions and
+ // TTNNBackendToEmitCPipelineOptions to reuse the options.
+ //
+-struct TTIRToEmitCPipelineOptions : public TTIRToTTNNBackendPipelineOptions,
+-                                    public TTNNBackendToEmitCPipelineOptions {};
++struct TTIRToEmitCPipelineOptions : public TTIRToTTNNBackendPipelineOptions {
++  Option<bool> targetDylib{*this, "target-dylib",
++                           llvm::cl::desc("Tailor passes for dylib target."),
++                           llvm::cl::init(false)};
++
++  Option<bool> tuplifyInputIfEmpty{
++      *this, "tuplify-input-if-empty",
++      llvm::cl::desc("Whether to create an empty tuple if no inputs to forward "
++                     "function. This should only be used if the `target-dylib` "
++                     "option is set to `true`"),
++      llvm::cl::init(false)};
++};
+ 
+ // TTIR to EmitPy pipeline options.
+ // Inherit from TTIRToTTNNBackendPipelineOptions and
+ // TTNNBackendToEmitPyPipelineOptions to reuse the options.
+ //
+-struct TTIRToEmitPyPipelineOptions : public TTIRToTTNNBackendPipelineOptions,
+-                                     public TTNNBackendToEmitPyPipelineOptions {
++struct TTIRToEmitPyPipelineOptions : public TTIRToTTNNBackendPipelineOptions {
+ };
+ 
+ //===----------------------------------------------------------------------===//
+@@ -366,11 +375,11 @@ void createTTNNPipelineDeallocPass(
+ void createTTIRToTTNNBackendPipeline(
+     OpPassManager &pm, const TTIRToTTNNBackendPipelineOptions &options);
+ 
+-void createTTNNBackendToEmitCPipeline(
+-    OpPassManager &pm, const TTNNBackendToEmitCPipelineOptions &options);
++template<typename T> void createTTNNBackendToEmitCPipeline(
++    OpPassManager &pm, const T &options);
+ 
+-void createTTNNBackendToEmitPyPipeline(
+-    OpPassManager &pm, const TTNNBackendToEmitPyPipelineOptions &options);
++template<typename T> void createTTNNBackendToEmitPyPipeline(
++    OpPassManager &pm, const T &options);
+ 
+ void createTTIRToEmitCPipeline(OpPassManager &pm,
+                                const TTIRToEmitCPipelineOptions &options);
+diff --git a/lib/Dialect/TTNN/Pipelines/TTNNPipelines.cpp b/lib/Dialect/TTNN/Pipelines/TTNNPipelines.cpp
+index 3bdd1858..e91b54e5 100644
+--- a/lib/Dialect/TTNN/Pipelines/TTNNPipelines.cpp
++++ b/lib/Dialect/TTNN/Pipelines/TTNNPipelines.cpp
+@@ -202,8 +202,8 @@ void createTTIRToTTNNBackendPipeline(
+   ttir::createTTIRToCPUPipeline(pm, linalgToLLVMOptions);
+ }
+ 
+-void createTTNNBackendToEmitCPipeline(
+-    OpPassManager &pm, const TTNNBackendToEmitCPipelineOptions &options) {
++template<typename T> void createTTNNBackendToEmitCPipeline(
++    OpPassManager &pm, const T &options) {
+   pm.addPass(ttcore::createTTCoreUnwrapDeviceModulePass());
+ 
+   if (options.targetDylib) {
+@@ -224,8 +224,8 @@ void createTTNNBackendToEmitCPipeline(
+   pm.addPass(createConvertTTNNToEmitCPass());
+ }
+ 
+-void createTTNNBackendToEmitPyPipeline(
+-    OpPassManager &pm, const TTNNBackendToEmitPyPipelineOptions &options) {
++template<typename T> void createTTNNBackendToEmitPyPipeline(
++    OpPassManager &pm, const T &options) {
+ 
+   pm.addPass(ttcore::createTTCoreUnwrapDeviceModulePass());
+ 
+@@ -280,7 +280,7 @@ void registerTTNNPipelines() {
+       mlir::tt::ttnn::TTNNBackendToEmitCPipelineOptions>(
+       "ttnn-backend-to-emitc-pipeline",
+       "Pipeline lowering TTNN backend to EmitC.",
+-      mlir::tt::ttnn::createTTNNBackendToEmitCPipeline);
++      mlir::tt::ttnn::createTTNNBackendToEmitCPipeline<TTNNBackendToEmitCPipelineOptions>);
+ 
+   // TTNN backend to EmitPy pipeline.
+   //
+@@ -288,7 +288,7 @@ void registerTTNNPipelines() {
+       mlir::tt::ttnn::TTNNBackendToEmitPyPipelineOptions>(
+       "ttnn-backend-to-emitpy-pipeline",
+       "Pipeline lowering TTNN backend to EmitPy.",
+-      mlir::tt::ttnn::createTTNNBackendToEmitPyPipeline);
++      mlir::tt::ttnn::createTTNNBackendToEmitPyPipeline<TTNNBackendToEmitPyPipelineOptions>);
+ 
+   // TTIR to EmitC pipeline.
+   //
diff --git a/pkgs/by-name/tt/tt-mlir/fix-version.diff b/pkgs/by-name/tt/tt-mlir/fix-version.diff
new file mode 100644
index 000000000000..86d3490ec267
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/fix-version.diff
@@ -0,0 +1,70 @@
+--- a/cmake/modules/TTMLIRVersion.cmake	2025-09-20 16:00:33.861089067 -0700
++++ b/cmake/modules/TTMLIRVersion.cmake	2025-09-20 16:01:24.162189055 -0700
+@@ -1,67 +1,3 @@
+-# get git commit hash
+-execute_process(
+-  COMMAND git rev-parse HEAD
+-  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-  OUTPUT_VARIABLE TTMLIR_GIT_HASH
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-
+-# Check if tags exist and fetch from remote if they don't
+-execute_process(
+-  COMMAND git tag -l "v[0-9]*.[0-9]*"
+-  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-  OUTPUT_VARIABLE EXISTING_TAGS
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-
+-if("${EXISTING_TAGS}" STREQUAL "")
+-  message(STATUS "No version tags found locally. Fetching tags from upstream...")
+-
+-  # Check if 'upstream' is set
+-  execute_process(
+-    COMMAND git remote
+-    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-    OUTPUT_VARIABLE REMOTES
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-  )
+-
+-  # Add 'upstream' if not already present
+-  if(NOT "${REMOTES}" MATCHES "upstream")
+-    execute_process(
+-      COMMAND git remote add upstream https://github.com/tenstorrent/tt-mlir.git
+-      WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-    )
+-  endif()
+-
+-  execute_process(
+-    COMMAND git fetch --tags upstream
+-    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-  )
+-endif()
+-
+-# get the latest tag from git matching 'v<major>.<minor>' format
+-# (note: matching a glob(7) pattern, not a regex)
+-execute_process(
+-  COMMAND git describe --tags --match v[0-9]*.[0-9]* --abbrev=0
+-  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-  OUTPUT_VARIABLE GIT_TAG
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-
+-# get the number of commits since the latest tag
+-execute_process(
+-  COMMAND git rev-list ${GIT_TAG}..HEAD --count
+-  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}
+-  OUTPUT_VARIABLE GIT_COMMITS
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-
+-# Extract the major and minor version from the tag (assumes tags are in "major.minor" format)
+-string(REGEX MATCH "^v([0-9]+)\\.([0-9]+)$" GIT_TAG_MATCH ${GIT_TAG})
+-set(TTMLIR_VERSION_MAJOR ${CMAKE_MATCH_1})
+-set(TTMLIR_VERSION_MINOR ${CMAKE_MATCH_2})
+-set(TTMLIR_VERSION_PATCH ${GIT_COMMITS})
+-
+ message(STATUS "Project commit hash: ${TTMLIR_GIT_HASH}")
+ message(STATUS "Project version: ${TTMLIR_VERSION_MAJOR}.${TTMLIR_VERSION_MINOR}.${TTMLIR_VERSION_PATCH}")
+ 
diff --git a/pkgs/by-name/tt/tt-mlir/package.nix b/pkgs/by-name/tt/tt-mlir/package.nix
new file mode 100644
index 000000000000..6802eda93845
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/package.nix
@@ -0,0 +1,378 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  ninja,
+  python3,
+  tt-metal,
+  sphinx,
+  doxygen,
+  graphviz,
+  gtest,
+  protobuf_21,
+  flatbuffers,
+  buildPackages,
+  targetPackages,
+  llvmPackages_21,
+  git,
+  blas,
+  capstone,
+  pkg-config,
+  pkgsStatic,
+}@pkgs:
+let
+  python-env = python3.withPackages (
+    pythonPackages: with pythonPackages; [
+      distutils
+      pybind11
+      pip
+      torch
+      setuptools
+      wheel
+      build
+      click
+      nanobind
+      installer
+    ]
+  );
+
+  flatbuffers_24 = flatbuffers.overrideAttrs (
+    f: p: {
+      version = "24.3.25";
+
+      src = fetchFromGitHub {
+        owner = "google";
+        repo = "flatbuffers";
+        rev = "v${f.version}";
+        hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
+      };
+    }
+  );
+
+  protobuf_21 =
+    (pkgsStatic.protobuf_21.overrideAttrs (
+      f: p: {
+        version = "21.12";
+
+        src = fetchFromGitHub {
+          owner = "protocolbuffers";
+          repo = "protobuf";
+          tag = "v21.12";
+          hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
+        };
+      }
+    )).override
+      {
+        abseil-cpp = pkgsStatic.abseil-cpp;
+      };
+
+  tt-metal =
+    (pkgs.tt-metal.overrideAttrs (
+      f: p: {
+        # Must be set to this or else the version parsing fails
+        version = "0.63.0";
+
+        src = fetchFromGitHub {
+          owner = "tenstorrent";
+          repo = "tt-metal";
+          rev = "aa1920c90df3b4f973adb2142217aed72ca25ebe";
+          fetchSubmodules = true;
+          hash = "sha256-/fW60xMyRGA4P6vFXIdy02T5Q5v/Tllbnjo5XZjkyB0=";
+        };
+
+        postPatch = p.postPatch + ''
+          cp ${./sfpi-version.sh} tt_metal/sfpi-version.sh
+
+          chmod +x tt_metal/llrt/hal/codegen/codegen.sh
+          patchShebangs tt_metal/llrt/hal/codegen/codegen.sh
+        '';
+
+        preConfigure = p.preConfigure + ''
+          # For some reason, protobuf tries to find things here on install.
+          mkdir -p build/_deps/protobuf-build/nix
+          ln -s /nix/store build/_deps/protobuf-build/nix/store
+        '';
+
+        passthru.deps = p.passthru.deps // {
+          protobuf = protobuf_21.src;
+        };
+      }
+    )).override
+      {
+        stdenv = clangStdenv;
+      };
+in
+clangStdenv.mkDerivation (
+  finalAttrs:
+  let
+    inherit (finalAttrs.passthru) llvmPackages;
+  in
+  {
+    pname = "tt-mlir";
+    version = "0.4.0.dev20250920";
+
+    src = fetchFromGitHub {
+      owner = "tenstorrent";
+      repo = "tt-mlir";
+      tag = finalAttrs.version;
+      hash = "sha256-51tygkRLzb6XXCeZ1Fg/uN51qdM3xYdjMozFcuolBts=";
+    };
+
+    METAL_SRC_DIR = tt-metal.src;
+    METAL_LIB_DIR = "${tt-metal}/lib";
+
+    TTMLIR_TOOLCHAIN_DIR = placeholder "out";
+    TTMLIR_ENV_ACTIVATED = 1;
+
+    inherit (tt-metal) cpm;
+
+    patches = [
+      ./fix-python.diff
+      ./fix-version.diff
+      ./fix-system-header-prefix.diff
+      ./fix-ttnn-dialect-pipelines.diff
+      ./add-metal-config-args.diff
+      ./add-model-explorer-source.diff
+      ./fix-metal.diff
+      ./fix-tt-stl.diff
+      ./fix-runtime.diff
+      ./fix-linking-order.patch
+    ];
+
+    postUnpack = ''
+      chmod +x $sourceRoot/tools/scripts/sha256-include-gen.py
+      patchShebangs $sourceRoot/tools/scripts/sha256-include-gen.py
+
+      # tt-mlir wants a built version of tt-metal but also the source code.
+      mkdir -p $sourceRoot/third_party/tt-metal/src/
+      cp -r ${tt-metal.src} $sourceRoot/third_party/tt-metal/src/tt-metal
+      chmod -R u+w $sourceRoot/third_party/tt-metal/src/tt-metal
+
+      mkdir -p $sourceRoot/build/tt_metal
+      ln -s $sourceRoot/third_party/tt-metal/src/tt-metal/build $sourceRoot/build/tt_metal
+
+      mkdir -p "$sourceRoot/third_party/tt-metal/src/tt-metal/runtime"
+      ln -s "${tt-metal.sfpi}" "$sourceRoot/third_party/tt-metal/src/tt-metal/runtime/sfpi"
+
+      cp ${tt-metal.cpm} $sourceRoot/third_party/tt-metal/src/tt-metal/cmake/CPM.cmake
+      cp ${tt-metal.cpm} $sourceRoot/third_party/tt-metal/src/tt-metal/tt_metal/third_party/umd/cmake/CPM.cmake
+
+      mkdir -p $sourceRoot/tools/explorer/model-explorer/src/
+      cp -r ${
+        fetchFromGitHub {
+          owner = "tenstorrent";
+          repo = "model-explorer";
+          rev = "a8c2343ea437b045c7a4a59cd8c43d94940e484c";
+          hash = "sha256-abYG8My1Tv/yIOpKklkgwbB77rGkcM25F5U4LGyjl2M=";
+        }
+      } $sourceRoot/tools/explorer/model-explorer/src/model-explorer
+      chmod -R u+w $sourceRoot/tools/explorer/model-explorer/src/model-explorer
+
+      # Tries calling pip in a way that breaks
+      cat << EOF > $sourceRoot/runtime/tools/chisel/CMakeLists.txt
+      add_custom_target(chisel COMMENT "python chisel package")
+      add_custom_command(
+        COMMAND echo
+        TARGET chisel
+      )
+      EOF
+
+      pushd $sourceRoot/third_party/tt-metal/src/tt-metal/
+      ${tt-metal.postPatch}
+      ${tt-metal.preConfigure}
+
+      echo "find_package(FlatBuffers REQUIRED)" >> cmake/flatbuffers.cmake
+
+      cp -r ${tt-metal}/include $OLDPWD/$sourceRoot/build/include
+      chmod -R u+w $OLDPWD/$sourceRoot/build/include
+
+      rm -rf $OLDPWD/$sourceRoot/build/include/spdlog
+      rm -rf $OLDPWD/$sourceRoot/build/include/ttnn
+
+      cp -r build/_deps/spdlog-src/include/spdlog $OLDPWD/$sourceRoot/build/include/spdlog
+      cp build/_deps/reflect-src/reflect $OLDPWD/$sourceRoot/build/include/reflect
+
+      # Collides with tt-metal's enchantum headers
+      rm -rf build/_deps/enchantum-src/enchantum/include/
+
+      # CMake decides to make these paths required and calls flatc from it
+      # Why? I have no idea.
+
+      mkdir -p build/tt_metal
+      ln -s ${lib.getExe flatbuffers_24} build/tt_metal/flatc
+
+      mkdir -p build/tt_metal/fabric
+      ln -s ${lib.getExe flatbuffers_24} build/tt_metal/fabric/flatc
+
+      mkdir -p build/tt_metal/impl
+      ln -s ${lib.getExe flatbuffers_24} build/tt_metal/impl/flatc
+
+      mkdir -p build/tt_metal/distributed
+      ln -s ${lib.getExe flatbuffers_24} build/tt_metal/distributed/flatc
+
+      mkdir -p build/_deps/protobuf-build
+      cp ${protobuf_21}/lib/lib* build/_deps/protobuf-build
+
+      mkdir -p build/ttnn
+      ln -s ${lib.getExe flatbuffers_24} build/ttnn/flatc
+      cp ${tt-metal}/lib/_ttnn* build/ttnn/
+
+      cp ${tt-metal}/lib/libtt_metal* build/tt_metal/
+
+      mkdir -p build/tt_metal/third_party/umd/device
+      cp ${tt-metal}/lib/libdevice* build/tt_metal/third_party/umd/device/
+
+      cp -r ${tt-metal}/lib build/lib
+      chmod -R u+w build
+
+      # For some reason, CMake wants to prefix things in the build directory
+      # even if they live in the nix store.
+      mkdir -p build/nix
+      ln -s /nix/store build/nix/store
+      popd
+    '';
+
+    preConfigure = ''
+      # Something "env/activate" does and the CMake wants
+      export TT_METAL_HOME=$(readlink -f ../$sourceRoot/third_party/tt-metal/src/tt-metal)
+
+      # tt-mlir cannot find its own headers
+      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$(readlink -f ../$sourceRoot/include) -I$(readlink -f ../$sourceRoot/build/include)"
+
+      cmakeFlagsArray+=(
+        -DMODEL_EXPLORER_SOURCE_DIR=$(readlink -f ../$sourceRoot/tools/explorer/model-explorer/src/model-explorer)
+        -DMETAL_SOURCE_DIR=$(readlink -f ../$sourceRoot/third_party/tt-metal/src/tt-metal)
+      )
+
+      mkdir -p tools/tt-alchemist/python/tt_alchemist/lib
+    '';
+
+    postConfigure = ''
+      for p in $(grep --only-matching -rE 'include[A-Za-z\/]+\/mlir-tblgen' build.ninja | sed 's/\/mlir-tblgen//'); do
+        mkdir -p $p
+        rm -rf $p/mlir-tblgen
+        ln -s ${lib.getExe' llvmPackages.tblgen "mlir-tblgen"} $p/mlir-tblgen
+      done
+
+      ln -s ${lib.getExe' llvmPackages.tblgen "mlir-tblgen"} python/mlir-tblgen
+      touch ../third_party/tt-metal/src/tt-metal/build/cmake_install.cmake
+    '';
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+      python-env
+      llvmPackages.llvm.dev
+      llvmPackages.tblgen
+      sphinx
+      doxygen
+      graphviz
+      flatbuffers_24
+      git
+      pkg-config
+    ];
+
+    buildInputs = [
+      llvmPackages.llvm
+      (llvmPackages.mlir.overrideAttrs (
+        f: p: {
+          patches = p.patches or [ ] ++ [
+            (fetchpatch {
+              url = "https://github.com/llvm/llvm-project/commit/9349484e8f4c306318f75862ed25be6ec4c30ab8.patch";
+              stripLen = 1;
+              hash = "sha256-Oun5kmDfDXncb4BU+bEMweL+0sQsx5TOldx1kqvPy+g=";
+            })
+          ];
+
+          nativeBuildInputs = p.nativeBuildInputs or [ ] ++ [
+            (python3.withPackages (
+              pythonPackages: with pythonPackages; [
+                pybind11
+                nanobind
+              ]
+            ))
+          ];
+
+          cmakeFlags = p.cmakeFlags or [ ] ++ [
+            (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
+            (lib.cmakeBool "MLIR_INCLUDE_TESTS" true)
+          ];
+        }
+      ))
+      gtest
+      blas
+      capstone
+    ]
+    ++ tt-metal.buildInputs;
+
+    cmakeFlags = [
+      (lib.cmakeFeature "TTMLIR_GIT_HASH" "57f4afd4a32f55150739546a9d6a3ff5cb0cc0d8")
+      (lib.cmakeFeature "TTMLIR_VERSION_MAJOR" (lib.versions.major finalAttrs.version))
+      (lib.cmakeFeature "TTMLIR_VERSION_MINOR" (lib.versions.minor finalAttrs.version))
+      (lib.cmakeFeature "TTMLIR_VERSION_PATCH" (lib.versions.patch finalAttrs.version))
+      (lib.cmakeBool "TTMLIR_ENABLE_RUNTIME" true)
+      (lib.cmakeBool "TT_RUNTIME_ENABLE_TTNN" true)
+      (lib.cmakeBool "TT_RUNTIME_ENABLE_TTMETAL" true)
+      (lib.cmakeBool "TT_RUNTIME_ENABLE_PERF_TRACE" true)
+      (lib.cmakeBool "TTMLIR_ENABLE_BINDINGS_PYTHON" true)
+      (lib.cmakeFeature "METAL_CONFIG_ARGS" (
+        lib.concatStringsSep ";" [
+          (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+          (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
+          (lib.cmakeFeature "VERSION_NUMERIC" tt-metal.version)
+          (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+        ]
+      ))
+    ];
+
+    NIX_CFLAGS_COMPILE = builtins.toString [
+      "-I${lib.getDev llvmPackages.mlir}/include"
+      "-Wno-error"
+    ];
+
+    ninjaFlags = [
+      "all"
+      "build-wheel-tt-alchemist"
+      "ttrt"
+      "chisel"
+      "explorer"
+    ];
+
+    postInstall = ''
+      find . -name '*.whl' -exec python -m installer --prefix $out {} \;
+
+      cp ./runtime/python/_ttmlir_runtime.cpython-* $out/${python3.sitePackages}/ttrt/runtime/
+      cp ./runtime/lib/lib* $out/lib
+
+      rm -rf $out/src $out/python_packages
+      mv $out/$out/lib/* $out/lib
+      rm -rf $out/$out
+    '';
+
+    # tt-mlir uses a custom LLVM fork that is based on a stable version
+    passthru.llvmPackages = llvmPackages_21.override rec {
+      name = "llvm";
+      version = "21.0.0-unstable-2025-06-30";
+      gitRelease = {
+        rev = "f8cb7987c64dcffb72414a40560055cb717dbf74";
+        rev-version = version;
+        sha256 = "sha256-USaI+viu/LbRSCq5rQe+ca6vnExLsRhWiFktO553dvk=";
+      };
+      officialRelease = null;
+      buildLlvmTools = buildPackages.tt-mlir.passthru.llvmPackages.tools;
+      targetLlvmLibraries =
+        targetPackages.tt-mlir.passthru.llvmPackages.libraries or llvmPackages.libraries;
+      targetLlvm = targetPackages.tt-mlir.passthru.llvmPackages.llvm or llvmPackages.llvm;
+    };
+
+    meta = {
+      description = "Compiler project aimed at defining MLIR dialects to abstract compute on Tenstorrent AI accelerators";
+      homepage = "https://github.com/tenstorrent/tt-mlir";
+      maintainers = with lib.maintainers; [ RossComputerGuy ];
+      license = with lib.licenses; [ asl20 ];
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/by-name/tt/tt-mlir/sfpi-version.sh b/pkgs/by-name/tt/tt-mlir/sfpi-version.sh
new file mode 100644
index 000000000000..4ed441da3f49
--- /dev/null
+++ b/pkgs/by-name/tt/tt-mlir/sfpi-version.sh
@@ -0,0 +1,13 @@
+# set SFPI release version information
+
+sfpi_version=v6.16.1
+sfpi_url=https://github.com/tenstorrent/sfpi/releases/download
+
+# convert md5 file into these variables
+# sed 's/^\([0-9a-f]*\) \*sfpi-\([a-z0-9_A-Z]*\)\.\([a-z]*\)$/sfpi_\2_\3_md5=\1/'
+sfpi_aarch64_txz_md5=b500c36c84c780259a5e4ba95def2339
+sfpi_aarch64_deb_md5=5fbcfd2da0c445bf8a1235513958b46e
+sfpi_aarch64_rpm_md5=a16ebf12ea2a0070909599a4b73b5d21
+sfpi_x86_64_txz_md5=faf2e68c95544eec714a607712b6cdf0
+sfpi_x86_64_deb_md5=87575d71b03571fa5be20051f41137df
+sfpi_x86_64_rpm_md5=5286554401f85379ca59b0c3c43f0746

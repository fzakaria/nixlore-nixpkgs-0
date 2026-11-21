From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wip: hailort_4: init at 4.24.0
Date: Sat, 21 Nov 2026 04:46:14 +0000
Message-ID: <591153.patch.0c46b70e7d40@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153/commits/0c46b70e7d402b69aa0f0db2571248a0c5075766
X-GitHub-Login: Gravydigger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an unfinished mess. This version is stuck on CXX14 and we don't
like that one bit.

Also required lots of patching and still wants more.
---
 pkgs/by-name/ha/hailort_4/cxx-17-compat.patch | 288 ++++++++++++++++++
 .../ha/hailort_4/drop-cli11-completions.patch |   9 +
 pkgs/by-name/ha/hailort_4/fmt-compat.patch    | 104 +++++++
 pkgs/by-name/ha/hailort_4/package.nix         |  82 +++++
 pkgs/by-name/ha/hailort_4/system-deps.patch   | 286 +++++++++++++++++
 5 files changed, 769 insertions(+)
 create mode 100644 pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
 create mode 100644 pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
 create mode 100644 pkgs/by-name/ha/hailort_4/fmt-compat.patch
 create mode 100644 pkgs/by-name/ha/hailort_4/package.nix
 create mode 100644 pkgs/by-name/ha/hailort_4/system-deps.patch

diff --git a/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch b/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
new file mode 100644
index 000000000000..aff274adc9de
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
@@ -0,0 +1,288 @@
+commit ee097df0796bad498b16ebd170d0fd304b3e5db0
+Author: Martin Weinelt <hexa@gaia.lossy.network>
+Date:   Mon Nov 16 14:42:17 2026 +0100
+
+    Update CXX_Standard to 17
+
+diff --git a/hailort/common/CMakeLists.txt b/hailort/common/CMakeLists.txt
+index ca7d2be..30c7302 100644
+--- a/hailort/common/CMakeLists.txt
++++ b/hailort/common/CMakeLists.txt
+@@ -47,7 +47,7 @@ if(CMAKE_SYSTEM_NAME STREQUAL QNX)
+ endif()
+ 
+ set_target_properties(hailort_common PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD 17
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     POSITION_INDEPENDENT_CODE ON
+diff --git a/hailort/hailort_service/CMakeLists.txt b/hailort/hailort_service/CMakeLists.txt
+index 1b1232d..72f5d89 100644
+--- a/hailort/hailort_service/CMakeLists.txt
++++ b/hailort/hailort_service/CMakeLists.txt
+@@ -15,7 +15,7 @@ add_executable(hailort_service
+     ${HAILORT_SERVICE_OS_DIR}/hailort_service.cpp
+ )
+ target_compile_options(hailort_service PRIVATE ${HAILORT_COMPILE_OPTIONS})
+-set_property(TARGET hailort_service PROPERTY CXX_STANDARD 14)
++set_property(TARGET hailort_service PROPERTY CXX_STANDARD 17)
+ target_link_libraries(hailort_service
+     libhailort
+     hailort_common
+diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.txt
+index 8b3c0cf..c0bc266 100644
+--- a/hailort/hailortcli/CMakeLists.txt
++++ b/hailort/hailortcli/CMakeLists.txt
+@@ -61,7 +61,7 @@ add_executable(hailortcli
+ )
+ 
+ target_compile_options(hailortcli PRIVATE ${HAILORT_COMPILE_OPTIONS})
+-set_property(TARGET hailortcli PROPERTY CXX_STANDARD 14)
++set_property(TARGET hailortcli PROPERTY CXX_STANDARD 17)
+ 
+ # Link with a relative libhailort
+ set_property(TARGET hailortcli PROPERTY INSTALL_RPATH "$ORIGIN")
+diff --git a/hailort/hrpc_protocol/CMakeLists.txt b/hailort/hrpc_protocol/CMakeLists.txt
+index fce92db..fe88701 100644
+--- a/hailort/hrpc_protocol/CMakeLists.txt
++++ b/hailort/hrpc_protocol/CMakeLists.txt
+@@ -5,7 +5,7 @@ get_filename_component(PROTO_HEADER_DIRECTORY ${PROTO_RPC_HEADER} DIRECTORY)
+ 
+ add_library(rpc_proto STATIC EXCLUDE_FROM_ALL ${PROTO_RPC_SRC} ${PROTO_RPC_HEADER})
+ target_link_libraries(rpc_proto libprotobuf-lite)
+-set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
+     target_compile_options(rpc_proto PRIVATE /wd4244)
+diff --git a/hailort/libhailort/CMakeLists.txt b/hailort/libhailort/CMakeLists.txt
+index cd48c05..f1c432a 100644
+--- a/hailort/libhailort/CMakeLists.txt
++++ b/hailort/libhailort/CMakeLists.txt
+@@ -15,7 +15,7 @@ protobuf_generate_python(PROTO_HEF_PY tracer_profiler.proto)
+ 
+ add_library(hef_proto ${PROTO_HEF_SRC} ${PROTO_HEF_HEADER} ${PROTO_HEF_PY})
+ target_link_libraries(hef_proto libprotobuf-lite)
+-set_target_properties(hef_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(hef_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
+     target_compile_options(hef_proto PRIVATE /wd4244)
+@@ -30,7 +30,7 @@ target_include_directories(hef_proto
+ protobuf_generate_cpp(PROTO_SCHEDULER_MON_SRC PROTO_SCHEDULER_MON_HEADR scheduler_mon.proto)
+ add_library(scheduler_mon_proto ${PROTO_SCHEDULER_MON_SRC} ${PROTO_SCHEDULER_MON_HEADR})
+ target_link_libraries(scheduler_mon_proto libprotobuf-lite)
+-set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     target_compile_options(scheduler_mon_proto PRIVATE /wd4244)
+ endif()
+@@ -44,7 +44,7 @@ target_include_directories(scheduler_mon_proto
+ protobuf_generate_cpp(PROTO_PROFILER_SRC PROTO_PROFILER_HEADR tracer_profiler.proto)
+ add_library(profiler_proto ${PROTO_PROFILER_SRC} ${PROTO_PROFILER_HEADR})
+ target_link_libraries(profiler_proto libprotobuf-lite)
+-set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     target_compile_options(profiler_proto PRIVATE /wd4244)
+ endif()
+diff --git a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
+index fbcea90..20ceaa7 100644
+--- a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
++++ b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
+@@ -35,10 +35,10 @@ endif ()
+ 
+ add_library(gsthailo SHARED ${GSTHAILO_SOURCES})
+ 
+-set_property(TARGET gsthailo PROPERTY CXX_STANDARD 14)
++set_property(TARGET gsthailo PROPERTY CXX_STANDARD 17)
+ 
+ set_target_properties(gsthailo PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD 17
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
+diff --git a/hailort/libhailort/bindings/python/src/CMakeLists.txt b/hailort/libhailort/bindings/python/src/CMakeLists.txt
+index c3ab8ad..cd68e19 100644
+--- a/hailort/libhailort/bindings/python/src/CMakeLists.txt
++++ b/hailort/libhailort/bindings/python/src/CMakeLists.txt
+@@ -59,7 +59,7 @@ pybind11_add_module(_pyhailort
+ )
+ 
+ set_target_properties(_pyhailort PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD 17
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
+diff --git a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
+index 1265c94..d92caee 100644
+--- a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
+index 6f0e022..47bcbec 100644
+--- a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
+index 454f2f1..071f2db 100644
+--- a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
+index 46db00c..ee0cf98 100644
+--- a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
+index 7b4c1d6..4bbd66b 100644
+--- a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
+index 15096b5..dc8f1cb 100644
+--- a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
+index bc470c4..3ec9346 100644
+--- a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 17)
+diff --git a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
+index 0b622ab..0275de6 100644
+--- a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
+index a6109cb..a0c87be 100644
+--- a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
+index 2416a8c..03803fa 100644
+--- a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
+index 9c9f670..556977f 100644
+--- a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
+index 06d524d..6837549 100644
+--- a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
+index 4c88393..f1d87f9 100644
+--- a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
+index a2608f1..819bd95 100644
+--- a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 17)
+\ No newline at end of file
+diff --git a/hailort/libhailort/src/CMakeLists.txt b/hailort/libhailort/src/CMakeLists.txt
+index 26461f8..fb29fc0 100644
+--- a/hailort/libhailort/src/CMakeLists.txt
++++ b/hailort/libhailort/src/CMakeLists.txt
+@@ -138,7 +138,7 @@ set_target_properties(libhailort PROPERTIES
+     VERSION ${HAILORT_MAJOR_VERSION}.${HAILORT_MINOR_VERSION}.${HAILORT_REVISION_VERSION}
+     # SOVERSION ${HAILORT_MAJOR_VERSION}
+ 
+-    CXX_STANDARD              14
++    CXX_STANDARD 17
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
diff --git a/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
new file mode 100644
index 000000000000..fe1613173a7c
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
@@ -0,0 +1,9 @@
+diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.txt
+index 8b3c0cf..2c1f6f6 100644
+--- a/hailort/hailortcli/CMakeLists.txt
++++ b/hailort/hailortcli/CMakeLists.txt
+@@ -93,4 +93,3 @@ install(TARGETS hailortcli
+    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
+    CONFIGURATIONS Release
+ )
+-cli11_install_completion_file(hailortcli)
diff --git a/pkgs/by-name/ha/hailort_4/fmt-compat.patch b/pkgs/by-name/ha/hailort_4/fmt-compat.patch
new file mode 100644
index 000000000000..5f6685b2056b
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/fmt-compat.patch
@@ -0,0 +1,104 @@
+diff --git a/hailort/common/logger_macros.hpp b/hailort/common/logger_macros.hpp
+index c57298d..052b36a 100644
+--- a/hailort/common/logger_macros.hpp
++++ b/hailort/common/logger_macros.hpp
+@@ -29,7 +29,7 @@
+ #pragma GCC diagnostic ignored "-Wstringop-overflow"
+ #endif
+ #include <spdlog/spdlog.h>
+-#include <spdlog/fmt/ostr.h>
++#include <fmt/ostream.h>
+ #if defined(__linux__) && !defined(__ANDROID__)
+ #pragma GCC diagnostic pop
+ #endif
+diff --git a/hailort/common/utils.hpp b/hailort/common/utils.hpp
+index b49d374..d1857a8 100644
+--- a/hailort/common/utils.hpp
++++ b/hailort/common/utils.hpp
+@@ -18,7 +18,7 @@
+ 
+ #include "common/file_utils.hpp"
+ #include "common/logger_macros.hpp"
+-#include <spdlog/fmt/bundled/core.h>
++#include <fmt/core.h>
+ 
+ #define XXH_INLINE_ALL 1
+ #include "xxhash.h"
+diff --git a/hailort/hailortcli/run2/measurement_live_track.cpp b/hailort/hailortcli/run2/measurement_live_track.cpp
+index f3ae8bf..bd90b5c 100644
+--- a/hailort/hailortcli/run2/measurement_live_track.cpp
++++ b/hailort/hailortcli/run2/measurement_live_track.cpp
+@@ -14,7 +14,7 @@
+ 
+ #include "measurement_live_track.hpp"
+ 
+-#include <spdlog/fmt/fmt.h>
++#include <fmt/fmt.h>
+ #include <sstream>
+ 
+ using namespace hailort;
+diff --git a/hailort/hailortcli/run2/network_live_track.cpp b/hailort/hailortcli/run2/network_live_track.cpp
+index c6bc871..b05455e 100644
+--- a/hailort/hailortcli/run2/network_live_track.cpp
++++ b/hailort/hailortcli/run2/network_live_track.cpp
+@@ -10,7 +10,7 @@
+ #include "network_live_track.hpp"
+ #include "../infer_stats_printer.hpp"
+ 
+-#include <spdlog/fmt/fmt.h>
++#include <fmt/fmt.h>
+ #include <sstream>
+ 
+ size_t NetworkLiveTrack::max_ng_name = 0;
+diff --git a/hailort/hailortcli/run2/timer_live_track.cpp b/hailort/hailortcli/run2/timer_live_track.cpp
+index 8c95a04..b2bd1bc 100644
+--- a/hailort/hailortcli/run2/timer_live_track.cpp
++++ b/hailort/hailortcli/run2/timer_live_track.cpp
+@@ -9,7 +9,7 @@
+ 
+ #include "timer_live_track.hpp"
+ #include "../common.hpp"
+-#include <spdlog/fmt/fmt.h>
++#include <fmt/fmt.h>
+ #include <sstream>
+ 
+ TimerLiveTrack::TimerLiveTrack(std::chrono::milliseconds duration) :
+diff --git a/hailort/hailortcli/run_command.cpp b/hailort/hailortcli/run_command.cpp
+index 54ebc62..39f9a10 100644
+--- a/hailort/hailortcli/run_command.cpp
++++ b/hailort/hailortcli/run_command.cpp
+@@ -30,7 +30,7 @@
+ #include "hailo/vdevice.hpp"
+ #include "hailo/transform.hpp"
+ 
+-#include "spdlog/fmt/fmt.h"
++#include "fmt/fmt.h"
+ 
+ #include <vector>
+ #include <algorithm>
+diff --git a/hailort/libhailort/src/utils/measurement_utils.hpp b/hailort/libhailort/src/utils/measurement_utils.hpp
+index f677417..edf2817 100644
+--- a/hailort/libhailort/src/utils/measurement_utils.hpp
++++ b/hailort/libhailort/src/utils/measurement_utils.hpp
+@@ -87,7 +87,7 @@
+ #define _HAILO_MEASUREMENT_UTILS_HPP_
+ 
+ #include "measurement_utils_internal.hpp"
+-#include <spdlog/fmt/bundled/format.h>
++#include <fmt/format.h>
+ 
+ namespace hailort {
+ namespace utils {
+diff --git a/hailort/libhailort/src/vdma/channel/channel_id.hpp b/hailort/libhailort/src/vdma/channel/channel_id.hpp
+index e9c8de2..3de125e 100644
+--- a/hailort/libhailort/src/vdma/channel/channel_id.hpp
++++ b/hailort/libhailort/src/vdma/channel/channel_id.hpp
+@@ -12,7 +12,7 @@
+ 
+ #include "hailo/hailort.h"
+ #include "common/logger_macros.hpp"
+-#include <spdlog/fmt/bundled/format.h>
++#include <fmt/format.h>
+ #include <sstream>
+ 
+ 
diff --git a/pkgs/by-name/ha/hailort_4/package.nix b/pkgs/by-name/ha/hailort_4/package.nix
new file mode 100644
index 000000000000..a4aaaee660ee
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  cmake,
+  cli11,
+  dotwriter,
+  eigen,
+  fmt,
+  nlohmann_json,
+  protobuf,
+  spdlog,
+  xxhash,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hailort";
+  version = "4.24.0";
+  strictDeps = true;
+
+  src = /tmp/hailort;
+  asrc = fetchFromGitHub {
+    owner = "hailo-ai";
+    repo = "hailort";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NMjAtIyQkX/cJoI7JjB8KRWMJGG4Pzqw0hDXkyR6kQg=";
+  };
+
+  # patches = [
+  #   ./system-deps.patch
+
+  #   # migrate from spdlog/fmt to fmt
+  #   ./fmt-compat.patch
+
+  #   # requires a fork of cli11 from 2022 just for completions
+  #   ./drop-cli11-completions.patch
+  # ];
+
+  postPatch = ''
+    substituteInPlace hailort/cmake/execute_cmake.cmake \
+      --replace-fail "bash" "${lib.getExe bash}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "HAILO_OFFLINE_COMPILATION" true)
+  ];
+
+  buildInputs = [
+    cli11
+    dotwriter
+    eigen
+    fmt
+    nlohmann_json
+    protobuf
+    spdlog
+    xxhash
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex '^4\\..*$'" ];
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "An open source light-weight and high performance inference framework for Hailo devices";
+    homepage = "https://github.com/hailo-ai/hailort";
+    license = with lib.licenses; AND [
+      mit # libhailort, pyhailort, hailortcli
+      lgpl21Plus # hailonet gstreamer plugin
+    ];
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "hailort";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ha/hailort_4/system-deps.patch b/pkgs/by-name/ha/hailort_4/system-deps.patch
new file mode 100644
index 000000000000..22b9f0b5ff2d
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/system-deps.patch
@@ -0,0 +1,286 @@
+diff --git a/hailort/cmake/external/cli11.cmake b/hailort/cmake/external/cli11.cmake
+index 31545f3..24ad9a2 100644
+--- a/hailort/cmake/external/cli11.cmake
++++ b/hailort/cmake/external/cli11.cmake
+@@ -1,20 +1,3 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
+-
+-FetchContent_Declare(
+-    cli11
+-    GIT_REPOSITORY https://github.com/hailo-ai/CLI11.git
+-    GIT_TAG ae78ac41cf225706e83f57da45117e3e90d4a5b4 # Version 2.2.0 + hailo completion
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/cli11-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/cli11-subbuild
+-)
+-
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(cli11)
+-if(NOT cli11_POPULATED)
+-    FetchContent_Populate(cli11)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        add_subdirectory(${cli11_SOURCE_DIR} ${cli11_BINARY_DIR} EXCLUDE_FROM_ALL)
+-    endif()
+-endif()
++find_package(CLI11 CONFIG REQUIRED)
+diff --git a/hailort/cmake/external/dotwriter.cmake b/hailort/cmake/external/dotwriter.cmake
+index 5ee8da9..10ee202 100644
+--- a/hailort/cmake/external/dotwriter.cmake
++++ b/hailort/cmake/external/dotwriter.cmake
+@@ -1,21 +1,20 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_library(DOTWRITER_LIBRARY
++    NAMES dotwriter
++    REQUIRED
++)
+ 
+-FetchContent_Declare(
+-    dotwriter
+-    GIT_REPOSITORY https://github.com/hailo-ai/DotWriter
+-    GIT_TAG e5fa8f281adca10dd342b1d32e981499b8681daf # Version master
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/dotwriter-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/dotwriter-subbuild
++find_path(DOTWRITER_INCLUDE_DIR
++    NAMES DotWriter.h
++    REQUIRED
+ )
+ 
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(dotwriter)
+-if(NOT dotwriter_POPULATED)
+-    FetchContent_Populate(dotwriter)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        add_subdirectory(${dotwriter_SOURCE_DIR} ${dotwriter_BINARY_DIR} EXCLUDE_FROM_ALL)
+-    endif()
+-endif()
+\ No newline at end of file
++if(NOT TARGET dotwriter)
++    add_library(dotwriter STATIC IMPORTED GLOBAL)
++
++    set_target_properties(dotwriter PROPERTIES
++        IMPORTED_LOCATION "${DOTWRITER_LIBRARY}"
++        INTERFACE_INCLUDE_DIRECTORIES "${DOTWRITER_INCLUDE_DIR}"
++    )
++endif()
+diff --git a/hailort/cmake/external/eigen.cmake b/hailort/cmake/external/eigen.cmake
+index 1bb1f66..773a5c2 100644
+--- a/hailort/cmake/external/eigen.cmake
++++ b/hailort/cmake/external/eigen.cmake
+@@ -1,28 +1,7 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_package(Eigen3 CONFIG REQUIRED)
+ 
+-FetchContent_Declare(
+-    eigen
+-    GIT_REPOSITORY https://gitlab.com/libeigen/eigen
+-    GIT_TAG 3147391d946bb4b6c68edd901f2add6ac1f31f8c # Version 3.4.0
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/eigen-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/eigen-subbuild
+-)
+-
+-
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(eigen)
+-if(NOT eigen_POPULATED)
+-    FetchContent_Populate(eigen)
+-    option(EIGEN_BUILD_DOC OFF)
+-    option(BUILD_TESTING OFF)
+-    option(EIGEN_LEAVE_TEST_IN_ALL_TARGET OFF)
+-    option(EIGEN_BUILD_PKGCONFIG OFF)
+-    option(CMAKE_Fortran_COMPILER OFF)
+-
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        add_subdirectory(${eigen_SOURCE_DIR} ${eigen_BINARY_DIR} EXCLUDE_FROM_ALL)
+-    endif()
+-endif()
+\ No newline at end of file
++if(NOT TARGET eigen)
++    add_library(eigen ALIAS Eigen3::Eigen)
++endif()
+diff --git a/hailort/cmake/external/json.cmake b/hailort/cmake/external/json.cmake
+index 8c1d4b3..c74fd61 100644
+--- a/hailort/cmake/external/json.cmake
++++ b/hailort/cmake/external/json.cmake
+@@ -1,21 +1,3 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
+-
+-FetchContent_Declare(
+-    json
+-    GIT_REPOSITORY https://github.com/ArthurSonzogni/nlohmann_json_cmake_fetchcontent.git
+-    GIT_TAG 391786c6c3abdd3eeb993a3154f1f2a4cfe137a0 # Version 3.9.1
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/json-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/json-subbuild
+-)
+-
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(json)
+-if(NOT json_POPULATED)
+-    FetchContent_Populate(json)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        add_subdirectory(${json_SOURCE_DIR} ${json_BINARY_DIR} EXCLUDE_FROM_ALL)
+-    endif()
+-endif()
+\ No newline at end of file
++find_package(nlohmann_json CONFIG REQUIRED)
+diff --git a/hailort/cmake/external/protobuf.cmake b/hailort/cmake/external/protobuf.cmake
+index 1503920..e7f86cf 100644
+--- a/hailort/cmake/external/protobuf.cmake
++++ b/hailort/cmake/external/protobuf.cmake
+@@ -1,67 +1,18 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_package(Protobuf MODULE REQUIRED)
+ 
+-# TODO: support cross generators - https://gitlab.kitware.com/cmake/cmake/-/issues/20536
+-FetchContent_Declare(
+-    protobuf
+-    GIT_REPOSITORY  https://github.com/protocolbuffers/protobuf.git
+-    GIT_TAG         f0dc78d7e6e331b8c6bb2d5283e06aa26883ca7c # v21.12
+-    GIT_SHALLOW     TRUE
+-    SOURCE_DIR      ${HAILO_EXTERNAL_DIR}/protobuf-src
+-    SUBBUILD_DIR    ${HAILO_EXTERNAL_DIR}/protobuf-subbuild
+-)
++message(STATUS "Using system protobuf: ${Protobuf_VERSION}")
++message(STATUS "Protobuf compiler: ${Protobuf_PROTOC_EXECUTABLE}")
++message(STATUS "Protobuf libraries: ${Protobuf_LIBRARIES}")
+ 
+-FetchContent_GetProperties(protobuf)
+-if(NOT protobuf_POPULATED)
+-    FetchContent_Populate(protobuf)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        message(STATUS "Building protobuf::protoc...")
+-        include(${CMAKE_CURRENT_LIST_DIR}/../execute_cmake.cmake)
+-        set(TOOL_BUILD_TYPE "Release")
+-        set(PROTOBUF_INSTALL_DIR ${HAILO_EXTERNAL_DIR}/protobuf-install)
+-
+-        execute_cmake(
+-            SOURCE_DIR ${HAILO_EXTERNAL_DIR}/protobuf-src
+-            BUILD_DIR ${HAILO_EXTERNAL_DIR}/protobuf-build
+-            CONFIGURE_ARGS
+-                -DCMAKE_BUILD_TYPE=${TOOL_BUILD_TYPE}
+-                -DCMAKE_INSTALL_PREFIX=${PROTOBUF_INSTALL_DIR}
+-
+-                -Dprotobuf_BUILD_TESTS:BOOL=OFF
+-                -Dprotobuf_WITH_ZLIB:BOOL=OFF
+-                -Dprotobuf_MSVC_STATIC_RUNTIME:BOOL=OFF
+-            BUILD_ARGS
+-                # NOTE: We are installing instead of building protoc because "hailort\external\protobuf-build\cmake\protobuf-targets.cmake" (in Windows) is based on config type.
+-                # TODO: consider importing protobuf_generate_cpp instead? will it solve it?
+-                --config ${TOOL_BUILD_TYPE} --target install ${CMAKE_EXTRA_BUILD_ARGS}
+-            PARALLEL_BUILD
+-        )
+-
+-        if(WIN32)
+-            set(PROTOBUF_CONFIG_DIR ${PROTOBUF_INSTALL_DIR}/cmake)
+-        else()
+-            set(PROTOBUF_CONFIG_DIR ${PROTOBUF_INSTALL_DIR}/lib/cmake/protobuf)
+-        endif()
+-
+-        # Include host protobuf for protoc (https://stackoverflow.com/questions/53651181/cmake-find-protobuf-package-in-custom-directory)
+-        include(${PROTOBUF_CONFIG_DIR}/protobuf-config.cmake)
+-        include(${PROTOBUF_CONFIG_DIR}/protobuf-module.cmake)
+-
+-        set(protobuf_BUILD_TESTS OFF CACHE BOOL "Build protobuf tests" FORCE)
+-        set(protobuf_BUILD_PROTOC_BINARIES OFF CACHE BOOL "Build libprotoc and protoc compiler" FORCE)
+-        set(protobuf_MSVC_STATIC_RUNTIME OFF CACHE BOOL "Protobuf MSVC static runtime" FORCE)
+-        set(protobuf_WITH_ZLIB OFF CACHE BOOL "Compile protobuf with zlib" FORCE)
+-        add_subdirectory(${protobuf_SOURCE_DIR} ${protobuf_BINARY_DIR} EXCLUDE_FROM_ALL)
+-
+-        if(NOT MSVC)
+-            set_target_properties(libprotobuf PROPERTIES POSITION_INDEPENDENT_CODE ON)
+-            set_target_properties(libprotobuf-lite PROPERTIES POSITION_INDEPENDENT_CODE ON)
+-        endif()
+-    endif()
++# HailoRT uses the legacy, un-namespaced target names.
++if(NOT TARGET libprotobuf)
++    add_library(libprotobuf ALIAS protobuf::libprotobuf)
+ endif()
+ 
++if(NOT TARGET libprotobuf-lite)
++    add_library(libprotobuf-lite ALIAS protobuf::libprotobuf-lite)
++endif()
+ 
+-
+-
+-
++set(PROTOC_EXE "${Protobuf_PROTOC_EXECUTABLE}")
+diff --git a/hailort/cmake/external/spdlog.cmake b/hailort/cmake/external/spdlog.cmake
+index 14a0949..587079e 100644
+--- a/hailort/cmake/external/spdlog.cmake
++++ b/hailort/cmake/external/spdlog.cmake
+@@ -1,22 +1,7 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_package(spdlog CONFIG REQUIRED)
+ 
+-FetchContent_Declare(
+-    spdlog
+-    GIT_REPOSITORY https://github.com/gabime/spdlog
+-    GIT_TAG 27cb4c76708608465c413f6d0e6b8d99a4d84302 # version 1.14.1
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/spdlog-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/spdlog-subbuild
+-)
+-
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(spdlog)
+-if(NOT spdlog_POPULATED)
+-    FetchContent_Populate(spdlog)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        add_subdirectory(${spdlog_SOURCE_DIR} ${spdlog_BINARY_DIR} EXCLUDE_FROM_ALL)
+-        set_target_properties(spdlog PROPERTIES POSITION_INDEPENDENT_CODE ON)
+-    endif()
++if(NOT TARGET spdlog)
++    add_library(spdlog ALIAS spdlog::spdlog)
+ endif()
+diff --git a/hailort/cmake/external/xxhash.cmake b/hailort/cmake/external/xxhash.cmake
+index 875bb19..325c971 100644
+--- a/hailort/cmake/external/xxhash.cmake
++++ b/hailort/cmake/external/xxhash.cmake
+@@ -1,23 +1,14 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_path(XXHASH_INCLUDE_DIR NAMES xxhash.h)
++find_library(XXHASH_LIBRARY NAMES xxhash)
+ 
+-FetchContent_Declare(
+-    xxhash
+-    GIT_REPOSITORY https://github.com/Cyan4973/xxHash
+-    GIT_TAG bbb27a5efb85b92a0486cf361a8635715a53f6ba # Version 0.8.2
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/xxhash-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/xxhash-subbuild
+-)
++if(NOT XXHASH_INCLUDE_DIR OR NOT XXHASH_LIBRARY)
++    message(FATAL_ERROR "System xxHash not found")
++endif()
+ 
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(xxhash)
+-if(NOT xxhash_POPULATED)
+-    FetchContent_Populate(xxhash)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        # Add xxhash as a header-only library
+-        add_library(xxhash INTERFACE)
+-        target_include_directories(xxhash INTERFACE ${xxhash_SOURCE_DIR})
+-    endif()
+-endif()
+\ No newline at end of file
++if(NOT TARGET xxhash)
++    add_library(xxhash INTERFACE)
++    target_include_directories(xxhash INTERFACE ${XXHASH_INCLUDE_DIR})
++    target_link_libraries(xxhash INTERFACE ${XXHASH_LIBRARY})
++endif()

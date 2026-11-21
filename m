From: "Gravydigger" <mail@gravydigger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wip: hailort_4: init at 4.24.0
Date: Sat, 21 Nov 2026 04:46:16 +0000
Message-ID: <591153.patch.47c7d1df94f7@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153/commits/47c7d1df94f705b1b1ab4417f72d4121ea5c2610
X-GitHub-Login: Gravydigger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still need to fix ld linker errors, but otherwise now compiles.
---
 pkgs/by-name/do/dotwriter/package.nix         |   5 +-
 .../ha/hailort_4/cpp-20-refactor.patch        |  66 ++++
 pkgs/by-name/ha/hailort_4/cxx-17-compat.patch | 288 ------------------
 pkgs/by-name/ha/hailort_4/cxx-20-compat.patch | 282 +++++++++++++++++
 .../ha/hailort_4/drop-cli11-completions.patch |  61 +++-
 pkgs/by-name/ha/hailort_4/fmt-compat.patch    |  73 +++--
 pkgs/by-name/ha/hailort_4/package.nix         |  37 ++-
 pkgs/by-name/ha/hailort_4/system-deps.patch   |  32 ++
 8 files changed, 515 insertions(+), 329 deletions(-)
 create mode 100644 pkgs/by-name/ha/hailort_4/cpp-20-refactor.patch
 delete mode 100644 pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
 create mode 100644 pkgs/by-name/ha/hailort_4/cxx-20-compat.patch

diff --git a/pkgs/by-name/do/dotwriter/package.nix b/pkgs/by-name/do/dotwriter/package.nix
index 51c9b261d50d..f893be390ed1 100644
--- a/pkgs/by-name/do/dotwriter/package.nix
+++ b/pkgs/by-name/do/dotwriter/package.nix
@@ -6,7 +6,6 @@
   unstableGitUpdater,
   hailort_4,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "dotwriter";
   version = "0-unstable-2022-01-10";
@@ -32,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
+  postInstall = ''
+    install -Dm 444 -t $out/include $src/lib/*.h
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ha/hailort_4/cpp-20-refactor.patch b/pkgs/by-name/ha/hailort_4/cpp-20-refactor.patch
new file mode 100644
index 000000000000..4d7b8e16ded2
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/cpp-20-refactor.patch
@@ -0,0 +1,66 @@
+diff --git a/hailort/libhailort/include/hailo/buffer.hpp b/hailort/libhailort/include/hailo/buffer.hpp
+index 14b82e5..0123b22 100644
+--- a/hailort/libhailort/include/hailo/buffer.hpp
++++ b/hailort/libhailort/include/hailo/buffer.hpp
+@@ -138,7 +138,7 @@ public:
+     // Returns a pointer to the start of the buffer, cast to T*
+     // Note: If this->size() is less than sizeof(T), then part of the data pointed to by the returned pointer
+     //       will be outside of the buffer's bounds.
+-    template<typename T, std::enable_if_t<std::is_pod<T>::value, int> = 0>
++    template<typename T, std::enable_if_t<std::is_trivial<T>::value, int> = 0>
+     T* as_pointer() const
+     {
+         assert(m_size >= sizeof(T));
+@@ -147,7 +147,7 @@ public:
+ 
+     // Returns a copy of the data at the start of the buffer, cast to T
+     // Note: If this->size() is less than sizeof(T), then the copy will hold data that isn't from the buffer!
+-    template<typename T, std::enable_if_t<std::is_pod<T>::value, int> = 0>
++    template<typename T, std::enable_if_t<std::is_trivial<T>::value, int> = 0>
+     T as_type() const
+     {
+         assert(m_size >= sizeof(T));
+@@ -163,7 +163,7 @@ public:
+ 
+     // Returns a reference to the data at the start of the buffer, cast to T
+     // Note: If this->size() is less than sizeof(T), then the reference will hold data that isn't from the buffer!
+-    template<typename T, std::enable_if_t<std::is_pod<T>::value, int> = 0>
++    template<typename T, std::enable_if_t<std::is_trivial<T>::value, int> = 0>
+     T& as_type()
+     {
+         assert(m_size >= sizeof(T));
+@@ -261,7 +261,7 @@ public:
+     // Returns a pointer to the start of the buffer, cast to T*
+     // Note: If this->size() is less than sizeof(T), then part of the data pointed to by the returned pointer
+     //       will be outside of the buffer's bounds.
+-    template<typename T, std::enable_if_t<std::is_pod<T>::value, int> = 0>
++    template<typename T, std::enable_if_t<std::is_trivial<T>::value, int> = 0>
+     T* as_pointer() const
+     {
+         assert(m_size >= sizeof(T));
+diff --git a/hailort/libhailort/src/vdma/channel/channel_id.hpp b/hailort/libhailort/src/vdma/channel/channel_id.hpp
+index 53cbc72..7c03f9d 100644
+--- a/hailort/libhailort/src/vdma/channel/channel_id.hpp
++++ b/hailort/libhailort/src/vdma/channel/channel_id.hpp
+@@ -51,7 +51,7 @@ struct ChannelId
+ template<>
+ struct fmt::formatter<hailort::vdma::ChannelId> : fmt::formatter<fmt::string_view> {
+     template <typename FormatContext>
+-    auto format(const hailort::vdma::ChannelId &input, FormatContext& ctx) -> decltype(ctx.out()) {
++    auto format(const hailort::vdma::ChannelId &input, FormatContext& ctx) const -> decltype(ctx.out()) {
+         std::stringstream ss;
+         ss << static_cast<uint32_t>(input.engine_index) << ":" 
+             << static_cast<uint32_t>(input.channel_index);
+diff --git a/hailort/common/file_utils.cpp b/hailort/common/file_utils.cpp
+index 7f5f71a..8cc17c0 100644
+--- a/hailort/common/file_utils.cpp
++++ b/hailort/common/file_utils.cpp
+@@ -41,7 +41,7 @@ Expected<Buffer> read_binary_file(const std::string &file_path, const BufferStor
+ 
+     TRY(const auto file_size, get_istream_size(file), "Failed to get file size");
+     TRY(auto buffer, Buffer::create(file_size, output_buffer_params),
+-        "Failed to allocate file buffer ({} bytes}", file_size);
++        "Failed to allocate file buffer ({} bytes)", file_size);
+ 
+     // Read the data
+     file.read(reinterpret_cast<char*>(buffer.data()), buffer.size());
diff --git a/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch b/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
deleted file mode 100644
index aff274adc9de..000000000000
--- a/pkgs/by-name/ha/hailort_4/cxx-17-compat.patch
+++ /dev/null
@@ -1,288 +0,0 @@
-commit ee097df0796bad498b16ebd170d0fd304b3e5db0
-Author: Martin Weinelt <hexa@gaia.lossy.network>
-Date:   Mon Nov 16 14:42:17 2026 +0100
-
-    Update CXX_Standard to 17
-
-diff --git a/hailort/common/CMakeLists.txt b/hailort/common/CMakeLists.txt
-index ca7d2be..30c7302 100644
---- a/hailort/common/CMakeLists.txt
-+++ b/hailort/common/CMakeLists.txt
-@@ -47,7 +47,7 @@ if(CMAKE_SYSTEM_NAME STREQUAL QNX)
- endif()
- 
- set_target_properties(hailort_common PROPERTIES
--    CXX_STANDARD              14
-+    CXX_STANDARD 17
-     CXX_STANDARD_REQUIRED     YES
-     CXX_EXTENSIONS            NO
-     POSITION_INDEPENDENT_CODE ON
-diff --git a/hailort/hailort_service/CMakeLists.txt b/hailort/hailort_service/CMakeLists.txt
-index 1b1232d..72f5d89 100644
---- a/hailort/hailort_service/CMakeLists.txt
-+++ b/hailort/hailort_service/CMakeLists.txt
-@@ -15,7 +15,7 @@ add_executable(hailort_service
-     ${HAILORT_SERVICE_OS_DIR}/hailort_service.cpp
- )
- target_compile_options(hailort_service PRIVATE ${HAILORT_COMPILE_OPTIONS})
--set_property(TARGET hailort_service PROPERTY CXX_STANDARD 14)
-+set_property(TARGET hailort_service PROPERTY CXX_STANDARD 17)
- target_link_libraries(hailort_service
-     libhailort
-     hailort_common
-diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.txt
-index 8b3c0cf..c0bc266 100644
---- a/hailort/hailortcli/CMakeLists.txt
-+++ b/hailort/hailortcli/CMakeLists.txt
-@@ -61,7 +61,7 @@ add_executable(hailortcli
- )
- 
- target_compile_options(hailortcli PRIVATE ${HAILORT_COMPILE_OPTIONS})
--set_property(TARGET hailortcli PROPERTY CXX_STANDARD 14)
-+set_property(TARGET hailortcli PROPERTY CXX_STANDARD 17)
- 
- # Link with a relative libhailort
- set_property(TARGET hailortcli PROPERTY INSTALL_RPATH "$ORIGIN")
-diff --git a/hailort/hrpc_protocol/CMakeLists.txt b/hailort/hrpc_protocol/CMakeLists.txt
-index fce92db..fe88701 100644
---- a/hailort/hrpc_protocol/CMakeLists.txt
-+++ b/hailort/hrpc_protocol/CMakeLists.txt
-@@ -5,7 +5,7 @@ get_filename_component(PROTO_HEADER_DIRECTORY ${PROTO_RPC_HEADER} DIRECTORY)
- 
- add_library(rpc_proto STATIC EXCLUDE_FROM_ALL ${PROTO_RPC_SRC} ${PROTO_RPC_HEADER})
- target_link_libraries(rpc_proto libprotobuf-lite)
--set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
-+set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
- if(CMAKE_HOST_WIN32)
-     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
-     target_compile_options(rpc_proto PRIVATE /wd4244)
-diff --git a/hailort/libhailort/CMakeLists.txt b/hailort/libhailort/CMakeLists.txt
-index cd48c05..f1c432a 100644
---- a/hailort/libhailort/CMakeLists.txt
-+++ b/hailort/libhailort/CMakeLists.txt
-@@ -15,7 +15,7 @@ protobuf_generate_python(PROTO_HEF_PY tracer_profiler.proto)
- 
- add_library(hef_proto ${PROTO_HEF_SRC} ${PROTO_HEF_HEADER} ${PROTO_HEF_PY})
- target_link_libraries(hef_proto libprotobuf-lite)
--set_target_properties(hef_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
-+set_target_properties(hef_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
- if(CMAKE_HOST_WIN32)
-     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
-     target_compile_options(hef_proto PRIVATE /wd4244)
-@@ -30,7 +30,7 @@ target_include_directories(hef_proto
- protobuf_generate_cpp(PROTO_SCHEDULER_MON_SRC PROTO_SCHEDULER_MON_HEADR scheduler_mon.proto)
- add_library(scheduler_mon_proto ${PROTO_SCHEDULER_MON_SRC} ${PROTO_SCHEDULER_MON_HEADR})
- target_link_libraries(scheduler_mon_proto libprotobuf-lite)
--set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
-+set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
- if(CMAKE_HOST_WIN32)
-     target_compile_options(scheduler_mon_proto PRIVATE /wd4244)
- endif()
-@@ -44,7 +44,7 @@ target_include_directories(scheduler_mon_proto
- protobuf_generate_cpp(PROTO_PROFILER_SRC PROTO_PROFILER_HEADR tracer_profiler.proto)
- add_library(profiler_proto ${PROTO_PROFILER_SRC} ${PROTO_PROFILER_HEADR})
- target_link_libraries(profiler_proto libprotobuf-lite)
--set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
-+set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 17 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
- if(CMAKE_HOST_WIN32)
-     target_compile_options(profiler_proto PRIVATE /wd4244)
- endif()
-diff --git a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
-index fbcea90..20ceaa7 100644
---- a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
-+++ b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
-@@ -35,10 +35,10 @@ endif ()
- 
- add_library(gsthailo SHARED ${GSTHAILO_SOURCES})
- 
--set_property(TARGET gsthailo PROPERTY CXX_STANDARD 14)
-+set_property(TARGET gsthailo PROPERTY CXX_STANDARD 17)
- 
- set_target_properties(gsthailo PROPERTIES
--    CXX_STANDARD              14
-+    CXX_STANDARD 17
-     CXX_STANDARD_REQUIRED     YES
-     CXX_EXTENSIONS            NO
-     C_VISIBILITY_PRESET       hidden
-diff --git a/hailort/libhailort/bindings/python/src/CMakeLists.txt b/hailort/libhailort/bindings/python/src/CMakeLists.txt
-index c3ab8ad..cd68e19 100644
---- a/hailort/libhailort/bindings/python/src/CMakeLists.txt
-+++ b/hailort/libhailort/bindings/python/src/CMakeLists.txt
-@@ -59,7 +59,7 @@ pybind11_add_module(_pyhailort
- )
- 
- set_target_properties(_pyhailort PROPERTIES
--    CXX_STANDARD              14
-+    CXX_STANDARD 17
-     CXX_STANDARD_REQUIRED     YES
-     CXX_EXTENSIONS            NO
-     C_VISIBILITY_PRESET       hidden
-diff --git a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
-index 1265c94..d92caee 100644
---- a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
-@@ -13,4 +13,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
-index 6f0e022..47bcbec 100644
---- a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
-@@ -13,4 +13,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
-index 454f2f1..071f2db 100644
---- a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
-@@ -13,4 +13,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
-index 46db00c..ee0cf98 100644
---- a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
-index 7b4c1d6..4bbd66b 100644
---- a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
-index 15096b5..dc8f1cb 100644
---- a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
-index bc470c4..3ec9346 100644
---- a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
-@@ -13,4 +13,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 14)
-+set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 17)
-diff --git a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
-index 0b622ab..0275de6 100644
---- a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
-@@ -13,4 +13,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
-index a6109cb..a0c87be 100644
---- a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
-index 2416a8c..03803fa 100644
---- a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
-index 9c9f670..556977f 100644
---- a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
-index 06d524d..6837549 100644
---- a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
-index 4c88393..f1d87f9 100644
---- a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
-index a2608f1..819bd95 100644
---- a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
-+++ b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
-@@ -16,4 +16,4 @@ if(WIN32)
-     )
- endif()
- 
--set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 14)
-\ No newline at end of file
-+set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 17)
-\ No newline at end of file
-diff --git a/hailort/libhailort/src/CMakeLists.txt b/hailort/libhailort/src/CMakeLists.txt
-index 26461f8..fb29fc0 100644
---- a/hailort/libhailort/src/CMakeLists.txt
-+++ b/hailort/libhailort/src/CMakeLists.txt
-@@ -138,7 +138,7 @@ set_target_properties(libhailort PROPERTIES
-     VERSION ${HAILORT_MAJOR_VERSION}.${HAILORT_MINOR_VERSION}.${HAILORT_REVISION_VERSION}
-     # SOVERSION ${HAILORT_MAJOR_VERSION}
- 
--    CXX_STANDARD              14
-+    CXX_STANDARD 17
-     CXX_STANDARD_REQUIRED     YES
-     CXX_EXTENSIONS            NO
-     C_VISIBILITY_PRESET       hidden
diff --git a/pkgs/by-name/ha/hailort_4/cxx-20-compat.patch b/pkgs/by-name/ha/hailort_4/cxx-20-compat.patch
new file mode 100644
index 000000000000..7244a6cdc905
--- /dev/null
+++ b/pkgs/by-name/ha/hailort_4/cxx-20-compat.patch
@@ -0,0 +1,282 @@
+diff --git a/hailort/common/CMakeLists.txt b/hailort/common/CMakeLists.txt
+index ca7d2be..d5bd4fb 100644
+--- a/hailort/common/CMakeLists.txt
++++ b/hailort/common/CMakeLists.txt
+@@ -47,7 +47,7 @@ if(CMAKE_SYSTEM_NAME STREQUAL QNX)
+ endif()
+ 
+ set_target_properties(hailort_common PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD              20
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     POSITION_INDEPENDENT_CODE ON
+diff --git a/hailort/hailort_service/CMakeLists.txt b/hailort/hailort_service/CMakeLists.txt
+index 1b1232d..5689759 100644
+--- a/hailort/hailort_service/CMakeLists.txt
++++ b/hailort/hailort_service/CMakeLists.txt
+@@ -15,7 +15,7 @@ add_executable(hailort_service
+     ${HAILORT_SERVICE_OS_DIR}/hailort_service.cpp
+ )
+ target_compile_options(hailort_service PRIVATE ${HAILORT_COMPILE_OPTIONS})
+-set_property(TARGET hailort_service PROPERTY CXX_STANDARD 14)
++set_property(TARGET hailort_service PROPERTY CXX_STANDARD 20)
+ target_link_libraries(hailort_service
+     libhailort
+     hailort_common
+diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.txt
+index 2c1f6f6..5eedd3e 100644
+--- a/hailort/hailortcli/CMakeLists.txt
++++ b/hailort/hailortcli/CMakeLists.txt
+@@ -61,7 +61,7 @@ add_executable(hailortcli
+ )
+ 
+ target_compile_options(hailortcli PRIVATE ${HAILORT_COMPILE_OPTIONS})
+-set_property(TARGET hailortcli PROPERTY CXX_STANDARD 14)
++set_property(TARGET hailortcli PROPERTY CXX_STANDARD 20)
+ 
+ # Link with a relative libhailort
+ set_property(TARGET hailortcli PROPERTY INSTALL_RPATH "$ORIGIN")
+diff --git a/hailort/hrpc_protocol/CMakeLists.txt b/hailort/hrpc_protocol/CMakeLists.txt
+index fce92db..1021f4a 100644
+--- a/hailort/hrpc_protocol/CMakeLists.txt
++++ b/hailort/hrpc_protocol/CMakeLists.txt
+@@ -5,7 +5,7 @@ get_filename_component(PROTO_HEADER_DIRECTORY ${PROTO_RPC_HEADER} DIRECTORY)
+ 
+ add_library(rpc_proto STATIC EXCLUDE_FROM_ALL ${PROTO_RPC_SRC} ${PROTO_RPC_HEADER})
+ target_link_libraries(rpc_proto libprotobuf-lite)
+-set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(rpc_proto PROPERTIES CXX_STANDARD 20 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
+     target_compile_options(rpc_proto PRIVATE /wd4244)
+diff --git a/hailort/libhailort/CMakeLists.txt b/hailort/libhailort/CMakeLists.txt
+index cd48c05..71cf1b1 100644
+--- a/hailort/libhailort/CMakeLists.txt
++++ b/hailort/libhailort/CMakeLists.txt
+@@ -15,7 +15,7 @@ protobuf_generate_python(PROTO_HEF_PY tracer_profiler.proto)
+ 
+ add_library(hef_proto ${PROTO_HEF_SRC} ${PROTO_HEF_HEADER} ${PROTO_HEF_PY})
+ target_link_libraries(hef_proto libprotobuf-lite)
+-set_target_properties(hef_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(hef_proto PROPERTIES CXX_STANDARD 20 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     # https://github.com/protocolbuffers/protobuf/tree/master/cmake#notes-on-compiler-warnings
+     target_compile_options(hef_proto PRIVATE /wd4244)
+@@ -30,7 +30,7 @@ target_include_directories(hef_proto
+ protobuf_generate_cpp(PROTO_SCHEDULER_MON_SRC PROTO_SCHEDULER_MON_HEADR scheduler_mon.proto)
+ add_library(scheduler_mon_proto ${PROTO_SCHEDULER_MON_SRC} ${PROTO_SCHEDULER_MON_HEADR})
+ target_link_libraries(scheduler_mon_proto libprotobuf-lite)
+-set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(scheduler_mon_proto PROPERTIES CXX_STANDARD 20 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     target_compile_options(scheduler_mon_proto PRIVATE /wd4244)
+ endif()
+@@ -44,7 +44,7 @@ target_include_directories(scheduler_mon_proto
+ protobuf_generate_cpp(PROTO_PROFILER_SRC PROTO_PROFILER_HEADR tracer_profiler.proto)
+ add_library(profiler_proto ${PROTO_PROFILER_SRC} ${PROTO_PROFILER_HEADR})
+ target_link_libraries(profiler_proto libprotobuf-lite)
+-set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 14 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
++set_target_properties(profiler_proto PROPERTIES CXX_STANDARD 20 GENERATED TRUE POSITION_INDEPENDENT_CODE ON)
+ if(CMAKE_HOST_WIN32)
+     target_compile_options(profiler_proto PRIVATE /wd4244)
+ endif()
+diff --git a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
+index fbcea90..b9190d0 100644
+--- a/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
++++ b/hailort/libhailort/bindings/gstreamer/CMakeLists.txt
+@@ -35,10 +35,10 @@ endif ()
+ 
+ add_library(gsthailo SHARED ${GSTHAILO_SOURCES})
+ 
+-set_property(TARGET gsthailo PROPERTY CXX_STANDARD 14)
++set_property(TARGET gsthailo PROPERTY CXX_STANDARD 20)
+ 
+ set_target_properties(gsthailo PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD              20
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
+diff --git a/hailort/libhailort/bindings/python/src/CMakeLists.txt b/hailort/libhailort/bindings/python/src/CMakeLists.txt
+index c3ab8ad..f74f3f7 100644
+--- a/hailort/libhailort/bindings/python/src/CMakeLists.txt
++++ b/hailort/libhailort/bindings/python/src/CMakeLists.txt
+@@ -59,7 +59,7 @@ pybind11_add_module(_pyhailort
+ )
+ 
+ set_target_properties(_pyhailort PROPERTIES
+-    CXX_STANDARD              14
++    CXX_STANDARD              20
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
+diff --git a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
+index 1265c94..888290d 100644
+--- a/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/async_infer_advanced_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_async_infer_advanced_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
+index 6f0e022..23d5999 100644
+--- a/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/async_infer_basic_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_async_infer_basic_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
+index 454f2f1..ce2bf35 100644
+--- a/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/infer_pipeline_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_infer_pipeline_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
+index 46db00c..419831e 100644
+--- a/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_device_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_multi_device_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
+index 7b4c1d6..5f7dd80 100644
+--- a/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_network_vstream_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_multi_network_vstream_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
+index 15096b5..fd2abb4 100644
+--- a/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/multi_process_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_multi_process_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
+index bc470c4..83b3683 100644
+--- a/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/notification_callback_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 14)
++set_target_properties(cpp_notification_callback_example PROPERTIES CXX_STANDARD 20)
+diff --git a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
+index 0b622ab..a7d9183 100644
+--- a/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/power_measurement_example/CMakeLists.txt
+@@ -13,4 +13,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_power_measurement_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
+index a6109cb..4e7b978 100644
+--- a/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_async_streams_multi_thread_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_async_streams_multi_thread_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
+index 2416a8c..acba507 100644
+--- a/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_async_streams_single_thread_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_async_streams_single_thread_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
+index 9c9f670..4577a0f 100644
+--- a/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/raw_streams_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_raw_streams_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
+index 06d524d..f9e275a 100644
+--- a/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/switch_network_groups_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_switch_network_groups_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
+index 4c88393..b2b7da0 100644
+--- a/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/switch_network_groups_manually_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_switch_network_groups_manually_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
+index a2608f1..8a5990c 100644
+--- a/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
++++ b/hailort/libhailort/examples/cpp/vstreams_example/CMakeLists.txt
+@@ -16,4 +16,4 @@ if(WIN32)
+     )
+ endif()
+ 
+-set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 14)
+\ No newline at end of file
++set_target_properties(cpp_vstreams_example PROPERTIES CXX_STANDARD 20)
+\ No newline at end of file
+diff --git a/hailort/libhailort/src/CMakeLists.txt b/hailort/libhailort/src/CMakeLists.txt
+index 26461f8..e897cfb 100644
+--- a/hailort/libhailort/src/CMakeLists.txt
++++ b/hailort/libhailort/src/CMakeLists.txt
+@@ -138,7 +138,7 @@ set_target_properties(libhailort PROPERTIES
+     VERSION ${HAILORT_MAJOR_VERSION}.${HAILORT_MINOR_VERSION}.${HAILORT_REVISION_VERSION}
+     # SOVERSION ${HAILORT_MAJOR_VERSION}
+ 
+-    CXX_STANDARD              14
++    CXX_STANDARD              20
+     CXX_STANDARD_REQUIRED     YES
+     CXX_EXTENSIONS            NO
+     C_VISIBILITY_PRESET       hidden
diff --git a/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
index fe1613173a7c..ac7206c79997 100644
--- a/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
+++ b/pkgs/by-name/ha/hailort_4/drop-cli11-completions.patch
@@ -1,5 +1,5 @@
 diff --git a/hailort/hailortcli/CMakeLists.txt b/hailort/hailortcli/CMakeLists.txt
-index 8b3c0cf..2c1f6f6 100644
+index 59b2f89..5eedd3e 100644
 --- a/hailort/hailortcli/CMakeLists.txt
 +++ b/hailort/hailortcli/CMakeLists.txt
 @@ -93,4 +93,3 @@ install(TARGETS hailortcli
@@ -7,3 +7,62 @@ index 8b3c0cf..2c1f6f6 100644
     CONFIGURATIONS Release
  )
 -cli11_install_completion_file(hailortcli)
+diff --git a/hailort/hailortcli/hailortcli.hpp b/hailort/hailortcli/hailortcli.hpp
+index f86fd54..8aad074 100644
+--- a/hailort/hailortcli/hailortcli.hpp
++++ b/hailort/hailortcli/hailortcli.hpp
+@@ -80,14 +80,6 @@ public:
+         desc_function_ = [non_hidden_values]() {
+             return CLI::detail::generate_map(CLI::detail::smart_deref(non_hidden_values), true);
+         };
+-
+-        autocomplete_func_ = [non_hidden_values](const std::string &) {
+-            std::vector<std::string> completions;
+-            for (const auto &completion : non_hidden_values) {
+-                completions.emplace_back(completion.first);
+-            }
+-            return completions;
+-        };
+     }
+ 
+ private:
+diff --git a/hailort/hailortcli/run2/run2_command.cpp b/hailort/hailortcli/run2/run2_command.cpp
+index 21b69f8..889b46d 100644
+--- a/hailort/hailortcli/run2/run2_command.cpp
++++ b/hailort/hailortcli/run2/run2_command.cpp
+@@ -50,10 +50,6 @@ VStreamNameValidator::VStreamNameValidator(const CLI::Option *hef_path_option, c
+         //TODO: support?
+         return std::string();
+     };
+-    autocomplete_func_ = [hef_path_option, net_group_name_option](const std::string&) {
+-        // TODO: remove existing names from prev user input
+-        return get_values(hef_path_option->as<std::string>(), net_group_name_option->as<std::string>());
+-    };
+ }
+ 
+ std::vector<std::string> VStreamNameValidator::get_values(const std::string &hef_path, const std::string &net_group_name)
+@@ -97,10 +93,6 @@ StreamNameValidator::StreamNameValidator(const CLI::Option *hef_path_option, con
+         //TODO: support?
+         return std::string();
+     };
+-    autocomplete_func_ = [hef_path_option, net_group_name_option](const std::string&) {
+-        // TODO: remove existing names from prev user input
+-        return get_values(hef_path_option->as<std::string>(), net_group_name_option->as<std::string>());
+-    };
+ }
+ 
+ std::vector<std::string> StreamNameValidator::get_values(const std::string &hef_path, const std::string &net_group_name)
+@@ -251,13 +243,6 @@ NetworkGroupNameValidator::NetworkGroupNameValidator(const CLI::Option *hef_path
+         //TODO: support?
+         return std::string();
+     };
+-    autocomplete_func_ = [hef_path_option](const std::string&) -> std::vector<std::string>{
+-        auto hef = Hef::create(hef_path_option->as<std::string>());
+-        if (!hef.has_value()) {
+-            return {};
+-        }
+-        return hef->get_network_groups_names();
+-    };
+ }
+ 
+ /** NetworkApp */
diff --git a/pkgs/by-name/ha/hailort_4/fmt-compat.patch b/pkgs/by-name/ha/hailort_4/fmt-compat.patch
index 5f6685b2056b..80fde637e4fb 100644
--- a/pkgs/by-name/ha/hailort_4/fmt-compat.patch
+++ b/pkgs/by-name/ha/hailort_4/fmt-compat.patch
@@ -1,18 +1,5 @@
-diff --git a/hailort/common/logger_macros.hpp b/hailort/common/logger_macros.hpp
-index c57298d..052b36a 100644
---- a/hailort/common/logger_macros.hpp
-+++ b/hailort/common/logger_macros.hpp
-@@ -29,7 +29,7 @@
- #pragma GCC diagnostic ignored "-Wstringop-overflow"
- #endif
- #include <spdlog/spdlog.h>
--#include <spdlog/fmt/ostr.h>
-+#include <fmt/ostream.h>
- #if defined(__linux__) && !defined(__ANDROID__)
- #pragma GCC diagnostic pop
- #endif
 diff --git a/hailort/common/utils.hpp b/hailort/common/utils.hpp
-index b49d374..d1857a8 100644
+index b49d374..414d45e 100644
 --- a/hailort/common/utils.hpp
 +++ b/hailort/common/utils.hpp
 @@ -18,7 +18,7 @@
@@ -20,12 +7,48 @@ index b49d374..d1857a8 100644
  #include "common/file_utils.hpp"
  #include "common/logger_macros.hpp"
 -#include <spdlog/fmt/bundled/core.h>
-+#include <fmt/core.h>
++#include  <fmt/core.h>
  
  #define XXH_INLINE_ALL 1
  #include "xxhash.h"
+@@ -243,7 +243,7 @@ inline hailo_status get_status(const Expected<T> &exp)
+         _CHECK(                                                                                                                 \
+             (HAILO_SUCCESS == __check_success_status),                                                                          \
+             make_unexpected(__check_success_status),                                                                            \
+-            _CONSTRUCT_MSG(is_default, "CHECK_SUCCESS failed with status={}", fmt, __check_success_status, ##__VA_ARGS__)       \
++            _CONSTRUCT_MSG(is_default, "CHECK_SUCCESS failed with status={}", fmt, static_cast<int>(__check_success_status), ##__VA_ARGS__)       \
+         );                                                                                                                      \
+     } while(0)
+ #define CHECK_SUCCESS(status, ...) _CHECK_SUCCESS(status, ISEMPTY(__VA_ARGS__), "" __VA_ARGS__)
+diff --git a/hailort/hailortcli/memory_requirements_command.cpp b/hailort/hailortcli/memory_requirements_command.cpp
+index c3a422a..a0f17e3 100644
+--- a/hailort/hailortcli/memory_requirements_command.cpp
++++ b/hailort/hailortcli/memory_requirements_command.cpp
+@@ -142,7 +142,7 @@ hailo_status MemoryRequirementsCommand::execute()
+             req.config_buffers.cma_memory_for_descriptors + req.intermediate_buffers.cma_memory_for_descriptors,
+             req.config_buffers.pinned_memory + req.intermediate_buffers.pinned_memory
+         };
+-        std::cout << fmt::format(body_table_format, name,
++        std::cout << fmt::format(fmt::runtime(body_table_format), name,
+             pretty_byte_size_print(req.config_buffers.cma_memory),
+             pretty_byte_size_print(req.config_buffers.cma_memory_for_descriptors),
+             pretty_byte_size_print(req.config_buffers.pinned_memory),
+@@ -156,10 +156,10 @@ hailo_status MemoryRequirementsCommand::execute()
+ 
+     std::cout << "Memory Requirements:\n";
+     std::cout << header_seperator << "\n";
+-    std::cout << fmt::format(header_first_format, "Weights", "Inter", "Total") << "\n";
+-    std::cout << fmt::format(header_second_format, "Model") << "\n";
++    std::cout << fmt::format(fmt::runtime(header_first_format), "Weights", "Inter", "Total") << "\n";
++    std::cout << fmt::format(fmt::runtime(header_second_format), "Model") << "\n";
+ 
+-    std::cout << fmt::format(body_table_format, "", "CMA", "CMA-Desc", "Pinned",
++    std::cout << fmt::format(fmt::runtime(body_table_format), "", "CMA", "CMA-Desc", "Pinned",
+         "CMA", "CMA-Desc", "Pinned", "CMA", "CMA-Desc", "Pinned")  << "\n";
+     std::cout << body_seperator << "\n";
+     for (size_t i = 0; i < params.size(); i++) {
 diff --git a/hailort/hailortcli/run2/measurement_live_track.cpp b/hailort/hailortcli/run2/measurement_live_track.cpp
-index f3ae8bf..bd90b5c 100644
+index f3ae8bf..cf60e00 100644
 --- a/hailort/hailortcli/run2/measurement_live_track.cpp
 +++ b/hailort/hailortcli/run2/measurement_live_track.cpp
 @@ -14,7 +14,7 @@
@@ -33,12 +56,12 @@ index f3ae8bf..bd90b5c 100644
  #include "measurement_live_track.hpp"
  
 -#include <spdlog/fmt/fmt.h>
-+#include <fmt/fmt.h>
++#include <fmt/format.h>
  #include <sstream>
  
  using namespace hailort;
 diff --git a/hailort/hailortcli/run2/network_live_track.cpp b/hailort/hailortcli/run2/network_live_track.cpp
-index c6bc871..b05455e 100644
+index c6bc871..4192024 100644
 --- a/hailort/hailortcli/run2/network_live_track.cpp
 +++ b/hailort/hailortcli/run2/network_live_track.cpp
 @@ -10,7 +10,7 @@
@@ -46,12 +69,12 @@ index c6bc871..b05455e 100644
  #include "../infer_stats_printer.hpp"
  
 -#include <spdlog/fmt/fmt.h>
-+#include <fmt/fmt.h>
++#include <fmt/format.h>
  #include <sstream>
  
  size_t NetworkLiveTrack::max_ng_name = 0;
 diff --git a/hailort/hailortcli/run2/timer_live_track.cpp b/hailort/hailortcli/run2/timer_live_track.cpp
-index 8c95a04..b2bd1bc 100644
+index 8c95a04..fcd9c61 100644
 --- a/hailort/hailortcli/run2/timer_live_track.cpp
 +++ b/hailort/hailortcli/run2/timer_live_track.cpp
 @@ -9,7 +9,7 @@
@@ -59,12 +82,12 @@ index 8c95a04..b2bd1bc 100644
  #include "timer_live_track.hpp"
  #include "../common.hpp"
 -#include <spdlog/fmt/fmt.h>
-+#include <fmt/fmt.h>
++#include <fmt/format.h>
  #include <sstream>
  
  TimerLiveTrack::TimerLiveTrack(std::chrono::milliseconds duration) :
 diff --git a/hailort/hailortcli/run_command.cpp b/hailort/hailortcli/run_command.cpp
-index 54ebc62..39f9a10 100644
+index 54ebc62..4893644 100644
 --- a/hailort/hailortcli/run_command.cpp
 +++ b/hailort/hailortcli/run_command.cpp
 @@ -30,7 +30,7 @@
@@ -72,12 +95,12 @@ index 54ebc62..39f9a10 100644
  #include "hailo/transform.hpp"
  
 -#include "spdlog/fmt/fmt.h"
-+#include "fmt/fmt.h"
++#include <fmt/format.h>
  
  #include <vector>
  #include <algorithm>
 diff --git a/hailort/libhailort/src/utils/measurement_utils.hpp b/hailort/libhailort/src/utils/measurement_utils.hpp
-index f677417..edf2817 100644
+index f677417..d667df8 100644
 --- a/hailort/libhailort/src/utils/measurement_utils.hpp
 +++ b/hailort/libhailort/src/utils/measurement_utils.hpp
 @@ -87,7 +87,7 @@
@@ -90,7 +113,7 @@ index f677417..edf2817 100644
  namespace hailort {
  namespace utils {
 diff --git a/hailort/libhailort/src/vdma/channel/channel_id.hpp b/hailort/libhailort/src/vdma/channel/channel_id.hpp
-index e9c8de2..3de125e 100644
+index 25db609..7c03f9d 100644
 --- a/hailort/libhailort/src/vdma/channel/channel_id.hpp
 +++ b/hailort/libhailort/src/vdma/channel/channel_id.hpp
 @@ -12,7 +12,7 @@
diff --git a/pkgs/by-name/ha/hailort_4/package.nix b/pkgs/by-name/ha/hailort_4/package.nix
index a4aaaee660ee..e41d2cd0b91e 100644
--- a/pkgs/by-name/ha/hailort_4/package.nix
+++ b/pkgs/by-name/ha/hailort_4/package.nix
@@ -12,9 +12,9 @@
   protobuf,
   spdlog,
   xxhash,
+  readerwriterqueue,
   nix-update-script,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "hailort";
   version = "4.24.0";
@@ -28,15 +28,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NMjAtIyQkX/cJoI7JjB8KRWMJGG4Pzqw0hDXkyR6kQg=";
   };
 
-  # patches = [
-  #   ./system-deps.patch
+  patches = [
+    # Update from c++14 to c++20.
+    ./cxx-20-compat.patch
+    ./cpp-20-refactor.patch
+
+    # Change dependancies to use Nix pkgs.
+    ./system-deps.patch
 
-  #   # migrate from spdlog/fmt to fmt
-  #   ./fmt-compat.patch
+    # Migrate from spdlog/fmt to fmt.
+    ./fmt-compat.patch
+
+    # Requires a fork of cli11 from 2022 just for completions.
+    ./drop-cli11-completions.patch
+  ];
 
-  #   # requires a fork of cli11 from 2022 just for completions
-  #   ./drop-cli11-completions.patch
-  # ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
 
   postPatch = ''
     substituteInPlace hailort/cmake/execute_cmake.cmake \
@@ -60,10 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
     protobuf
     spdlog
     xxhash
+    readerwriterqueue
   ];
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex '^4\\..*$'" ];
+    extraArgs = ["--version-regex '^4\\..*$'"];
   };
 
   __structuredAttrs = true;
@@ -71,11 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "An open source light-weight and high performance inference framework for Hailo devices";
     homepage = "https://github.com/hailo-ai/hailort";
-    license = with lib.licenses; AND [
-      mit # libhailort, pyhailort, hailortcli
-      lgpl21Plus # hailonet gstreamer plugin
-    ];
-    maintainers = with lib.maintainers; [ hexa ];
+    license = with lib.licenses;
+      AND [
+        mit # libhailort, pyhailort, hailortcli
+        lgpl21Plus # hailonet gstreamer plugin
+      ];
+    maintainers = with lib.maintainers; [hexa];
     mainProgram = "hailort";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ha/hailort_4/system-deps.patch b/pkgs/by-name/ha/hailort_4/system-deps.patch
index 22b9f0b5ff2d..76b1c359f41f 100644
--- a/pkgs/by-name/ha/hailort_4/system-deps.patch
+++ b/pkgs/by-name/ha/hailort_4/system-deps.patch
@@ -215,6 +215,38 @@ index 1503920..e7f86cf 100644
 -
 -
 +set(PROTOC_EXE "${Protobuf_PROTOC_EXECUTABLE}")
+diff --git a/hailort/cmake/external/readerwriterqueue.cmake b/hailort/cmake/external/readerwriterqueue.cmake
+index 403b1bc..7f8c90e 100644
+--- a/hailort/cmake/external/readerwriterqueue.cmake
++++ b/hailort/cmake/external/readerwriterqueue.cmake
+@@ -1,23 +1,7 @@
+ cmake_minimum_required(VERSION 3.11.0)
+ 
+-include(FetchContent)
++find_package(readerwriterqueue CONFIG REQUIRED)
+ 
+-FetchContent_Declare(
+-    readerwriterqueue
+-    GIT_REPOSITORY https://github.com/cameron314/readerwriterqueue
+-    GIT_TAG 435e36540e306cac40fcfeab8cc0a22d48464509 # Version 1.0.3
+-    GIT_SHALLOW TRUE
+-    SOURCE_DIR ${HAILO_EXTERNAL_DIR}/readerwriterqueue-src
+-    SUBBUILD_DIR ${HAILO_EXTERNAL_DIR}/readerwriterqueue-subbuild
+-)
+-
+-# https://stackoverflow.com/questions/65527126/disable-install-for-fetchcontent
+-FetchContent_GetProperties(readerwriterqueue)
+-if(NOT readerwriterqueue_POPULATED)
+-    FetchContent_Populate(readerwriterqueue)
+-    if (NOT HAILO_EXTERNALS_EXCLUDE_TARGETS)
+-        # Add readerwriterqueue as a header-only library
+-        add_library(readerwriterqueue INTERFACE)
+-        target_include_directories(readerwriterqueue INTERFACE ${readerwriterqueue_SOURCE_DIR})
+-    endif()
++if(NOT TARGET readerwriterqueue)
++    add_library(readerwriterqueue ALIAS readerwriterqueue::readerwriterqueue)
+ endif()
+\ No newline at end of file
 diff --git a/hailort/cmake/external/spdlog.cmake b/hailort/cmake/external/spdlog.cmake
 index 14a0949..587079e 100644
 --- a/hailort/cmake/external/spdlog.cmake

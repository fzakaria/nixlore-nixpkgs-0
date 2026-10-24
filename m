From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Sat, 24 Oct 2026 22:14:43 +0000
Message-ID: <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
In-Reply-To: <578539@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539/commits/4029bcf933434911d9bf18116b13d260f7a44013
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/intel/llvm/releases/tag/v7.2.0

The base LLVM is now 23, so bump llvmMajorVersion and baseLlvm.

- Rebase gnu-install-dirs.patch: libclc no longer installs a pkg-config
  file, and the new ur_sanitizer_layer install rule gets the same
  treatment as the UR loader it is installed next to.
- Drop the compiler-rt linux/scc.h backport, which is included now.
- Drop the ROCm libclc target rename workaround: libclc no longer
  references amdgcn-amd-amdhsa at all.
- FetchEmhash.cmake no longer copies files, so it doesn't need
  NO_SOURCE_PERMISSIONS.
- Disable the libcxxhardeningfast hardening flag: with assertions on, LLVM
  23 defines _LIBCPP_HARDENING_MODE itself, and the redefinition is an
  error in sycl-jit, which is built with -Werror.
- The driver now links the SYCL runtime by absolute path from
  <bindir>/../lib instead of with -lsycl, so point it at $lib, where
  libsycl.so and libsycl-devicelib-host.a are installed.
- Qualify two put() calls in the new SYCL IPC headers, which GCC
  rejects as ambiguous in C++20 mode (e.g. in kineto, built as part of
  torch with XPU support).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../in/intel-llvm/ambiguous-ipc-put.patch     |  47 +++++
 .../in/intel-llvm/gnu-install-dirs.patch      | 197 +++++++++---------
 pkgs/by-name/in/intel-llvm/package.nix        |  12 +-
 pkgs/by-name/in/intel-llvm/tests.nix          |   6 +
 pkgs/by-name/in/intel-llvm/unwrapped.nix      |  54 ++---
 5 files changed, 188 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch

diff --git a/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch b/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch
new file mode 100644
index 000000000000..2dbc7762d11c
--- /dev/null
+++ b/pkgs/by-name/in/intel-llvm/ambiguous-ipc-put.patch
@@ -0,0 +1,47 @@
+From 46dfb68bae2ad5386763a08bd5c4a8ccde5fcf09 Mon Sep 17 00:00:00 2001
+From: Skye Soss <skye@soss.website>
+Date: Mon, 26 Oct 2026 11:28:19 -0500
+Subject: [PATCH] [SYCL] Fix ambiguous ipc put() calls with GCC 16 in C++20
+ mode
+
+With GCC 16 and -std=c++20, ipc_event.hpp and ipc_physical_memory.hpp
+fail to compile:
+
+  error: call of overloaded 'put(ipc::handle&, sycl::_V1::context&)' is ambiguous
+
+The friend declarations in ipc::handle make memory::put,
+physical_memory::put and event::put all visible through ADL. Qualify
+the calls, like ipc::memory::put already does.
+
+Assisted-By: LLM
+---
+ sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp         | 2 +-
+ .../sycl/ext/oneapi/experimental/ipc_physical_memory.hpp        | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp b/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
+index f84867fe7aea5..9e2181373e637 100644
+--- a/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
++++ b/sycl/include/sycl/ext/oneapi/experimental/ipc_event.hpp
+@@ -44,7 +44,7 @@ namespace ext::oneapi::experimental::ipc::event {
+ inline void put(handle &IpcHandle) {
+   sycl::device Dev;
+   sycl::context Ctx = Dev.get_platform().khr_get_default_context();
+-  return put(IpcHandle, Ctx);
++  return ipc::event::put(IpcHandle, Ctx);
+ }
+ 
+ inline sycl::event open(const ipc::handle_data_t &HandleData,
+diff --git a/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp b/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
+index 9c2576231641d..b1c2269f096d2 100644
+--- a/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
++++ b/sycl/include/sycl/ext/oneapi/experimental/ipc_physical_memory.hpp
+@@ -43,7 +43,7 @@ __SYCL_EXPORT void put(handle &ipc_handle, const sycl::context &ctx);
+ inline void put(handle &ipc_handle) {
+   sycl::device Dev;
+   sycl::context Ctx = Dev.get_platform().khr_get_default_context();
+-  return put(ipc_handle, Ctx);
++  return ipc::physical_memory::put(ipc_handle, Ctx);
+ }
+ 
+ inline physical_mem open(const ipc::handle_data_t &HandleData,
diff --git a/pkgs/by-name/in/intel-llvm/gnu-install-dirs.patch b/pkgs/by-name/in/intel-llvm/gnu-install-dirs.patch
index 0d2d520b911e..f993e5c2b489 100644
--- a/pkgs/by-name/in/intel-llvm/gnu-install-dirs.patch
+++ b/pkgs/by-name/in/intel-llvm/gnu-install-dirs.patch
@@ -1,8 +1,8 @@
 diff --git a/bolt/CMakeLists.txt b/bolt/CMakeLists.txt
-index 5c7d51e1e398..9158552fa09b 100644
+index 8deb5cea0401..106372c4a56e 100644
 --- a/bolt/CMakeLists.txt
 +++ b/bolt/CMakeLists.txt
-@@ -55,9 +55,9 @@ if(BOLT_BUILT_STANDALONE)
+@@ -62,9 +62,9 @@ if(BOLT_BUILT_STANDALONE)
    include_directories(${LLVM_INCLUDE_DIRS})
    link_directories("${LLVM_LIBRARY_DIR}")
  
@@ -53,7 +53,7 @@ index c47c4ac3bb73..721eb2cfd302 100644
  
  set(LLVM_BUILTIN_TARGETS                    "${TOOLCHAIN_TARGET_TRIPLE}" CACHE STRING "")
 diff --git a/clang/cmake/modules/AddClang.cmake b/clang/cmake/modules/AddClang.cmake
-index 4059fc3e986c..2b2500ad655c 100644
+index e2112d7c326e..1ba00661cb03 100644
 --- a/clang/cmake/modules/AddClang.cmake
 +++ b/clang/cmake/modules/AddClang.cmake
 @@ -134,8 +134,8 @@ macro(add_clang_library name)
@@ -150,16 +150,6 @@ index ca233103ccdb..3e4dd9a58c5f 100644
          RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
  
        if (NOT LLVM_ENABLE_IDE)
-diff --git a/libclc/libclc.pc.in b/libclc/libclc.pc.in
-index 3a9e58b3ef0c..60f8c0fdf75d 100644
---- a/libclc/libclc.pc.in
-+++ b/libclc/libclc.pc.in
-@@ -1,4 +1,4 @@
--libexecdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_DATADIR@/clc
-+libexecdir=@CMAKE_INSTALL_FULL_DATAROOTDIR@/clc
- 
- Name: libclc
- Description: Library requirements of the OpenCL C programming language
 diff --git a/libcxx/test/configs/armv7m-picolibc-libc++.cfg.in b/libcxx/test/configs/armv7m-picolibc-libc++.cfg.in
 index f0782c28ce3e..32fc542db557 100644
 --- a/libcxx/test/configs/armv7m-picolibc-libc++.cfg.in
@@ -185,10 +175,10 @@ index e61efbb303fc..a73c58584567 100644
  config.substitutions.append(('%{flags}', '--sysroot=@CMAKE_INSTALL_PREFIX@'))
  
 diff --git a/libdevice/cmake/modules/SYCLLibdevice.cmake b/libdevice/cmake/modules/SYCLLibdevice.cmake
-index 4f7d06e668ba..7ecd77ebc002 100644
+index 648e4da85ca7..0e58c5e7b1d8 100644
 --- a/libdevice/cmake/modules/SYCLLibdevice.cmake
 +++ b/libdevice/cmake/modules/SYCLLibdevice.cmake
-@@ -6,15 +6,15 @@ else()
+@@ -8,15 +8,15 @@ else()
    set(devicelib_host_static_obj libsycl-devicelib-host.a)
  endif()
  set(bc-suffix bc)
@@ -235,10 +225,10 @@ index 37f73afa915f..1f70cfe4fc05 100644
  
      if (NOT CMAKE_CONFIGURATION_TYPES)
 diff --git a/lldb/cmake/modules/AddLLDB.cmake b/lldb/cmake/modules/AddLLDB.cmake
-index 6493df27f38d..e4fa0b72990e 100644
+index b6ad8d46380b..17d8ec124504 100644
 --- a/lldb/cmake/modules/AddLLDB.cmake
 +++ b/lldb/cmake/modules/AddLLDB.cmake
-@@ -106,7 +106,7 @@ function(add_lldb_library name)
+@@ -329,7 +329,7 @@ function(add_lldb_library name)
    endif()
  
    if(PARAM_SHARED)
@@ -272,10 +262,10 @@ index 814c59251611..7188084e8061 100644
  Name: LLVMSPIRVLib
  Description: LLVM/SPIR-V bi-directional translator
 diff --git a/llvm/CMakeLists.txt b/llvm/CMakeLists.txt
-index 4518d3e1264d..ee11de0a3a09 100644
+index a515a20418b5..dbb80d8c1f56 100644
 --- a/llvm/CMakeLists.txt
 +++ b/llvm/CMakeLists.txt
-@@ -1197,9 +1197,9 @@ if (NOT TENSORFLOW_AOT_PATH STREQUAL "")
+@@ -1271,9 +1271,9 @@ if (NOT TENSORFLOW_AOT_PATH STREQUAL "")
    add_subdirectory(${TENSORFLOW_AOT_PATH}/xla_aot_runtime_src
      ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY}/tf_runtime)
    install(TARGETS tf_xla_runtime EXPORT LLVMExports
@@ -288,10 +278,10 @@ index 4518d3e1264d..ee11de0a3a09 100644
    # Once we add more modules, we should handle this more automatically.
    if (DEFINED LLVM_OVERRIDE_MODEL_HEADER_INLINERSIZEMODEL)
 diff --git a/llvm/cmake/modules/AddLLVM.cmake b/llvm/cmake/modules/AddLLVM.cmake
-index d938214f9d0d..dc39a292aa90 100644
+index a267166eb6c2..10b2a576ab44 100644
 --- a/llvm/cmake/modules/AddLLVM.cmake
 +++ b/llvm/cmake/modules/AddLLVM.cmake
-@@ -955,8 +955,8 @@ macro(add_llvm_library name)
+@@ -1065,8 +1065,8 @@ macro(add_llvm_library name)
        endif()
        install(TARGETS ${name}
                ${export_to_llvmexports}
@@ -302,7 +292,7 @@ index d938214f9d0d..dc39a292aa90 100644
                RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT ${name})
  
        if (NOT LLVM_ENABLE_IDE)
-@@ -2279,7 +2279,7 @@ function(llvm_install_library_symlink name dest type)
+@@ -2419,7 +2419,7 @@ function(llvm_install_library_symlink name dest type)
      set(LLVM_LINK_OR_COPY copy)
    endif()
  
@@ -311,7 +301,7 @@ index d938214f9d0d..dc39a292aa90 100644
    if((WIN32 OR CYGWIN) AND "${type}" STREQUAL "SHARED")
      set(output_dir "${CMAKE_INSTALL_BINDIR}")
    endif()
-@@ -2561,10 +2561,10 @@ function(llvm_setup_rpath name)
+@@ -2701,10 +2701,10 @@ function(llvm_setup_rpath name)
      # Since BUILD_SHARED_LIBS is only recommended for use by developers,
      # hardcode the rpath to build/install lib dir first in this mode.
      # FIXME: update this when there is better solution.
@@ -322,9 +312,9 @@ index d938214f9d0d..dc39a292aa90 100644
 -    set(_install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}")
 +    set(_build_rpath "${CMAKE_INSTALL_FULL_LIBDIR}" ${extra_libdir})
 +    set(_install_rpath "${CMAKE_INSTALL_FULL_LIBDIR}")
-     if("${CMAKE_SYSTEM_NAME}" MATCHES "(FreeBSD|DragonFly)")
-       set_property(TARGET ${name} APPEND_STRING PROPERTY
-                    LINK_FLAGS " -Wl,-z,origin ")
+     if(LLVM_ENABLE_PER_TARGET_RUNTIME_DIR AND NOT APPLE)
+       list(APPEND _build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}/${LLVM_DEFAULT_TARGET_TRIPLE}")
+       list(APPEND _install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}/${LLVM_DEFAULT_TARGET_TRIPLE}")
 diff --git a/llvm/cmake/modules/AddOCaml.cmake b/llvm/cmake/modules/AddOCaml.cmake
 index 9a393ae3b747..23b22a99ed74 100644
 --- a/llvm/cmake/modules/AddOCaml.cmake
@@ -388,7 +378,7 @@ index e4e1d449bf4d..890e1f164d97 100644
  #define LLVM_INSTALL_PACKAGE_DIR "@LLVM_INSTALL_PACKAGE_DIR@"
  #define LLVM_TARGETS_BUILT "@LLVM_TARGETS_BUILT@"
 diff --git a/llvm/tools/llvm-config/llvm-config.cpp b/llvm/tools/llvm-config/llvm-config.cpp
-index 24ea264419af..26aaf93c4c71 100644
+index 76aa9f82eb0a..3d08cfa34373 100644
 --- a/llvm/tools/llvm-config/llvm-config.cpp
 +++ b/llvm/tools/llvm-config/llvm-config.cpp
 @@ -367,7 +367,7 @@ int main(int argc, char **argv) {
@@ -401,10 +391,10 @@ index 24ea264419af..26aaf93c4c71 100644
        SmallString<256> Path(LLVM_INSTALL_PACKAGE_DIR);
        sys::path::make_absolute(ActivePrefix, Path);
 diff --git a/mlir/cmake/modules/AddMLIR.cmake b/mlir/cmake/modules/AddMLIR.cmake
-index 6589458ab789..9bff1af30631 100644
+index d3f534a02f9d..3e825af5dbe0 100644
 --- a/mlir/cmake/modules/AddMLIR.cmake
 +++ b/mlir/cmake/modules/AddMLIR.cmake
-@@ -638,13 +638,13 @@ function(add_mlir_library_install name)
+@@ -629,13 +629,13 @@ function(add_mlir_library_install name)
      install(TARGETS ${name}
        COMPONENT ${name}
        ${export_to_mlirtargets}
@@ -422,10 +412,10 @@ index 6589458ab789..9bff1af30631 100644
  
      if (NOT LLVM_ENABLE_IDE)
 diff --git a/mlir/cmake/modules/AddMLIRPython.cmake b/mlir/cmake/modules/AddMLIRPython.cmake
-index 97873d0c07ab..1cdb8c4f9cc5 100644
+index 7d47fd0bca34..0f932b436f00 100644
 --- a/mlir/cmake/modules/AddMLIRPython.cmake
 +++ b/mlir/cmake/modules/AddMLIRPython.cmake
-@@ -688,7 +688,7 @@ function(mlir_python_setup_extension_rpath target)
+@@ -796,7 +796,7 @@ function(mlir_python_setup_extension_rpath target)
      set_property(TARGET ${target} APPEND PROPERTY
        BUILD_RPATH "${_real_lib_dir}")
      set_property(TARGET ${target} APPEND PROPERTY
@@ -435,27 +425,27 @@ index 97873d0c07ab..1cdb8c4f9cc5 100644
  endfunction()
  
 diff --git a/offload/liboffload/CMakeLists.txt b/offload/liboffload/CMakeLists.txt
-index 62480dad1cac..d6f0a0282c47 100644
+index 0f5a0109f4b8..354f7cf78a5a 100644
 --- a/offload/liboffload/CMakeLists.txt
 +++ b/offload/liboffload/CMakeLists.txt
-@@ -45,5 +45,5 @@ set_target_properties(LLVMOffload PROPERTIES
-                       BUILD_RPATH "$ORIGIN:${CMAKE_CURRENT_BINARY_DIR}/..")
- install(TARGETS LLVMOffload LIBRARY COMPONENT LLVMOffload DESTINATION "${OFFLOAD_INSTALL_LIBDIR}")
- 
--install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadAPI.h DESTINATION ${CMAKE_INSTALL_PREFIX}/include/offload)
--install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadPrint.hpp DESTINATION ${CMAKE_INSTALL_PREFIX}/include/offload)
-+install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadAPI.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/offload)
-+install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadPrint.hpp DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/offload)
+@@ -63,5 +63,5 @@ if(MSVC)
+     OPTIONAL)
+ endif()
+ 
+-install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadAPI.h DESTINATION ${CMAKE_INSTALL_PREFIX}/include/offload COMPONENT offload)
+-install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadPrint.hpp DESTINATION ${CMAKE_INSTALL_PREFIX}/include/offload COMPONENT offload)
++install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadAPI.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/offload COMPONENT offload)
++install(FILES ${CMAKE_CURRENT_BINARY_DIR}/API/OffloadPrint.hpp DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/offload COMPONENT offload)
 diff --git a/openmp/libompd/gdb-plugin/CMakeLists.txt b/openmp/libompd/gdb-plugin/CMakeLists.txt
-index 20cb4680e4cb..66a77274f9c8 100644
+index d4fd03d2fad8..e40d05f2f818 100644
 --- a/openmp/libompd/gdb-plugin/CMakeLists.txt
 +++ b/openmp/libompd/gdb-plugin/CMakeLists.txt
-@@ -36,5 +36,5 @@ target_link_libraries (ompdModule ${CMAKE_DL_LIBS})
- set_target_properties (ompdModule PROPERTIES PREFIX "")
- set_target_properties (ompdModule PROPERTIES LIBRARY_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/python-module/ompd/")
+@@ -38,5 +38,5 @@ set_target_properties (ompdModule PROPERTIES LIBRARY_OUTPUT_DIRECTORY "${CMAKE_C
+ 
+ openmp_register_meta_dep(ompd_gdb_plugin ompdModule)
  
--install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/python-module/ompd DESTINATION share/gdb/python/ PATTERN ompdModule.so PERMISSIONS OWNER_READ WORLD_READ GROUP_READ OWNER_EXECUTE GROUP_EXECUTE WORLD_EXECUTE)
-+install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/python-module/ompd DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/gdb/python/ PATTERN ompdModule.so PERMISSIONS OWNER_READ WORLD_READ GROUP_READ OWNER_EXECUTE GROUP_EXECUTE WORLD_EXECUTE)
+-install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/python-module/ompd DESTINATION share/gdb/python/ COMPONENT openmp PATTERN ompdModule.so PERMISSIONS OWNER_READ WORLD_READ GROUP_READ OWNER_EXECUTE GROUP_EXECUTE WORLD_EXECUTE)
++install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/python-module/ompd DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/gdb/python/ COMPONENT openmp PATTERN ompdModule.so PERMISSIONS OWNER_READ WORLD_READ GROUP_READ OWNER_EXECUTE GROUP_EXECUTE WORLD_EXECUTE)
  
 diff --git a/polly/cmake/polly_macros.cmake b/polly/cmake/polly_macros.cmake
 index 9bd7b0b0ea59..1232f5f0d748 100644
@@ -473,10 +463,10 @@ index 9bd7b0b0ea59..1232f5f0d748 100644
        COMPONENT ${name})
    endif()
 diff --git a/sycl/CMakeLists.txt b/sycl/CMakeLists.txt
-index 9d11782674dd..2969893f4b4a 100644
+index c4d08a480867..e5f61bf67359 100644
 --- a/sycl/CMakeLists.txt
 +++ b/sycl/CMakeLists.txt
-@@ -295,7 +295,7 @@ add_custom_command(
+@@ -309,7 +309,7 @@ add_custom_command(
  install(DIRECTORY "${sycl_inc_dir}/sycl" DESTINATION ${SYCL_INCLUDE_DIR} COMPONENT sycl-headers)
  install(DIRECTORY "${sycl_inc_dir}/CL" DESTINATION ${SYCL_INCLUDE_DIR}/ COMPONENT sycl-headers)
  install(DIRECTORY "${sycl_inc_dir}/std" DESTINATION ${SYCL_INCLUDE_DIR} COMPONENT sycl-headers)
@@ -485,7 +475,7 @@ index 9d11782674dd..2969893f4b4a 100644
  
  if (WIN32)
    set(SYCL_RT_LIBS sycl${SYCL_MAJOR_VERSION})
-@@ -348,13 +348,13 @@ if (NOT WIN32)
+@@ -386,13 +386,13 @@ if (NOT WIN32)
    install(FILES
      "${CMAKE_CURRENT_SOURCE_DIR}/gdb/libsycl.so-gdb.py"
      RENAME "libsycl.so.${SYCL_VERSION_STRING}-gdb.py"
@@ -502,10 +492,10 @@ index 9d11782674dd..2969893f4b4a 100644
    endif()
  
 diff --git a/sycl/cmake/modules/BuildUnifiedRuntime.cmake b/sycl/cmake/modules/BuildUnifiedRuntime.cmake
-index 646ca364a10f..724569d6c9fe 100644
+index 9e4633b6be02..1a9a80e8bc44 100644
 --- a/sycl/cmake/modules/BuildUnifiedRuntime.cmake
 +++ b/sycl/cmake/modules/BuildUnifiedRuntime.cmake
-@@ -112,9 +112,9 @@ find_package(Threads REQUIRED)
+@@ -124,17 +124,17 @@ find_package(Threads REQUIRED)
  if(TARGET UnifiedRuntimeLoader)
    # Install the UR loader.
    install(TARGETS ur_loader
@@ -516,9 +506,19 @@ index 646ca364a10f..724569d6c9fe 100644
 +    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR} COMPONENT unified-runtime-loader
 +    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT unified-runtime-loader
    )
- endif()
  
-@@ -124,8 +124,8 @@ function(add_sycl_ur_adapter NAME)
+   # The loader dlopen()s its shared layers from its own directory, so they have
+   # to be installed alongside it.
+   if(TARGET ur_sanitizer_layer)
+     install(TARGETS ur_sanitizer_layer
+-      LIBRARY DESTINATION "lib${LLVM_LIBDIR_SUFFIX}" COMPONENT unified-runtime-loader
+-      RUNTIME DESTINATION "bin" COMPONENT unified-runtime-loader
++      LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} COMPONENT unified-runtime-loader
++      RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT unified-runtime-loader
+     )
+   endif()
+ endif()
+@@ -145,8 +145,8 @@ function(add_sycl_ur_adapter NAME)
    add_dependencies(UnifiedRuntimeAdapters ur_adapter_${NAME})
  
    install(TARGETS ur_adapter_${NAME}
@@ -527,20 +527,23 @@ index 646ca364a10f..724569d6c9fe 100644
 +    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} COMPONENT ur_adapter_${NAME}
 +    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT ur_adapter_${NAME})
  
-   set(manifest_file
-     ${CMAKE_CURRENT_BINARY_DIR}/install_manifest_ur_adapter_${NAME}.txt)
-@@ -278,24 +278,24 @@ if(CMAKE_SYSTEM_NAME STREQUAL Windows)
-   # Add the debug UR runtime libraries to the parent install.
-   install(
-     FILES ${URD_INSTALL_DIR}/bin/ur_loaderd.dll
--    DESTINATION "bin" COMPONENT unified-runtime-loader)
-+    DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT unified-runtime-loader)
-   foreach(adapter ${SYCL_ENABLE_BACKENDS})
+   set_property(GLOBAL APPEND PROPERTY
+     SYCL_TOOLCHAIN_INSTALL_COMPONENTS ur_adapter_${NAME})
+@@ -311,27 +311,27 @@ if(CMAKE_SYSTEM_NAME STREQUAL Windows)
+   if(NOT UR_STATIC_LOADER)
      install(
-       FILES ${URD_INSTALL_DIR}/bin/ur_adapter_${adapter}d.dll
--      DESTINATION "bin" COMPONENT ur_adapter_${adapter})
-+      DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT ur_adapter_${adapter})
-     add_dependencies(install-sycl-ur-adapter-${adapter} unified-runtimed)
+       FILES ${URD_INSTALL_DIR}/bin/ur_loaderd.dll
+-      DESTINATION "bin" COMPONENT unified-runtime-loader)
++      DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT unified-runtime-loader)
+   endif()
+   foreach(adapter ${SYCL_ENABLE_BACKENDS})
+     ur_adapter_is_static(${adapter} adapter_is_static)
+     if(NOT adapter_is_static)
+       install(
+         FILES ${URD_INSTALL_DIR}/bin/ur_adapter_${adapter}d.dll
+-        DESTINATION "bin" COMPONENT ur_adapter_${adapter})
++        DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT ur_adapter_${adapter})
+     endif()
    endforeach()
    if(UMF_BUILD_SHARED_LIBRARY)
      # Also install umfd.dll
@@ -574,10 +577,10 @@ index f469b2604760..a8728bdfb5b1 100644
              COMPONENT ${ARG_TARGET_NAME}
              OPTIONAL)
 diff --git a/sycl/source/CMakeLists.txt b/sycl/source/CMakeLists.txt
-index 40327b594678..5f25cb498381 100644
+index 96b8cf2fb28a..4416d8ae666d 100644
 --- a/sycl/source/CMakeLists.txt
 +++ b/sycl/source/CMakeLists.txt
-@@ -198,7 +198,7 @@ function(add_sycl_rt_library LIB_NAME LIB_OBJ_NAME)
+@@ -212,7 +212,7 @@ function(add_sycl_rt_library LIB_NAME LIB_OBJ_NAME)
          COMMENT "Creating version-agnostic copy of the import library.")
        install(
          FILES ${CMAKE_LIBRARY_OUTPUT_DIRECTORY}/${ARG_IMPLIB_NAME}.lib
@@ -586,7 +589,7 @@ index 40327b594678..5f25cb498381 100644
      endif()
    endif()
  
-@@ -436,6 +436,6 @@ if (WIN32)
+@@ -455,6 +455,6 @@ if (WIN32)
  endif()
  
  install(TARGETS ${SYCL_RT_LIBS}
@@ -597,7 +600,7 @@ index 40327b594678..5f25cb498381 100644
 +  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} COMPONENT sycl
 +  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT sycl)
 diff --git a/sycl/test/CMakeLists.txt b/sycl/test/CMakeLists.txt
-index 4e7607e74931..d400c6b11d89 100644
+index caeac5ed9a59..630da52c202f 100644
 --- a/sycl/test/CMakeLists.txt
 +++ b/sycl/test/CMakeLists.txt
 @@ -8,7 +8,7 @@ set(LLVM_BUILD_BINARY_DIRS "${LLVM_BINARY_DIR}/bin/")
@@ -650,10 +653,10 @@ index 740a764269ea..dc8b98f83098 100644
 +    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT ur_win_proxy_loader)
  endif()
 diff --git a/unified-runtime/CMakeLists.txt b/unified-runtime/CMakeLists.txt
-index 2248cfcb3db2..b6c102721858 100644
+index 28256344244a..afe878e9ed63 100644
 --- a/unified-runtime/CMakeLists.txt
 +++ b/unified-runtime/CMakeLists.txt
-@@ -363,7 +363,7 @@ target_include_directories(ur_headers INTERFACE
+@@ -365,7 +365,7 @@ target_include_directories(ur_headers INTERFACE
  # Add the include directory and the headers target to the install.
  install(
      DIRECTORY "${PROJECT_SOURCE_DIR}/include/"
@@ -662,32 +665,32 @@ index 2248cfcb3db2..b6c102721858 100644
  install(
      TARGETS ur_headers
      EXPORT ${PROJECT_NAME}-targets)
-@@ -386,7 +386,7 @@ install(
-     EXPORT ${PROJECT_NAME}-targets
-     FILE ${PROJECT_NAME}-targets.cmake
-     NAMESPACE ${PROJECT_NAME}::
--    DESTINATION lib/cmake/${PROJECT_NAME})
-+    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
- 
- # Configure the package versions file for use in find_package when installed.
- write_basic_package_version_file(
-@@ -397,14 +397,14 @@ write_basic_package_version_file(
- configure_package_config_file(
-     ${PROJECT_SOURCE_DIR}/cmake/${PROJECT_NAME}-config.cmake.in
-     ${PROJECT_BINARY_DIR}/cmake/${PROJECT_NAME}-config.cmake
--    INSTALL_DESTINATION lib/cmake/${PROJECT_NAME})
-+    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
- 
- # Add the package files to the install.
- install(
-     FILES
+@@ -392,7 +392,7 @@ if(UR_STANDALONE_BUILD)
+         EXPORT ${PROJECT_NAME}-targets
+         FILE ${PROJECT_NAME}-targets.cmake
+         NAMESPACE ${PROJECT_NAME}::
+-        DESTINATION lib/cmake/${PROJECT_NAME})
++        DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
+ 
+     # Configure the package versions file for use in find_package when installed.
+     write_basic_package_version_file(
+@@ -403,14 +403,14 @@ if(UR_STANDALONE_BUILD)
+     configure_package_config_file(
+         ${PROJECT_SOURCE_DIR}/cmake/${PROJECT_NAME}-config.cmake.in
          ${PROJECT_BINARY_DIR}/cmake/${PROJECT_NAME}-config.cmake
-         ${PROJECT_BINARY_DIR}/cmake/${PROJECT_NAME}-config-version.cmake
--    DESTINATION lib/cmake/${PROJECT_NAME})
-+    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
+-        INSTALL_DESTINATION lib/cmake/${PROJECT_NAME})
++        INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
  
- set(API_JSON_FILE ${PROJECT_BINARY_DIR}/unified_runtime.json)
+     # Add the package files to the install.
+     install(
+         FILES
+             ${PROJECT_BINARY_DIR}/cmake/${PROJECT_NAME}-config.cmake
+             ${PROJECT_BINARY_DIR}/cmake/${PROJECT_NAME}-config-version.cmake
+-        DESTINATION lib/cmake/${PROJECT_NAME})
++        DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME})
+ endif()
  
+ set(API_JSON_FILE ${PROJECT_BINARY_DIR}/unified_runtime.json)
 diff --git a/unified-runtime/source/loader/libur_loader.pc.in b/unified-runtime/source/loader/libur_loader.pc.in
 index d79c3a9da8bd..6aac2abcd9ea 100644
 --- a/unified-runtime/source/loader/libur_loader.pc.in
@@ -735,10 +738,10 @@ index 78549309cafe..29d29e005b1b 100644
  endif()
  
 diff --git a/xptifw/src/CMakeLists.txt b/xptifw/src/CMakeLists.txt
-index 5e865aa3714e..10e6bfc925e3 100644
+index d1f21e03beb3..0a957e94ed01 100644
 --- a/xptifw/src/CMakeLists.txt
 +++ b/xptifw/src/CMakeLists.txt
-@@ -93,9 +93,9 @@ function(add_xpti_library LIB_NAME)
+@@ -106,9 +106,9 @@ function(add_xpti_library LIB_NAME)
    include(GNUInstallDirs)
    install(TARGETS ${LIB_NAME}
      EXPORT xptifwTargets
diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index babdca5d404e..7820fb6a82a8 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -47,28 +47,28 @@ let
   scope = lib.makeScope newScope (self: {
     # == Parameters for overriding ==
 
-    llvmMajorVersion = "22";
+    llvmMajorVersion = "23";
 
-    version = "7.1.1";
+    version = "7.2.0";
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "llvm";
       tag = "v${self.version}";
-      hash = "sha256-XVfLWx7lsjS1m+w/T2x0kGg2k51r7jCmKX2ZcR2aAHg=";
+      hash = "sha256-3xhZL+iu68B/kUQ0I0EdVCaqcLlqYK3P0CrJz8X8d8A=";
     };
 
     # The commit date of the release tag above, kept in sync by `updateScript`.
     # If you override src, you'll probably also want to override this,
     # as some packages check for this date to decide what features the compiler supports.
-    commitDate = "20260915";
+    commitDate = "20261014";
 
     vc-intrinsics-src = fetchFromGitHub {
       owner = "intel";
       repo = "vc-intrinsics";
       # See LLVMGenXIntrinsics_GIT_TAG in llvm/lib/SYCLLowerIR/CMakeLists.txt
-      rev = "60cea7590bd022d95f5cf336ee765033bd114d69";
-      hash = "sha256-1K16UEa6DHoP2ukSx58OXJdtDWyUyHkq5Gd2DUj1644=";
+      rev = "4fc83e12979096db72c129bd432238d5ca397e4d";
+      hash = "sha256-2vPGb2phD351DNADFA/oRdnylxc0DBEq2YLk6cszu10=";
     };
 
     # ===============================
diff --git a/pkgs/by-name/in/intel-llvm/tests.nix b/pkgs/by-name/in/intel-llvm/tests.nix
index 949b040af207..91176edfab67 100644
--- a/pkgs/by-name/in/intel-llvm/tests.nix
+++ b/pkgs/by-name/in/intel-llvm/tests.nix
@@ -26,6 +26,12 @@ let
       name = "spir64";
       flags = [ ];
     }
+    # ...unless the new offload driver is used, which links them at compile
+    # time and errors out if they can't be found.
+    {
+      name = "spir64-new-offload-driver";
+      flags = [ "--offload-new-driver" ];
+    }
   ]
   ++ lib.optional (lib.elem "native_cpu" backends) {
     name = "native_cpu";
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 89d78d644464..2a4bc6d4103a 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -11,7 +11,6 @@
   stdenv,
   cmake,
   ninja,
-  fetchpatch,
   python3,
   pkg-config,
   zstd,
@@ -21,7 +20,7 @@
   opencl-headers,
   libxml2,
   libedit,
-  llvmPackages_22,
+  llvmPackages_23,
   parallel-hashmap,
   spirv-headers,
   spirv-tools,
@@ -115,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     python3
-    llvmPackages_22.bintools # For lld
+    llvmPackages_23.bintools # For lld
     pkg-config
     zlib
   ]
@@ -163,13 +162,11 @@ stdenv.mkDerivation (finalAttrs: {
     # they cause cycles in the outputs and break the build,
     # so we simply exclude them.
     ./sycl-jit-exclude-cmake-files.patch
-
-    # Linux removed `linux/scc.h`, which breaks building compiler-rt. Upstream LLVM has fixed it in LLVM 22 and 23.
-    # The same patch is applied in d5b6cbf (llvmPackages_{18,19,20,21}.compiler-rt: backport santizier fix for Linux)
-    (fetchpatch {
-      url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
-      hash = "sha256-BJwFPeYCBO+PnUMMC/3GSYPgn0vczkkbdw5qcnURPbI=";
-    })
+    # These unqualified calls also find the other ipc::*::put overloads through
+    # the friend declarations on ipc::handle, which GCC rejects as ambiguous in
+    # C++20 mode, breaking any host code that includes <sycl/sycl.hpp>.
+    # Upstream PR: https://github.com/intel/llvm/pull/23628
+    ./ambiguous-ipc-put.patch
   ];
 
   postPatch = ''
@@ -182,6 +179,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace libdevice/cmake/modules/SYCLLibdevice.cmake \
       --replace-fail "\''${clang_exe}" "${ccWrapperStub}/bin/clang++"
 
+    # The driver links the SYCL runtime (libsycl.so, libsycl-devicelib-host.a)
+    # by absolute path from <bindir>/../lib, but they're installed into $lib.
+    substituteInPlace clang/lib/Driver/ToolChains/SYCL.cpp \
+      --replace-fail 'SYCLRTLibPath = DriverDir;' 'SYCLRTLibPath = "${placeholder "lib"}/lib";'
+
     # When running without this, their CMake code copies files from the Nix store.
     # As the Nix store is read-only and COPY copies permissions by default,
     # this will lead to the copied files also being read-only.
@@ -193,19 +195,16 @@ stdenv.mkDerivation (finalAttrs: {
     # See also: https://github.com/intel/llvm/issues/19635#issuecomment-3134830708
     sed -i '/file(COPY / { /NO_SOURCE_PERMISSIONS/! s/)\s*$/ NO_SOURCE_PERMISSIONS)/ }' \
       unified-runtime/cmake/FetchLevelZero.cmake \
-      sycl/CMakeLists.txt \
-      sycl/cmake/modules/FetchEmhash.cmake
+      sycl/CMakeLists.txt
   ''
-  # v7.0.0 half-applied an upstream rename of libclc's AMD target. Without this patch,
-  # The compiler builds and links fully, but the final compiler will lack the device libraries
-  # needed for compilating to AMD.
-  # Build `pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa` to check; it fails without this patch.
-  # TODO: It's likely that we can drop this on the next update.
+  # configure.py names the AMD libclc runtime target "amdgcn-amd-amdhsa-llvm", so libclc
+  # installs libspirv under lib/clang/N/lib/amdgcn-amd-amdhsa-llvm/, but the SYCL driver
+  # looks under the device triple (amdgcn-amd-amdhsa) and can't find it.
+  # Build `pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa` to check.
+  # https://github.com/intel/llvm/issues/23531
   + lib.optionalString rocmSupport ''
-    substituteInPlace libclc/CMakeLists.txt \
-      --replace-fail $'  amdgcn-amd-amdhsa\n' $'  amdgcn-amd-amdhsa\n  amdgcn--amdhsa\n' \
-      --replace-fail 'set( amdgcn-amd-amdhsa_devices none )' \
-        $'set( amdgcn-amd-amdhsa_devices none )\nset( amdgcn--amdhsa_devices none )'
+    substituteInPlace buildbot/configure.py \
+      --replace-fail '";amdgcn-amd-amdhsa-llvm"' '";amdgcn-amd-amdhsa"'
   ''
   # These libdevice compiles target sm_75 (since v7.0.0), which needs PTX >= 6.3.
   # clang picks the PTX ISA from the CUDA version it detects, if it detects nothing it falls back to `+ptx42`.
@@ -297,9 +296,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ unified-runtime.cmakeFlags;
 
-  # This hardening option causes compilation errors when compiling for amdgcn, spirv and others
-  # Must be disabled during intel-llvm's own build (especially for libdevice)
-  hardeningDisable = [ "zerocallusedregs" ];
+  hardeningDisable = [
+    # This hardening option causes compilation errors when compiling for amdgcn, spirv and others
+    # Must be disabled during intel-llvm's own build (especially for libdevice)
+    "zerocallusedregs"
+    # LLVM_ENABLE_ASSERTIONS already defines _LIBCPP_HARDENING_MODE (as extensive),
+    # and the redefinition is an error in sycl-jit, which is built with -Werror
+    "libcxxhardeningfast"
+  ];
 
   requiredSystemFeatures = [ "big-parallel" ];
   enableParallelBuilding = true;
@@ -352,7 +356,7 @@ stdenv.mkDerivation (finalAttrs: {
     # This is for easily referencing version-compatible LLVM libraries
     # and tools that aren't built in this derivation,
     # as well as nix tooling, such as the stdenv.
-    baseLlvm = llvmPackages_22;
+    baseLlvm = llvmPackages_23;
 
     inherit llvmMajorVersion;
 

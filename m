From: "Collin Arnett" <collin@arnett.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dcgm: 4.3.1 -> 4.4.2
Date: Sun, 28 Dec 2025 04:56:52 +0000
Message-ID: <474721.patch.c6cf9e2bf003@nixpkgs.nixlore.dev>
In-Reply-To: <474721@nixpkgs.nixlore.dev>
References: <474721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474721/commits/c6cf9e2bf00324972ba539a4f752491dcc467209
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcgm/dynamic-libs.patch       |  80 +++++----
 .../by-name/dc/dcgm/fix-cublas-includes.patch |  16 ++
 pkgs/by-name/dc/dcgm/fix-paths.patch          |  48 ------
 pkgs/by-name/dc/dcgm/package.nix              |  49 ++++--
 pkgs/by-name/dc/dcgm/remove-cuda-11.patch     | 159 +++++++++++-------
 5 files changed, 196 insertions(+), 156 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcgm/fix-cublas-includes.patch

diff --git a/pkgs/by-name/dc/dcgm/dynamic-libs.patch b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
index fcc544c75bed..a2a79dc13754 100644
--- a/pkgs/by-name/dc/dcgm/dynamic-libs.patch
+++ b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
@@ -1,40 +1,58 @@
 diff --git a/cmake/FindJsoncpp.cmake b/cmake/FindJsoncpp.cmake
-index abedf7bb85..d7a52f5c7b 100644
+index 908dba4..fedfb94 100644
 --- a/cmake/FindJsoncpp.cmake
 +++ b/cmake/FindJsoncpp.cmake
-@@ -16,8 +16,8 @@
+@@ -16,9 +16,9 @@
  
- if (NOT TARGET JsonCpp::JsonCpp)
-     find_package(jsoncpp REQUIRED CONFIG)
+ find_package(jsoncpp REQUIRED CONFIG)
+ 
+-if (TARGET jsoncpp_static)
++if (TARGET jsoncpp)
+     set(Jsoncpp_FOUND TRUE)
 -    set(JSONCPP_STATIC_LIBS jsoncpp_static)
--    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp_static,INTERFACE_INCLUDE_DIRECTORIES>)
 +    set(JSONCPP_STATIC_LIBS jsoncpp)
-+    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp,INTERFACE_INCLUDE_DIRECTORIES>)
- endif()
- # set(Jsoncpp_PATH_PREFIXES /usr/local "${Jsoncpp_ROOT}" "$ENV{HOME}")
- # foreach(prefix ${Jsoncpp_PATH_PREFIXES})
+     set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp_static,INTERFACE_INCLUDE_DIRECTORIES>)
+     mark_as_advanced(JSONCPP_INCLUDE_PATH JSONCPP_STATIC_LIBS)
+ else()
 diff --git a/cmake/FindLibevent.cmake b/cmake/FindLibevent.cmake
-index 354d6f9b99..38aca9534e 100644
+index 93ef27c..b594567 100644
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
+@@ -19,7 +19,13 @@
+ # LIBEVENT_STATIC_LIBS, Libevent static libraries
+ # Libevent_FOUND, If false, do not try to use libevent
+ 
+-find_path(Libevent_INCLUDE_DIR "event2/event.h")
++set(Libevent_EXTRA_PREFIXES / /lib /lib64 /usr/local /opt/local "$ENV{HOME}" "${Libevent_ROOT}")
++foreach(prefix ${Libevent_EXTRA_PREFIXES})
++  list(APPEND Libevent_INCLUDE_PATHS "${prefix}/include")
++  list(APPEND Libevent_LIB_PATHS "${prefix}/lib" "${prefix}/lib64")
++endforeach()
++
++find_path(Libevent_INCLUDE_DIR event.h PATHS ${Libevent_INCLUDE_PATHS})
+ mark_as_advanced(Libevent_INCLUDE_DIR)
+ 
+ if (Libevent_INCLUDE_DIR)
+@@ -31,16 +37,16 @@ if (Libevent_INCLUDE_DIR)
+     set(_Libevent_LIBRARY_SUFFIX ${CMAKE_STATIC_LIBRARY_SUFFIX})
+ 
+     find_library(Libevent_core_LIBRARY
+-        NAMES ${_Libevent_LIBRARY_PREFIX}event_core${_Libevent_LIBRARY_SUFFIX}
+-        HINTS "${_Libevent_INSTALL_PREFIX}")
++        NAMES libevent_core.so
++        PATHS ${Libevent_INCLUDE_PATHS})
+ 
+     find_library(Libevent_extra_LIBRARY
+-        NAMES ${_Libevent_LIBRARY_PREFIX}event_extra${_Libevent_LIBRARY_SUFFIX}
+-        HINTS "${_Libevent_INSTALL_PREFIX}")
++        NAMES libevent_extra.so
++        PATHS ${Libevent_INCLUDE_PATHS})
+ 
+     find_library(Libevent_pthreads_LIBRARY
+-        NAMES ${_Libevent_LIBRARY_PREFIX}event_pthreads${_Libevent_LIBRARY_SUFFIX}
+-        HINTS "${_Libevent_INSTALL_PREFIX}")
++        NAMES libevent_pthreads.so
++        PATHS ${Libevent_INCLUDE_PATHS})
+ 
+     mark_as_advanced(
+         Libevent_core_LIBRARY
diff --git a/pkgs/by-name/dc/dcgm/fix-cublas-includes.patch b/pkgs/by-name/dc/dcgm/fix-cublas-includes.patch
new file mode 100644
index 000000000000..b34b9d06f398
--- /dev/null
+++ b/pkgs/by-name/dc/dcgm/fix-cublas-includes.patch
@@ -0,0 +1,16 @@
+diff --git a/cublas_proxy/CMakeLists.txt b/cublas_proxy/CMakeLists.txt
+index 7a79b12..62c0e4f 100755
+--- a/cublas_proxy/CMakeLists.txt
++++ b/cublas_proxy/CMakeLists.txt
+@@ -27,7 +27,10 @@ macro(define_proxy_lib CUDA_VER)
+ 
+     target_include_directories(${lib_name} PUBLIC
+         $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/..>
+-        $<BUILD_INTERFACE:${CUDA${CUDA_VER}_INCLUDE_DIR}>)
++    )
++    foreach(cuda_include_dir IN LISTS CUDA${CUDA_VER}_INCLUDE_DIR)
++        target_include_directories(${lib_name} PUBLIC $<BUILD_INTERFACE:${cuda_include_dir}>)
++    endforeach()
+ 
+     target_link_libraries(${lib_name} PRIVATE
+         ${CUDA${CUDA_VER}_LIBS}
diff --git a/pkgs/by-name/dc/dcgm/fix-paths.patch b/pkgs/by-name/dc/dcgm/fix-paths.patch
index 86581f406986..9029e2bea7de 100644
--- a/pkgs/by-name/dc/dcgm/fix-paths.patch
+++ b/pkgs/by-name/dc/dcgm/fix-paths.patch
@@ -113,21 +113,6 @@ index d0a75dcede..ccd4347719 100644
  
      // Check for NVVS binary path enviroment variable
      value = std::getenv("NVVS_BIN_PATH");
-diff --git a/modules/mndiag/dcgm_mndiag_structs.hpp b/modules/mndiag/dcgm_mndiag_structs.hpp
-index 40e61a8fd0..7e43ce8bed 100644
---- a/modules/mndiag/dcgm_mndiag_structs.hpp
-+++ b/modules/mndiag/dcgm_mndiag_structs.hpp
-@@ -33,8 +33,8 @@
- constexpr std::string_view ENV_ALLOW_RUN_AS_ROOT = "DCGM_MPIRUN_ALLOW_RUN_AS_ROOT";
- 
- // Default paths
--constexpr std::string_view DEFAULT_MPIRUN_PATH     = "/usr/bin/mpirun";
--constexpr std::string_view DEFAULT_MNUBERGEMM_PATH = "/usr/libexec/datacenter-gpu-manager-4/plugins/cuda12/mnubergemm";
-+constexpr std::string_view DEFAULT_MPIRUN_PATH     = "@mpi@/bin/mpirun";
-+constexpr std::string_view DEFAULT_MNUBERGEMM_PATH = "@dcgm_out@/libexec/datacenter-gpu-manager-4/plugins/cuda12/mnubergemm";
- } //namespace MnDiagConstants
- 
- // Message types
 diff --git a/modules/mndiag/tests/MnDiagManagerTests.cpp b/modules/mndiag/tests/MnDiagManagerTests.cpp
 index 40dbda3b72..5ec8dafa1c 100644
 --- a/modules/mndiag/tests/MnDiagManagerTests.cpp
@@ -204,13 +189,6 @@ index 526c80fd47..1e8596d3b7 100755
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
 index 786d3877fc..ccbeccc81d 100644
 --- a/modules/sysmon/DcgmCpuTopology.cpp
@@ -224,29 +202,3 @@ index 786d3877fc..ccbeccc81d 100644
  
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
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index 7fd5dde85ccf..ed1542c36014 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -11,6 +11,7 @@
   mpiCheckPhaseHook,
   ninja,
   cudaPackages_12,
+  cudaPackages_13,
   boost186,
   fmt_10,
   git,
@@ -31,12 +32,15 @@ let
   # include the CUDA libraries.
   cudaPackageSets = [
     cudaPackages_12
+    cudaPackages_13
   ];
 
   # Select needed redist packages from cudaPackages
   # C.f. https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/scripts/0080_cuda.sh#L24-L39
   getCudaPackages =
-    p: with p; [
+    p:
+    with p;
+    [
       cuda_cccl
       cuda_cudart
       cuda_nvcc
@@ -44,22 +48,21 @@ let
       libcublas
       libcufft
       libcurand
-    ];
+    ]
+    ++ lib.optional (p.cudaMajorVersion >= "13") cuda_crt;
 
   # Builds CMake flags to add CUDA paths for include and lib.
   mkCudaFlags =
     cudaPackages:
     let
       version = cudaPackages.cudaMajorVersion;
-      # The DCGM CMake assumes that the folder containing cuda.h contains all headers, so we must
-      # combine everything together for headers to work.
-      headers = symlinkJoin {
-        name = "cuda-headers-combined-${version}";
-        paths = lib.map (pkg: "${lib.getInclude pkg}/include") (getCudaPackages cudaPackages);
-      };
+      # Create a CMake list format (semicolon-separated, but properly quoted)
+      includePaths = lib.concatMapStringsSep ";" (pkg: "${lib.getInclude pkg}/include") (
+        getCudaPackages cudaPackages
+      );
     in
     [
-      (lib.cmakeFeature "CUDA${version}_INCLUDE_DIR" "${headers}")
+      (lib.cmakeFeature "CUDA${version}_INCLUDE_DIR" "${includePaths}")
       (lib.cmakeFeature "CUDA${version}_LIBS" "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs/libcuda.so")
       (lib.cmakeFeature "CUDA${version}_STATIC_LIBS" "${lib.getLib cudaPackages.cuda_cudart}/lib/libcudart.so")
       (lib.cmakeFeature "CUDA${version}_STATIC_CUBLAS_LIBS" (
@@ -70,27 +73,26 @@ let
       ))
     ];
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "dcgm";
-  version = "4.3.1"; # N.B: If you change this, be sure prometheus-dcgm-exporter supports this version.
+  version = "4.4.2"; # N.B: If you change this, be sure prometheus-dcgm-exporter supports this version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "DCGM";
     # No tag for 4.3.1 yet.
-    #tag = "v${version}";
-    rev = "1477d8785e899ab3450fdff2b486102e9bed096b";
-    hash = "sha256-FebqG28aodENGLNBBbiGpckzzeuP+y44dCALtYnN1yU=";
+    tag = "v${version}";
+    hash = "sha256-md13fDtTGFmxCBK/Or4PvZ7MmBTO0TFHF3Z/KpBAsrs=";
   };
 
   patches = [
     ./remove-cuda-11.patch
     ./dynamic-libs.patch
+    ./fix-cublas-includes.patch
     (replaceVars ./fix-paths.patch {
       inherit coreutils;
       inherit util-linux;
       inherit lshw;
-      inherit mpi;
       inherit (stdenv) shell;
       dcgm_out = null;
     })
@@ -145,10 +147,15 @@ stdenv.mkDerivation {
     "DcgmModuleSysmon::ReadCoreSpeed"
     "DcgmModuleSysmon::ReadTemperature"
     "Sysmon: initialize module"
+
+    # Fail due to missing plugin directory in sandbox
+    "Scenario: GetPluginCudalessDir returns cudaless directory in plugin directory"
   ];
 
   # Add our paths to the CMake flags so FindCuda.cmake can find them.
-  cmakeFlags = lib.concatMap mkCudaFlags cudaPackageSets;
+  cmakeFlags = lib.concatMap mkCudaFlags cudaPackageSets ++ [
+    "-DCMAKE_CXX_FLAGS=-D_GNU_SOURCE"
+  ];
 
   # Lots of dodgy C++.
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
@@ -157,6 +164,16 @@ stdenv.mkDerivation {
   dontUseNinjaCheck = true;
 
   postPatch = ''
+    # Fix gettid.h to include unistd.h unconditionally
+    sed -i '/#pragma once/a #include <unistd.h>' common/gettid.h
+
+    # Fix jsoncpp_static references to use dynamic library
+    find . -name "CMakeLists.txt" -exec sed -i 's/jsoncpp_static/jsoncpp/g' {} +
+
+    # Remove all the problematic test install commands from mndiag
+    # These create symlinks and directories that aren't needed in Nix
+    sed -i '/^install(CODE "$/,/^    COMPONENT Tests)$/d' modules/mndiag/CMakeLists.txt
+
     while read -r -d "" file; do
       substituteInPlace "$file" --replace-quiet @dcgm_out@ "$out"
     done < <(find . '(' -name '*.h' -or -name '*.cpp' ')' -print0)
diff --git a/pkgs/by-name/dc/dcgm/remove-cuda-11.patch b/pkgs/by-name/dc/dcgm/remove-cuda-11.patch
index 81a49ad0a888..c6ac6773cc7d 100644
--- a/pkgs/by-name/dc/dcgm/remove-cuda-11.patch
+++ b/pkgs/by-name/dc/dcgm/remove-cuda-11.patch
@@ -1,130 +1,156 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 11317ae20f..7a6b1d5b75 100755
+index 9686398..8fb4d81 100755
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -269,10 +269,8 @@
+@@ -273,11 +273,9 @@ if (BUILD_TESTING)
      add_library(testing_dcgm_cublas_stubs STATIC)
  endif()
  
 -add_executable(BwChecker_11)
  add_executable(BwChecker_12)
+ add_executable(BwChecker_13)
  add_executable(dcgmi)
 -add_executable(dcgmproftester11)
  add_executable(dcgmproftester12)
+ add_executable(dcgmproftester13)
  add_executable(nv-hostengine)
- add_executable(nvvs)
-@@ -327,9 +325,7 @@
+@@ -334,10 +332,8 @@ add_library(buildinfo_objects STATIC)
  add_library(childprocess STATIC)
  add_library(common_watch_objects STATIC)
  add_library(dcgm_common STATIC)
 -add_library(dcgm_cuda_worker11 STATIC)
  add_library(dcgm_cuda_worker12 STATIC)
+ add_library(dcgm_cuda_worker13 STATIC)
 -add_library(dcgm_cuda_lib11 STATIC)
  add_library(dcgm_cuda_lib12 STATIC)
+ add_library(dcgm_cuda_lib13 STATIC)
  add_library(dcgm_entity_types STATIC)
- add_library(dcgm_logging STATIC)
-@@ -342,7 +338,6 @@
+@@ -351,7 +347,6 @@ add_library(dcgmi_objects_without_main STATIC)
  add_library(nvvs_without_main_objects OBJECT)
  add_library(nvvs_main_objects OBJECT)
  add_library(nvvs_plugins_common_objects OBJECT)
 -add_library(pluginCudaCommon_11 STATIC)
  add_library(pluginCudaCommon_12 STATIC)
+ add_library(pluginCudaCommon_13 STATIC)
  add_library(remoteconn STATIC)
- add_library(sdk_nvml_essentials_objects STATIC)
-@@ -368,24 +363,16 @@
+@@ -378,32 +373,24 @@ add_library(dcgmmodulenvswitch SHARED)
  add_library(dcgmmodulepolicy SHARED)
  add_library(dcgmmodulesysmon SHARED)
  
 -add_library(ContextCreate_11 SHARED)
  add_library(ContextCreate_12 SHARED)
+ add_library(ContextCreate_13 SHARED)
 -add_library(Diagnostic_11 SHARED)
  add_library(Diagnostic_12 SHARED)
+ add_library(Diagnostic_13 SHARED)
 -add_library(Memory_11 SHARED)
  add_library(Memory_12 SHARED)
+ add_library(Memory_13 SHARED)
 -add_library(Memtest_11 SHARED)
  add_library(Memtest_12 SHARED)
+ add_library(Memtest_13 SHARED)
  add_library(NVBandwidth_12 SHARED)
+ add_library(NVBandwidth_13 SHARED)
 -add_library(Pcie_11 SHARED)
  add_library(Pcie_12 SHARED)
+ add_library(Pcie_13 SHARED)
 -add_library(TargetedPower_11 SHARED)
  add_library(TargetedPower_12 SHARED)
+ add_library(TargetedPower_13 SHARED)
 -add_library(TargetedStress_11 SHARED)
  add_library(TargetedStress_12 SHARED)
+ add_library(TargetedStress_13 SHARED)
  
  add_library(dcgm SHARED)
 -add_library(dcgm_cublas_proxy11 SHARED)
  add_library(dcgm_cublas_proxy12 SHARED)
+ add_library(dcgm_cublas_proxy13 SHARED)
  add_library(pluginCommon SHARED)
- 
-@@ -395,20 +382,13 @@
+@@ -414,27 +401,20 @@ add_library(sdk_nvsdm_loader)
  add_library(DCGM::dcgm ALIAS dcgm)
  
  set_target_properties(
 -    ContextCreate_11
      ContextCreate_12
+     ContextCreate_13
 -    Diagnostic_11
      Diagnostic_12
+     Diagnostic_13
 -    Memory_11
      Memory_12
+     Memory_13
 -    Memtest_11
      Memtest_12
+     Memtest_13
      NVBandwidth_12
+     NVBandwidth_13
 -    Pcie_11
      Pcie_12
+     Pcie_13
 -    TargetedPower_11
      TargetedPower_12
+     TargetedPower_13
 -    TargetedStress_11
      TargetedStress_12
+     TargetedStress_13
      dcgm
-     dcgmmoduleconfig
-@@ -419,7 +399,6 @@
+@@ -446,7 +426,6 @@ set_target_properties(
      dcgmmodulenvswitch
      dcgmmodulepolicy
      dcgmmodulesysmon
 -    dcgm_cublas_proxy11
      dcgm_cublas_proxy12
+     dcgm_cublas_proxy13
      pluginCommon
-     PROPERTIES
-@@ -433,7 +412,6 @@
+@@ -461,7 +440,6 @@ set_target_properties(nvvs PROPERTIES
      RUNTIME_OUTPUT_DIRECTORY nvvs)
  
  set_target_properties(
 -    BwChecker_11
      BwChecker_12
+     BwChecker_13
      PROPERTIES
-         INSTALL_RPATH "${DCGM_RPATH}:$ORIGIN/../../../${DCGM_TESTS_ARCH}")
-@@ -441,27 +419,19 @@
+@@ -470,27 +448,20 @@ set_target_properties(
  set_target_properties(dcgmi PROPERTIES RUNTIME_OUTPUT_DIRECTORY dcgmi)
  
  set_target_properties(
 -    ContextCreate_11
      ContextCreate_12
+     ContextCreate_13
 -    Diagnostic_11
      Diagnostic_12
+     Diagnostic_13
 -    Memory_11
      Memory_12
+     Memory_13
 -    Memtest_11
      Memtest_12
+     Memtest_13
      NVBandwidth_12
+     NVBandwidth_13
 -    Pcie_11
      Pcie_12
+     Pcie_13
 -    TargetedPower_11
      TargetedPower_12
+     TargetedPower_13
 -    TargetedStress_11
      TargetedStress_12
+     TargetedStress_13
      nvml_injection
-     nvmli_public
+@@ -498,7 +469,6 @@ set_target_properties(
      nvvs_without_main_objects
      nvvs_plugins_common_objects
      pluginCommon
 -    pluginCudaCommon_11
      pluginCudaCommon_12
+     pluginCudaCommon_13
      PROPERTIES
-         C_VISIBILITY_PRESET default
-@@ -594,18 +564,6 @@
+@@ -630,17 +600,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}"
          COMPONENT Core)
  
- install(
+-install(
 -    TARGETS
 -        dcgm_cublas_proxy11
 -        dcgmproftester11
@@ -135,16 +161,13 @@ index 11317ae20f..7a6b1d5b75 100755
 -    RUNTIME
 -        DESTINATION "${CMAKE_INSTALL_BINDIR}"
 -        COMPONENT Cuda11)
--
--install(
+ 
+ install(
      TARGETS pluginCommon
-     LIBRARY
-         DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cudaless"
-@@ -618,29 +576,6 @@
-     LIBRARY
+@@ -656,28 +615,6 @@ install(
          DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}/plugins/cudaless"
          COMPONENT Core)
--
+ 
 -install(
 -    TARGETS
 -        BwChecker_11
@@ -170,26 +193,28 @@ index 11317ae20f..7a6b1d5b75 100755
  install(
      TARGETS
          dcgm_cublas_proxy12
-@@ -686,7 +621,6 @@
+@@ -758,7 +695,6 @@ install(
  install(
      TARGETS
          dcgm
 -        dcgm_cublas_proxy11
          dcgm_cublas_proxy12
+         dcgm_cublas_proxy13
          dcgmi
-         dcgmmoduleconfig
-@@ -697,7 +631,6 @@
+@@ -770,7 +706,6 @@ install(
          dcgmmodulenvswitch
          dcgmmodulepolicy
          dcgmmodulesysmon
 -        dcgmproftester11
          dcgmproftester12
+         dcgmproftester13
          nv-hostengine
-         nvml_injection
-@@ -725,28 +658,6 @@
+@@ -797,28 +732,6 @@ install(
+         DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cudaless"
+         COMPONENT Tests)
  
- install(
-     TARGETS
+-install(
+-    TARGETS
 -        BwChecker_11
 -        ContextCreate_11
 -        Diagnostic_11
@@ -210,80 +235,92 @@ index 11317ae20f..7a6b1d5b75 100755
 -        DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/nvvs/plugins/cuda11"
 -        COMPONENT Tests)
 -
--install(
--    TARGETS
+ install(
+     TARGETS
          BwChecker_12
-         ContextCreate_12
-         Diagnostic_12
 diff --git a/cmake/FindCuda.cmake b/cmake/FindCuda.cmake
-index 3c1769597a..cf3e54d332 100644
+index 8ac1b31..41e5da2 100644
 --- a/cmake/FindCuda.cmake
 +++ b/cmake/FindCuda.cmake
-@@ -94,10 +94,6 @@
+@@ -14,7 +14,7 @@
+ # limitations under the License.
+ #
  
- endmacro()
+-set(_Cuda_VERSIONS 11.8 12.9 13.0)
++set(_Cuda_VERSIONS 12.9 13.0)
  
--if (NOT DEFINED CUDA11_INCLUDE_DIR)
--    load_cuda(11)
--endif()
--
- if (NOT DEFINED CUDA12_INCLUDE_DIR)
-     load_cuda(12)
- endif()
+ if (CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64")
+     set(_Cuda_TARGET_DIR "targets/x86_64-linux")
 diff --git a/common/CudaLib/CMakeLists.txt b/common/CudaLib/CMakeLists.txt
-index 0b2b0e0217..ea6fd17d8d 100644
+index 399b407..cbddb24 100644
 --- a/common/CudaLib/CMakeLists.txt
 +++ b/common/CudaLib/CMakeLists.txt
-@@ -40,7 +40,6 @@
+@@ -40,7 +40,6 @@ macro(define_dcgm_cuda_lib cuda_version)
          CudaLib.h)
  endmacro()
  
 -define_dcgm_cuda_lib(11)
  define_dcgm_cuda_lib(12)
+ define_dcgm_cuda_lib(13)
+ 
+@@ -58,4 +57,4 @@ target_link_libraries(cuda_lib_base_interface INTERFACE
  
- target_include_directories(cuda_lib_base_interface INTERFACE
+ target_sources(cuda_lib_base_interface INTERFACE
+     CudaLibBase.cpp
+-    CudaLibBase.h)
+\ No newline at end of file
++    CudaLibBase.h)
 diff --git a/common/CudaWorker/CMakeLists.txt b/common/CudaWorker/CMakeLists.txt
-index 958ace542f..f2c6ae748e 100644
+index 406f5a9..2ceba10 100644
 --- a/common/CudaWorker/CMakeLists.txt
 +++ b/common/CudaWorker/CMakeLists.txt
-@@ -35,5 +35,4 @@
+@@ -35,6 +35,5 @@ macro(define_dcgm_cuda_worker cuda_version)
          DcgmDgemm.cpp)
  endmacro()
  
 -define_dcgm_cuda_worker(11)
  define_dcgm_cuda_worker(12)
+ define_dcgm_cuda_worker(13)
 diff --git a/cublas_proxy/CMakeLists.txt b/cublas_proxy/CMakeLists.txt
-index 90dff9e0d2..fe6dd40861 100755
+index 7a79b12..a5b9229 100755
 --- a/cublas_proxy/CMakeLists.txt
 +++ b/cublas_proxy/CMakeLists.txt
-@@ -38,5 +38,4 @@
+@@ -38,6 +38,5 @@ macro(define_proxy_lib CUDA_VER)
          rt)
  endmacro()
  
 -add_subdirectory(Cuda11)
  add_subdirectory(Cuda12)
+ add_subdirectory(Cuda13)
 diff --git a/dcgmproftester/CMakeLists.txt b/dcgmproftester/CMakeLists.txt
-index 9d18940bf1..97aa78321f 100755
+index fc95413..c90cea2 100755
 --- a/dcgmproftester/CMakeLists.txt
 +++ b/dcgmproftester/CMakeLists.txt
-@@ -62,7 +62,6 @@
+@@ -64,7 +64,6 @@ macro(define_dcgmproftester cuda_version)
              ${COMMON_SRCS})
  endmacro()
  
 -define_dcgmproftester(11)
  define_dcgmproftester(12)
+ define_dcgmproftester(13)
  
+@@ -76,4 +75,4 @@ install(
  install(
+     FILES DcgmProfTesterKernels.ptx
+     DESTINATION "${CMAKE_INSTALL_DATADIR}/dcgm_tests/apps/${CMAKE_INSTALL_LIBEXECDIR}/${PROJECT_NAME}"
+-    COMPONENT Tests)
+\ No newline at end of file
++    COMPONENT Tests)
 diff --git a/nvvs/plugin_src/CMakeLists.txt b/nvvs/plugin_src/CMakeLists.txt
-index 21d0131c4a..5a3d371c29 100644
+index 56420f1..c42c6f3 100644
 --- a/nvvs/plugin_src/CMakeLists.txt
 +++ b/nvvs/plugin_src/CMakeLists.txt
-@@ -71,7 +71,7 @@
+@@ -73,7 +73,7 @@ macro(define_plugin PLUGIN_NAME CUDA_VER)
      target_link_libraries(nvvs_plugins INTERFACE "${PLUGIN_NAME}_${CUDA_VER}")
  endmacro()
  
--set(SUPPORTED_CUDA_VERSIONS 11 12)
-+set(SUPPORTED_CUDA_VERSIONS 12)
+-set(SUPPORTED_CUDA_VERSIONS 11 12 13)
++set(SUPPORTED_CUDA_VERSIONS 12 13)
  
  add_subdirectory(common)
  add_subdirectory(contextcreate)

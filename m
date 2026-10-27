From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/65] rocmPackages_10: copy runtime from rocmPackages
Date: Tue, 27 Oct 2026 04:26:03 +0000
Message-ID: <579525.patch.c5f433529129@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/c5f4335291296d9379808bca4bbfc55d04477a29
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verbatim copies of the rocmPackages (ROCm 7.2.4) expressions for
rocm-core, rocm-cmake, rocprofiler-register, rocm-runtime, rocm-comgr,
rocminfo, amdsmi, rocm-smi, hip-common, roctracer, clr, hipify, half,
not yet part of the rocmPackages_10 scope. The following commits update
each one to ROCm 10.1, so their diffs read against 7.2.4.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/10/amdsmi/default.nix        |  96 +++++
 .../amdsmi/drm-struct-redefinition-fix.patch  |  35 ++
 .../10/clr/cmake-find-x11-libgl.patch         |  40 ++
 .../rocm-modules/10/clr/default.nix           | 345 ++++++++++++++++++
 .../10/clr/test-hiprtc-type-traits.cpp        |  68 ++++
 .../10/clr/test-hiprtc-type-traits.nix        |  57 +++
 .../rocm-modules/10/clr/test-isa-compat.nix   |  74 ++++
 .../rocm-modules/10/clr/test-opencl-cts.nix   |  28 ++
 .../rocm-modules/10/clr/test-rocm-smi.nix     |  27 ++
 .../rocm-modules/10/half/default.nix          |  35 ++
 .../rocm-modules/10/hip-common/default.nix    |  46 +++
 .../rocm-modules/10/hipify/default.nix        |  66 ++++
 .../rocm-modules/10/rocm-cmake/default.nix    |  34 ++
 .../rocm-modules/10/rocm-comgr/default.nix    |  88 +++++
 .../fix-ccob-compat-output-filename.patch     |  11 +
 .../rocm-modules/10/rocm-core/default.nix     |  95 +++++
 .../10/rocm-core/env-rocm-path.patch          |  22 ++
 .../rocm-modules/10/rocm-runtime/default.nix  | 109 ++++++
 .../10/rocm-runtime/queue-failure.patch       |  71 ++++
 .../remove-hsa-aqlprofile-dep.patch           |  27 ++
 .../rocm-modules/10/rocm-smi/default.nix      |  78 ++++
 .../rocm-modules/10/rocminfo/default.nix      |  57 +++
 .../10/rocprofiler-register/default.nix       |  97 +++++
 .../rocm-modules/10/roctracer/default.nix     | 118 ++++++
 24 files changed, 1724 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/amdsmi/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
 create mode 100644 pkgs/development/rocm-modules/10/clr/cmake-find-x11-libgl.patch
 create mode 100644 pkgs/development/rocm-modules/10/clr/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.cpp
 create mode 100644 pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
 create mode 100644 pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
 create mode 100644 pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
 create mode 100644 pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
 create mode 100644 pkgs/development/rocm-modules/10/half/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/hip-common/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/hipify/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocm-cmake/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocm-comgr/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocm-core/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocm-core/env-rocm-path.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocm-runtime/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocm-smi/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocminfo/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/roctracer/default.nix

diff --git a/pkgs/development/rocm-modules/10/amdsmi/default.nix b/pkgs/development/rocm-modules/10/amdsmi/default.nix
new file mode 100644
index 000000000000..d483dde8b6e8
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/amdsmi/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  pkg-config,
+  libdrm,
+  python,
+  wrapPython,
+  autoPatchelfHook,
+}:
+
+let
+  esmi_ib_src = fetchFromGitHub {
+    owner = "amd";
+    repo = "esmi_ib_library";
+    tag = "esmi_pkg_ver-4.2";
+    hash = "sha256-czF9ezkAO0PuDkXh8y639AcOZH+KVcWiXPX74H5W/nw=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amdsmi";
+  version = "7.2.4";
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/amdsmi"
+      "shared"
+    ];
+    hash = "sha256-TFi+3txemvV6K827e8S3hZOd9jcj4Qzop6V9CdKrpLg=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/amdsmi";
+
+  postPatch = ''
+    substituteInPlace goamdsmi_shim/CMakeLists.txt \
+      --replace-fail "amd_smi)" ${"'"}''${AMD_SMI_TARGET})' \
+      --replace-fail 'target_link_libraries(''${GOAMDSMI_SHIM_TARGET} -L' '#'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "if(NOT latest_esmi_tag STREQUAL current_esmi_tag)" "if(OFF)"
+
+    # Manually unpack esmi_ib_src and add amd_hsmp.h so execute-process git clone doesn't run
+    cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
+    mkdir -p ./esmi_ib_library/include/asm
+    cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
+  '';
+
+  patches = [
+    # Fix error: redefinition of 'struct drm_color_ctm_3x4'
+    # https://github.com/ROCm/amdsmi/pull/165
+    ./drm-struct-redefinition-fix.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapPython
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libdrm
+  ];
+
+  cmakeFlags = [
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/${python.sitePackages}
+    ln -s $out/share/amd_smi/amdsmi $out/${python.sitePackages}/amdsmi
+
+    makeWrapperArgs=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdrm ]})
+    wrapPythonProgramsIn $out
+    rm $out/bin/amd-smi
+    ln -sf $out/libexec/amdsmi_cli/amdsmi_cli.py $out/bin/amd-smi
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "System management interface for AMD GPUs supported by ROCm";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/amdsmi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "amd-smi";
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch b/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
new file mode 100644
index 000000000000..caf23edcef57
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
@@ -0,0 +1,35 @@
+From b8b4a6bcfe35ba9539a120cfd16573123ddd9241 Mon Sep 17 00:00:00 2001
+From: "Sv. Lockal" <lockalsash@gmail.com>
+Date: Mon, 15 Dec 2025 03:46:35 +0800
+Subject: [PATCH] Fix compilation with libdrm-2.4.130
+
+Fix error: redefinition of 'struct drm_color_ctm_3x4'.
+
+drm_color_ctm_3x4 structure is now defined in https://github.com/torvalds/linux/commit/e5719e7f19009d4fbedf685fc22eec9cd8de154f#diff-4c51fb416ec7cc69566cd7b795ee57eb070aa1006ad65d6962081f039ffb2718
+
+As this structure is unused and not a part of amdsmi public interface,
+it is safe to remove it.
+---
+ include/amd_smi/impl/amdgpu_drm.h | 9 ---------
+ 1 file changed, 9 deletions(-)
+
+diff --git a/include/amd_smi/impl/amdgpu_drm.h b/include/amd_smi/impl/amdgpu_drm.h
+index b56a5ac4b..0e483d13b 100644
+--- a/include/amd_smi/impl/amdgpu_drm.h
++++ b/include/amd_smi/impl/amdgpu_drm.h
+@@ -1625,15 +1625,6 @@ struct drm_amdgpu_info_uq_metadata {
+ #define AMDGPU_FAMILY_GC_11_5_0			150 /* GC 11.5.0 */
+ #define AMDGPU_FAMILY_GC_12_0_0			152 /* GC 12.0.0 */
+ 
+-/* FIXME wrong namespace! */
+-struct drm_color_ctm_3x4 {
+-	/*
+-	 * Conversion matrix with 3x4 dimensions in S31.32 sign-magnitude
+-	 * (not two's complement!) format.
+-	 */
+-	__u64 matrix[12];
+-};
+-
+ #if defined(__cplusplus)
+ }
+ #endif
diff --git a/pkgs/development/rocm-modules/10/clr/cmake-find-x11-libgl.patch b/pkgs/development/rocm-modules/10/clr/cmake-find-x11-libgl.patch
new file mode 100644
index 000000000000..5a36a2c2c74d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/cmake-find-x11-libgl.patch
@@ -0,0 +1,40 @@
+diff --git a/rocclr/cmake/ROCclr.cmake b/rocclr/cmake/ROCclr.cmake
+index 3f233b72f..67bdc62ee 100644
+--- a/rocclr/cmake/ROCclr.cmake
++++ b/rocclr/cmake/ROCclr.cmake
+@@ -44,6 +44,19 @@ find_package(Threads REQUIRED)
+ 
+ find_package(AMD_OPENCL)
+ 
++# Find X11 package
++find_package(X11 REQUIRED)
++if(NOT X11_FOUND)
++    message(FATAL_ERROR "X11 libraries not found")
++endif()
++
++# Find OpenGL package
++find_package(OpenGL REQUIRED)
++if(NOT OpenGL_FOUND)
++    message(FATAL_ERROR "OpenGL not found")
++endif()
++
++
+ add_library(rocclr STATIC)
+ 
+ include(ROCclrCompilerOptions)
+@@ -123,9 +136,14 @@ target_include_directories(rocclr PUBLIC
+   ${ROCCLR_SRC_DIR}/device
+   ${ROCCLR_SRC_DIR}/elf
+   ${ROCCLR_SRC_DIR}/include
++  ${X11_INCLUDE_DIR}
++  ${OPENGL_INCLUDE_DIR}
+   ${AMD_OPENCL_INCLUDE_DIRS})
+ 
+-target_link_libraries(rocclr PUBLIC Threads::Threads)
++target_link_libraries(rocclr PUBLIC
++  Threads::Threads
++  ${X11_LIBRARIES}
++  ${OPENGL_LIBRARIES})
+ # IPC on Windows is not supported
+ if(UNIX)
+   target_link_libraries(rocclr PUBLIC rt)
diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
new file mode 100644
index 000000000000..554c76d845c0
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/default.nix
@@ -0,0 +1,345 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  rocmUpdateScript,
+  makeWrapper,
+  cmake,
+  perl,
+  hip-common,
+  hipcc,
+  rocm-device-libs,
+  rocm-comgr,
+  rocm-runtime,
+  rocm-core,
+  roctracer,
+  rocminfo,
+  rocm-smi,
+  rocprofiler-register,
+  symlinkJoin,
+  numactl,
+  libffi,
+  zstd,
+  zlib,
+  libGL,
+  libxml2,
+  libx11,
+  python3Packages,
+  llvm,
+  khronos-ocl-icd-loader,
+  gcc-unwrapped,
+  writeShellScriptBin,
+  localGpuTargets ? null,
+}:
+
+let
+  inherit (rocm-core) ROCM_LIBPATCH_VERSION;
+  # HIP_CLANG_PATH or ROCM_PATH/llvm
+  # Note: relying on ROCM_PATH/llvm is bad for cross
+  hipClang = symlinkJoin {
+    name = "hipClang";
+    paths = [
+      # FIXME: if we don't put this first aotriton build fails with ld.lld: -flavor gnu
+      # Probably wrapper jank
+      llvm.bintools.bintools
+      llvm.rocm-toolchain
+    ];
+    postBuild = ''
+      rm -rf $out/{include,lib,share,etc,nix-support,usr}
+    '';
+  };
+  hipClangPath = "${hipClang}/bin";
+  wrapperArgs = [
+    "--prefix PATH : $out/bin"
+    "--prefix LD_LIBRARY_PATH : ${rocm-runtime}"
+    "--set HIP_PLATFORM amd"
+    "--set HIP_PATH $out"
+    "--set HIP_CLANG_PATH ${hipClangPath}"
+    "--set DEVICE_LIB_PATH ${rocm-device-libs}/amdgcn/bitcode"
+    "--set HSA_PATH ${rocm-runtime}"
+    "--set ROCM_PATH $out"
+  ];
+  amdclang = writeShellScriptBin "amdclang" ''
+    exec ${hipClang}/bin/clang "$@"
+  '';
+  amdclangxx = writeShellScriptBin "amdclang++" ''
+    exec ${hipClang}/bin/clang++ "$@"
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clr";
+  version = "7.2.4";
+
+  outputs = [
+    "out"
+    "icd"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/clr"
+      "shared"
+    ];
+    hash = "sha256-//cQBKlSB9uSP4fBgJpI1FxnqlzyQN913CHVGa2tqv8=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/clr";
+
+  nativeBuildInputs = [
+    makeWrapper
+    cmake
+    perl
+    python3Packages.python
+    python3Packages.cppheaderparser
+    amdclang
+    amdclangxx
+  ];
+
+  buildInputs = [
+    llvm.llvm
+    numactl
+    libGL
+    libxml2
+    libx11
+    khronos-ocl-icd-loader
+    hipClang
+    libffi
+    zstd
+    zlib
+    rocprofiler-register
+  ];
+
+  propagatedBuildInputs = [
+    rocm-core
+    rocm-device-libs
+    rocm-comgr
+    rocm-runtime
+    rocminfo
+    hipClangPath
+  ];
+
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_DEFAULT_CMP0072" "NEW") # Prefer newer OpenGL libraries
+    (lib.cmakeBool "CLR_BUILD_HIP" true)
+    (lib.cmakeBool "CLR_BUILD_OCL" true)
+    (lib.cmakeFeature "HIP_COMMON_DIR" hip-common.outPath)
+    (lib.cmakeFeature "HIPCC_BIN_DIR" "${hipcc}/bin")
+    (lib.cmakeFeature "HIP_PLATFORM" "amd")
+    (lib.cmakeFeature "PROF_API_HEADER_PATH" "${roctracer.src}/inc/ext")
+    (lib.cmakeFeature "ROCM_PATH" rocminfo.outPath)
+    (lib.cmakeBool "BUILD_ICD" true)
+    (lib.cmakeFeature "AMD_ICD_LIBRARY_DIR" khronos-ocl-icd-loader.outPath)
+
+    # Temporarily set variables to work around upstream CMakeLists issue
+    # Can be removed once https://github.com/ROCm/rocm-cmake/issues/121 is fixed
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  env.LLVM_DIR = "";
+
+  patches = [
+    ./cmake-find-x11-libgl.patch
+    (fetchpatch {
+      # [PATCH] rocclr: Extend HIP ISA compatibility checks
+      hash = "sha256-3MsDL+OQg24wH1RDhbao74RuIbzEAmduwla9KOPzQ/M=";
+      url = "https://github.com/GZGavinZhao/rocm-systems/commit/039cb23b24d739adb8c0f9de8b550d9f557de031.patch";
+      relative = "projects/clr";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs hipamd/*.sh
+    patchShebangs hipamd/src
+  ''
+  # We're not on Windows so these are never installed to hipcc...
+  + ''
+    substituteInPlace hipamd/CMakeLists.txt \
+      --replace-fail "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipcc.bat DESTINATION bin)" "" \
+      --replace-fail "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
+  ''
+  + ''
+    substituteInPlace hipamd/src/hip_embed_pch.sh \
+      --replace-fail "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang" \
+      --replace-fail "\''$LLVM_DIR/bin/llvm-mc" "${lib.getExe' llvm.bintools.bintools "llvm-mc"}"
+  ''
+  + ''
+    substituteInPlace opencl/khronos/icd/loader/icd_platform.h \
+      --replace-fail '#define ICD_VENDOR_PATH "/etc/OpenCL/vendors/";' \
+                     '#define ICD_VENDOR_PATH "/run/opengl-driver/etc/OpenCL/vendors/";'
+  ''
+  # HIP defines __noinline__ as an empty macro for host compilers, which breaks
+  # [[__gnu__::__noinline__]] in libstdc++ 16's <format>
+  # https://github.com/ROCm/rocm-systems/pull/12596
+  + ''
+    substituteInPlace hipamd/include/hip/amd_detail/host_defines.h \
+      --replace-fail $'#define __noinline__\n' ""
+  '';
+
+  postInstall = ''
+    chmod +x $out/bin/*
+    patchShebangs $out/bin
+
+    cp ${amdclang}/bin/* $out/bin/
+    cp ${amdclangxx}/bin/* $out/bin/
+
+    for prog in hip{cc,config}; do
+      wrapProgram $out/bin/$prog ${lib.concatStringsSep " " wrapperArgs}
+    done
+
+    mkdir -p $out/nix-support/
+    echo '
+    export HIP_PATH="${placeholder "out"}"
+    export HIP_PLATFORM=amd
+    export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
+    export NIX_CC_USE_RESPONSE_FILE=0
+    export HIP_CLANG_PATH="${hipClangPath}"
+    export ROCM_LIBPATCH_VERSION="${ROCM_LIBPATCH_VERSION}"
+    export HSA_PATH="${rocm-runtime}"' > $out/nix-support/setup-hook
+
+    # Just link rocminfo, it's easier
+    ln -s ${rocminfo}/bin/* $out/bin
+    ln -s ${rocm-core}/include/* $out/include/
+
+    # Replace rocm-opencl-icd functionality
+    mkdir -p $icd/etc/OpenCL/vendors
+    echo "$out/lib/libamdocl64.so" > $icd/etc/OpenCL/vendors/amdocl64.icd
+
+    # add version info to output (downstream rocmPackages look for this)
+    ln -s ${rocm-core}/.info/ $out/.info
+
+    ln -s ${hipClang} $out/llvm
+  '';
+
+  # libamdhip64.so dlopens its own bare name for hipGetProcAddress symbol resolution,
+  # same pattern with libhiprtc.so, so add own lib directory to all .so's
+  # RPATHs so they can find themselves and neighbouring libs
+  # Must be in postFixup so it runs after patchelf --shrink-rpath which removes
+  # the apparently useless rpath
+  postFixup = ''
+    patchelf --add-rpath "$out/lib" "$out"/lib/*.so
+  '';
+
+  disallowedRequisites = [
+    gcc-unwrapped
+  ];
+
+  passthru = {
+    # All known and valid general GPU targets
+    # We cannot use this for each ROCm library, as each defines their own supported targets
+    # See: https://github.com/ROCm/ROCm/blob/77cbac4abab13046ee93d8b5bf410684caf91145/README.md#library-target-matrix
+    gpuTargets = lib.forEach [
+      # "9-generic" # can handle all Vega variants
+      "900" # MI25, Vega 56/64
+      # "902" # Vega 8
+      # "909" # Renoir Vega APU
+      # "90c" # Renoir Vega APU
+      # Past this point cards need their own kernels for perf despite gfx9-generic compat
+      "906" # MI50/60, Radeon VII - adds dot product & mixed precision FMA ops
+      "908" # MI100 - adds MFMA (matrix fused multiply-add) ops
+      "90a" # MI210/MI250 - additional MFMA variants
+      # "9-4-generic" - since only 942 is valid for 6.4 target it directly
+      # 940/1 - never released publicly, maybe HPE cray specific MI3xx?
+      "942" # MI300A/X, MI325X
+      "950" # MI350X, MI355X
+      # "10-1-generic" # fine for all RDNA1 cards
+      "1010"
+      # "10-3-generic"
+      "1030" # W6800, various Radeon cards
+      # 1100 through 1103 = RDNA3
+      # "11-generic" # will handle 7600, hopefully ryzen AI series iGPUs
+      "1100"
+      "1101"
+      "1102"
+      "1103" # RDNA3 iGPU like Radeon 780M
+      "1150" # Strix Point
+      "1151" # Strix Halo
+      # "12-generic"
+      "1200" # RX 9060
+      "1201" # RX 9070 + XT
+    ] (target: "gfx${target}");
+
+    inherit hipClangPath;
+
+    updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+    impureTests = {
+      # bash $(nix-build -A rocmPackages.clr.impureTests.rocm-smi)
+      rocm-smi = callPackage ./test-rocm-smi.nix {
+        inherit rocm-smi;
+        clr = finalAttrs.finalPackage;
+      };
+      # Simple subset of opencl-cts test_basic
+      opencl-cts = callPackage ./test-opencl-cts.nix {
+        clr = finalAttrs.finalPackage;
+      };
+      generic-arch = callPackage ./test-isa-compat.nix {
+        clr = finalAttrs.finalPackage;
+        name = "generic-arch";
+        offloadArches = [
+          "gfx9-generic"
+          "gfx10-1-generic"
+          "gfx10-3-generic"
+          "gfx11-generic"
+          "gfx12-generic"
+        ];
+      };
+      isa-compat = callPackage ./test-isa-compat.nix {
+        clr = finalAttrs.finalPackage;
+        name = "isa-compat";
+        offloadArches = [
+          "gfx900"
+          "gfx1010"
+          "gfx1030"
+        ];
+      };
+      spirv = callPackage ./test-isa-compat.nix {
+        clr = finalAttrs.finalPackage;
+        name = "spirv";
+        offloadArches = [
+          "amdgcnspirv"
+        ];
+      };
+      hiprtc-type-traits = callPackage ./test-hiprtc-type-traits.nix {
+        clr = finalAttrs.finalPackage;
+        inherit rocm-smi;
+      };
+    };
+
+    selectGpuTargets =
+      {
+        supported ? [ ],
+      }:
+      supported;
+    gpuArchSuffix = "";
+  }
+  // lib.optionalAttrs (localGpuTargets != null) {
+    inherit localGpuTargets;
+    gpuArchSuffix = "-" + (builtins.concatStringsSep "-" localGpuTargets);
+    selectGpuTargets =
+      {
+        supported ? [ ],
+      }:
+      if supported == [ ] then localGpuTargets else lib.lists.intersectLists localGpuTargets supported;
+  };
+
+  meta = {
+    description = "AMD Common Language Runtime for hipamd, opencl, and rocclr";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/clr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.cpp b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.cpp
new file mode 100644
index 000000000000..39a99f39eae1
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.cpp
@@ -0,0 +1,68 @@
+#include <hip/hip_runtime.h>
+#include <hip/hiprtc.h>
+#include <iostream>
+#include <string>
+
+#define CHECK_HIP(expr) do { \
+  if ((expr) != hipSuccess) { \
+    std::cerr << #expr << " failed" << std::endl; \
+    return 1; \
+  } \
+} while(0)
+
+#define CHECK_HIPRTC(expr) do { \
+  hiprtcResult _res = (expr); \
+  if (_res != HIPRTC_SUCCESS) { \
+    std::cerr << #expr << " failed: " << hiprtcGetErrorString(_res) << std::endl; \
+    hiprtcGetProgramLogSize(prog, &log_size); \
+    if (log_size > 0) { \
+      std::string log(log_size, '\0'); \
+      hiprtcGetProgramLog(prog, log.data()); \
+      std::cerr << "Compile log:\n" << log << std::endl; \
+    } \
+    return 1; \
+  } \
+} while(0)
+
+static const char* kernelSource = R"(
+  #include <type_traits>
+
+  extern "C" __global__ void test_kernel(int* out) {
+    static_assert(std::is_same<int, std::remove_const<const int>::type>::value,
+                  "type_traits not working");
+    out[0] = 5;
+  }
+)";
+
+int main() {
+  hiprtcProgram prog;
+  size_t log_size = 0;
+  CHECK_HIPRTC(hiprtcCreateProgram(&prog, kernelSource, "test.hip", 0, nullptr, nullptr));
+  CHECK_HIPRTC(hiprtcCompileProgram(prog, 0, nullptr));
+
+  size_t code_size;
+  CHECK_HIPRTC(hiprtcGetCodeSize(prog, &code_size));
+  std::string code(code_size, '\0');
+  CHECK_HIPRTC(hiprtcGetCode(prog, code.data()));
+  hiprtcDestroyProgram(&prog);
+
+  hipModule_t module;
+  hipFunction_t kernel;
+  CHECK_HIP(hipModuleLoadData(&module, code.data()));
+  CHECK_HIP(hipModuleGetFunction(&kernel, module, "test_kernel"));
+
+  int* d_out;
+  int h_out = 0;
+  CHECK_HIP(hipMalloc(&d_out, sizeof(int)));
+  void* args[] = { &d_out };
+  CHECK_HIP(hipModuleLaunchKernel(kernel, 1, 1, 1, 1, 1, 1, 0, nullptr, args, nullptr));
+  CHECK_HIP(hipMemcpy(&h_out, d_out, sizeof(int), hipMemcpyDeviceToHost));
+
+  if (h_out != 5) {
+    std::cerr << "Kernel output mismatch: expected 5, got " << h_out << std::endl;
+    return 1;
+  }
+
+  std::cout << "HIPRTC type_traits test passed (output=" << h_out << ")" << std::endl;
+  return 0;
+}
diff --git a/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
new file mode 100644
index 000000000000..f0f3628fcdaa
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/test-hiprtc-type-traits.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  makeImpureTest,
+  clr,
+  rocm-smi,
+}:
+# minimal hiprtc test that compiles a kernel using <type_traits> at runtime
+# mirrors an migraphx workload, better test/iteration UX to be able to confirm
+# with just a build up to clr
+let
+  hiprtc-test = stdenv.mkDerivation {
+    pname = "hiprtc-type-traits-test";
+    version = "0";
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [ clr ];
+
+    buildPhase = ''
+      runHook preBuild
+      hipcc -o hiprtc-test ${./test-hiprtc-type-traits.cpp} -lhiprtc
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      cp hiprtc-test $out/bin/
+      runHook postInstall
+    '';
+  };
+in
+makeImpureTest {
+  name = "hiprtc-type-traits";
+  testedPackage = "rocmPackages.clr";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [
+    hiprtc-test
+    rocm-smi
+  ];
+
+  testScript = ''
+    rocm-smi
+    hiprtc-test
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix b/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
new file mode 100644
index 000000000000..2eca8edbff3d
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/test-isa-compat.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  makeImpureTest,
+  fetchFromGitHub,
+  clr,
+  rocm-smi,
+  name,
+  offloadArches,
+}:
+
+let
+  # TODO: swap to another tiny test if this breaks; upstream is archived but fine for now
+  vectoradd = stdenv.mkDerivation {
+    pname = "rocm-hip-vectoradd";
+    version = "2024-04-11";
+
+    src = fetchFromGitHub {
+      owner = "ROCm";
+      repo = "HIP-Examples";
+      rev = "cdf9d101acd9a3fc89ee750f73c1f1958cbd5cc3";
+      hash = "sha256-/I1KmOBFbEZIjA1vRE+2tPTtEKtOgazjCbnZtr+87E0=";
+    };
+
+    nativeBuildInputs = [
+      clr
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      amdclang++ -x hip -o $out/bin/vectoradd \
+        ${lib.concatMapStringsSep " " (arch: "--offload-arch=${arch}") offloadArches} \
+        vectorAdd/vectoradd_hip.cpp
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "vectorAdd HIP example for ROCm";
+      homepage = "https://github.com/ROCm/HIP-Examples";
+      license = lib.licenses.unfree;
+      platforms = lib.platforms.linux;
+      teams = [ lib.teams.rocm ];
+    };
+  };
+
+in
+makeImpureTest {
+  inherit name;
+  testedPackage = "rocmPackages.clr";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [
+    vectoradd
+    rocm-smi
+  ];
+
+  testScript = ''
+    rocm-smi
+
+    vectoradd
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
new file mode 100644
index 000000000000..77929531f900
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  makeImpureTest,
+  opencl-cts,
+  clr,
+}:
+
+makeImpureTest {
+  name = "opencl-cts";
+  testedPackage = "rocmPackages.clr";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [ opencl-cts ];
+  OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
+
+  testScript = ''
+    test_basic arraycopy arrayreadwrite astype barrier vector_swizzle work_item_functions
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix b/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
new file mode 100644
index 000000000000..e03655907c7b
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/clr/test-rocm-smi.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  makeImpureTest,
+  clinfo,
+  clr,
+  rocm-smi,
+}:
+
+makeImpureTest {
+  name = "rocm-smi";
+  testedPackage = "rocmPackages.clr";
+  nativeBuildInputs = [
+    clinfo
+    rocm-smi
+  ];
+  OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
+
+  testScript = ''
+    # Test fails if the number of platforms is 0
+    clinfo | grep -E 'Number of platforms * [1-9]'
+    rocm-smi | grep -A1 GPU
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/half/default.nix b/pkgs/development/rocm-modules/10/half/default.nix
new file mode 100644
index 000000000000..8541b82d596f
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/half/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "half";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "half";
+    tag = "rocm-${finalAttrs.version}";
+    hash = "sha256-If9O5BEeymsLN+C0drZsPSxEWXpJTxeDBGNHNXSumm4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+  ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "C++ library for half precision floating point arithmetics";
+    homepage = "https://github.com/ROCm/half";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/hip-common/default.nix b/pkgs/development/rocm-modules/10/hip-common/default.nix
new file mode 100644
index 000000000000..f2415ab549c3
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hip-common/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hip-common";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/hip"
+      "shared"
+    ];
+    hash = "sha256-orfTXKjcZJ5E73cmXEyltZVYhCQo8FLExVHM3J/rqUM=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/hip";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv * $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "C++ Heterogeneous-Compute Interface for Portability";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/hip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/hipify/default.nix b/pkgs/development/rocm-modules/10/hipify/default.nix
new file mode 100644
index 000000000000..b121f0859dce
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipify/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  llvm,
+  zlib,
+  zstd,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hipify";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "HIPIFY";
+    tag = "rocm-${finalAttrs.version}";
+    hash = "sha256-LC0lnYetV7RPVw92zew6za6bDH4zmnERXUM4MVaRVtc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    llvm.rocm-toolchain
+  ];
+
+  buildInputs = [
+    llvm.llvm
+    llvm.clang-unwrapped
+    perl
+    zlib
+    zstd
+  ];
+
+  env.CXXFLAGS = "-I${lib.getInclude llvm.llvm}/include -I${lib.getInclude llvm.clang-unwrapped}/include";
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${LLVM_TOOLS_BINARY_DIR}/clang" "${llvm.rocm-toolchain}/bin/clang"
+    chmod +x bin/*
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  postInstall = ''
+    rm $out/bin/hipify-perl
+    chmod +x $out/bin/*
+    chmod +x $out/libexec/*
+    patchShebangs $out/bin/
+    patchShebangs $out/libexec/
+    ln -s $out/{libexec/hipify,bin}/hipify-perl
+  '';
+
+  meta = {
+    description = "Convert CUDA to Portable C++ Code";
+    homepage = "https://github.com/ROCm/HIPIFY";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
new file mode 100644
index 000000000000..dac12d5d0fcc
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  rocm-core,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocm-cmake";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-cmake";
+    tag = "rocm-${finalAttrs.version}";
+    hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ rocm-core ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "CMake modules for common build tasks for the ROCm stack";
+    homepage = "https://github.com/ROCm/rocm-cmake";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
new file mode 100644
index 000000000000..e7663a1f7130
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  cmake,
+  llvm,
+  python3,
+  rocm-device-libs,
+  zlib,
+  zstd,
+}:
+
+let
+  llvmNativeTarget =
+    if stdenv.hostPlatform.isx86_64 then
+      "X86"
+    else if stdenv.hostPlatform.isAarch64 then
+      "AArch64"
+    else
+      throw "Unsupported ROCm LLVM platform";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocm-comgr";
+  # In-tree with ROCm LLVM
+  inherit (llvm.llvm) version;
+  src = llvm.llvm.monorepoSrc;
+  sourceRoot = "${finalAttrs.src.name}/amd/comgr";
+  strictDeps = true;
+
+  patches = [
+    # [Comgr] Extend ISA compatibility
+    (fetchpatch {
+      hash = "sha256-X2VPGigK582J+a/u2Kg74w25/+CTpVWU9D3Eqgnb2PU=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
+      relative = "amd/comgr";
+    })
+    # [Comgr] Extend ISA compatibility for CCOB
+    (fetchpatch {
+      hash = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
+      relative = "amd/comgr";
+    })
+    # Fix: CCOB compat patch used coerced (featureless) name for output filename,
+    # causing CLR's code_obj_map key to miss when looking up device ISA with features
+    ./fix-ccob-compat-output-filename.patch
+  ];
+
+  postPatch =
+    # Fix relative path assumption for libllvm
+    ''
+      substituteInPlace cmake/opencl_header.cmake \
+        --replace-fail "\''${CLANG_CMAKE_DIR}/../../../" "${llvm.clang-unwrapped.lib}"
+    ''
+    # Bake LLVM root for cfg/includes or HIPRTC can't find C++ stdlib headers (e.g. <type_traits>).
+    + ''
+      substituteInPlace src/comgr-env.cpp \
+        --replace-fail \
+          'return EnvLLVMPath;' \
+          'return EnvLLVMPath ? EnvLLVMPath : "${llvm.rocm-toolchain}";'
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  buildInputs = [
+    llvm.llvm
+    llvm.clang-unwrapped
+    llvm.lld
+    rocm-device-libs
+    zlib
+    zstd
+  ];
+
+  cmakeFlags = [
+    "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}"
+  ];
+
+  meta = {
+    description = "APIs for compiling and inspecting AMDGPU code objects";
+    homepage = "https://github.com/ROCm/ROCm-CompilerSupport/tree/amd-stg-open/lib/comgr";
+    license = lib.licenses.ncsa;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch b/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch
new file mode 100644
index 000000000000..813f419ef3a9
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/fix-ccob-compat-output-filename.patch
@@ -0,0 +1,11 @@
+--- a/src/comgr-compiler.cpp
++++ b/src/comgr-compiler.cpp
+@@ -1425,7 +1425,7 @@
+       // Add an output file for each target
+       SmallString<128> OutputFilePath = OutputDir;
+       sys::path::append(OutputFilePath,
+-                        OutputPrefix + "-" + CompatEntry + "." + FileExtension);
++                        OutputPrefix + "-" + Entry + "." + FileExtension);
+
+       BundlerConfig.TargetNames.emplace_back(CompatEntry);
+       BundlerConfig.OutputFileNames.emplace_back(OutputFilePath);
diff --git a/pkgs/development/rocm-modules/10/rocm-core/default.nix b/pkgs/development/rocm-modules/10/rocm-core/default.nix
new file mode 100644
index 000000000000..861c6107935e
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-core/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  writeText,
+}:
+
+# rocm-core is used by most distros for a few purposes:
+# - meta package that all rocm packages depend so `apt-get remove rocm-core` removes all rocm packages
+# - provide overall ROCM_PATH
+# - provide rocm version info and path to rocm version headers
+# only the last usage makes sense in nixpkgs
+let
+  padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocm-core";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocm-core"
+      "shared"
+    ];
+    hash = "sha256-Y3WuDwruD5zKN2epwfUCZAGq5vgxCT27awJN8JxmOsY=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocm-core";
+
+  patches = [
+    ./env-rocm-path.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  env = {
+    ROCM_LIBPATCH_VERSION = "${lib.versions.major finalAttrs.version}${padIfSingle (lib.versions.minor finalAttrs.version)}${padIfSingle (lib.versions.patch finalAttrs.version)}";
+    BUILD_ID = "nixpkgs-${finalAttrs.env.ROCM_LIBPATCH_VERSION}";
+    ROCM_BUILD_ID = "${finalAttrs.env.BUILD_ID}";
+  };
+  cmakeFlags = [
+    "-DROCM_LIBPATCH_VERSION=${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
+    "-DROCM_VERSION=${finalAttrs.version}"
+    "-DBUILD_ID=${finalAttrs.env.BUILD_ID}"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_BINDIR=bin"
+  ];
+
+  setupHook = writeText "setupHook.sh" ''
+    export ROCM_VERSION="${finalAttrs.version}"
+    export ROCM_LIBPATCH_VERSION="${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
+    export ROCM_BUILD_ID="${finalAttrs.env.ROCM_BUILD_ID}"
+  '';
+
+  doInstallCheck = true;
+  preInstallCheck =
+    # Test that the CMake config file can be included and sets expected vars
+    ''
+      mkdir test_project
+      pushd test_project
+
+      echo '
+        cmake_minimum_required(VERSION 3.16)
+        project(test_rocm_core)
+        find_package(rocm-core REQUIRED)
+        if(NOT DEFINED ROCM_CORE_INCLUDE_DIR)
+          message(FATAL_ERROR "ROCM_CORE_INCLUDE_DIR not set")
+        endif()
+        message(STATUS "Found ROCM_CORE_INCLUDE_DIR: ''${ROCM_CORE_INCLUDE_DIR}")
+        message(STATUS "Found ROCM_PATH: ''${ROCM_PATH}")
+      ' > CMakeLists.txt
+
+      CMAKE_PREFIX_PATH="$out" cmake .
+      popd
+
+      . $out/nix-support/setup-hook
+      env | grep '^ROCM'
+    '';
+
+  passthru.ROCM_LIBPATCH_VERSION = finalAttrs.env.ROCM_LIBPATCH_VERSION;
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Utility for getting the ROCm release version";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/rocm-core";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocm-core/env-rocm-path.patch b/pkgs/development/rocm-modules/10/rocm-core/env-rocm-path.patch
new file mode 100644
index 000000000000..a40fa33b90ce
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-core/env-rocm-path.patch
@@ -0,0 +1,22 @@
+In FHS distros rocm-core expects to be installed colocated with a full set of ROCM packages.
+In nixpkgs contexts, we don't want rocm-core to be a ROCM_PATH root.
+diff --git a/cmake_modules/rocm-core-config.cmake.in b/cmake_modules/rocm-core-config.cmake.in
+index f5fe07c..9d72c9c 100644
+--- a/cmake_modules/rocm-core-config.cmake.in
++++ b/cmake_modules/rocm-core-config.cmake.in
+@@ -11,7 +11,14 @@ set_and_check(rocm_core_INCLUDE_DIR "@PACKAGE_INCLUDE_INSTALL_DIR@")
+ set_and_check(ROCM_CORE_INCLUDE_DIR "@PACKAGE_INCLUDE_INSTALL_DIR@")
+ set_and_check(rocm_core_LIB_DIR "@PACKAGE_LIB_INSTALL_DIR@")
+ set_and_check(ROCM_CORE_LIB_DIR "@PACKAGE_LIB_INSTALL_DIR@")
+-set_and_check(ROCM_PATH "${PACKAGE_PREFIX_DIR}")
++# Set ROCM_PATH with priority: existing value > environment variable > package prefix
++if(NOT DEFINED ROCM_PATH)
++    if(DEFINED ENV{ROCM_PATH})
++        set(ROCM_PATH "$ENV{ROCM_PATH}")
++    else()
++        set_and_check(ROCM_PATH "${PACKAGE_PREFIX_DIR}")
++    endif()
++endif()
+ 
+ get_filename_component(ROCM_CORE_CMAKE_DIR "${CMAKE_CURRENT_LIST_FILE}" PATH)
+ include("${ROCM_CORE_CMAKE_DIR}/rocmCoreTargets.cmake")
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/default.nix b/pkgs/development/rocm-modules/10/rocm-runtime/default.nix
new file mode 100644
index 000000000000..255fce0eb24e
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-runtime/default.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  rocmUpdateScript,
+  pkg-config,
+  cmake,
+  xxd,
+  rocm-device-libs,
+  rocprofiler-register,
+  elfutils,
+  libdrm,
+  numactl,
+  llvm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocm-runtime";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocr-runtime"
+      "shared"
+    ];
+    hash = "sha256-hcyjOLMtoBX/p6r6R9Bl9635DuvI6rTn1KziHMeyYM0=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocr-runtime";
+
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    xxd # used by create_hsaco_ascii_file.sh
+    llvm.rocm-toolchain
+  ];
+
+  buildInputs = [
+    llvm.clang-unwrapped
+    llvm.llvm
+    elfutils
+    libdrm
+    numactl
+    rocprofiler-register
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  patches = [
+    # Vendored upstream PR for fix for segfault when queue allocation fails
+    # https://github.com/ROCm/rocm-systems/pull/2850
+    ./queue-failure.patch
+    (fetchpatch {
+      # [PATCH] rocr: Extend HIP ISA compatibility check
+      hash = "sha256-8r2Lb5lBfFaZC3knCxfXGcnkzNv6JxOKyJn2rD5gus4=";
+      url = "https://github.com/GZGavinZhao/rocm-systems/commit/dcef23cf896f4dcbc7ed81abeaa4ec2208dcdd8c.patch";
+      relative = "projects/rocr-runtime";
+    })
+    (fetchpatch {
+      # [PATCH] kfd_ioctl: fix UB due to 1 << 31
+      url = "https://github.com/ROCm/ROCR-Runtime/commit/41bfc66aef437a5b349f71105fa4b907cc7e17d5.patch";
+      hash = "sha256-A7VhPR3eSsmjq2cTBSjBIz9i//WiNjoXm0EsRKtF+ns=";
+    })
+    # This causes a circular dependency, aqlprofile relies on hsa-runtime64
+    # which is part of rocm-runtime
+    # Worked around by having rocprofiler load aqlprofile directly
+    ./remove-hsa-aqlprofile-dep.patch
+  ];
+
+  postPatch = ''
+    patchShebangs --build \
+      runtime/hsa-runtime/core/runtime/trap_handler/create_trap_handler_header.sh \
+      runtime/hsa-runtime/core/runtime/blit_shaders/create_blit_shader_header.sh \
+      runtime/hsa-runtime/image/blit_src/create_hsaco_ascii_file.sh
+    patchShebangs --host image core runtime
+
+    substituteInPlace CMakeLists.txt \
+      --replace 'hsa/include/hsa' 'include/hsa'
+
+    substituteInPlace runtime/hsa-runtime/image/blit_src/CMakeLists.txt \
+      --replace-fail 'COMMAND clang' "COMMAND ${llvm.rocm-toolchain}/bin/clang"
+
+    export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Platform runtime for ROCm";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/rocr-runtime";
+    license = lib.licenses.ncsa;
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch b/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
new file mode 100644
index 000000000000..f9087144bc22
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-runtime/queue-failure.patch
@@ -0,0 +1,71 @@
+From b7717446c85d08b2d7c0c60ba3ac0eff11ee6120 Mon Sep 17 00:00:00 2001
+From: Luna Nova <git@lunnova.dev>
+Date: Tue, 20 Jan 2026 12:55:45 -0800
+Subject: [PATCH 1/2] rocm-runtime: fix crash in QueueCreate due to trying to
+ free non allocated scratch
+
+if (scratch.main_queue_base != nullptr) before calling ReleaseQueueMainScratch
+because ReleaseQueueMainScratch is only valid if main_queue_base is set
+and the scope guard can fire for an error allocating the queue.
+---
+ .../runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp        | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
+index 01b01fe869..83db40dacc 100644
+--- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
++++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
+@@ -1792,7 +1792,9 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
+   scratch.main_queue_base = nullptr;
+   scratch.main_queue_process_offset = 0;
+ 
+-  MAKE_NAMED_SCOPE_GUARD(scratchGuard, [&]() { ReleaseQueueMainScratch(scratch); });
++  MAKE_NAMED_SCOPE_GUARD(scratchGuard, [&]() {
++    if (scratch.main_queue_base != nullptr) ReleaseQueueMainScratch(scratch);
++  });
+ 
+   if (scratch.main_size != 0) {
+     AcquireQueueMainScratch(scratch);
+-- 
+2.52.0
+
+
+From 9c1746cd76a703e4d2321dc2ffe85fc61bfd2f21 Mon Sep 17 00:00:00 2001
+From: Luna Nova <git@lunnova.dev>
+Date: Tue, 20 Jan 2026 13:00:32 -0800
+Subject: [PATCH 2/2] rocm-runtime: log for errors in QueueCreate
+
+---
+ .../runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp   | 9 ++++++++-
+ 1 file changed, 8 insertions(+), 1 deletion(-)
+
+diff --git a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
+index 83db40dacc..ae68732eb5 100644
+--- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
++++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
+@@ -1799,6 +1799,9 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
+   if (scratch.main_size != 0) {
+     AcquireQueueMainScratch(scratch);
+     if (scratch.main_queue_base == nullptr) {
++      LogPrint(HSA_AMD_LOG_FLAG_INFO,
++               "Failed to allocate scratch memory for queue, size=%zu, node=%u",
++               scratch.main_size, node_id());
+       return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
+     }
+   }
+@@ -1827,7 +1830,11 @@ hsa_status_t GpuAgent::QueueCreate(size_t size, hsa_queue_type32_t queue_type, u
+             node_id()));
+   }
+ 
+-  if (!shared_queue) return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
++  if (!shared_queue) {
++    LogPrint(HSA_AMD_LOG_FLAG_INFO,
++             "Failed to allocate shared queue descriptor memory, node=%u", node_id());
++    return HSA_STATUS_ERROR_OUT_OF_RESOURCES;
++  }
+ 
+   auto aql_queue = new AqlQueue(shared_queue, this, size, node_id(), scratch, event_callback, data,
+                                 flags);
+-- 
+2.52.0
+
diff --git a/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch b/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch
new file mode 100644
index 000000000000..b8ed57d049bc
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-runtime/remove-hsa-aqlprofile-dep.patch
@@ -0,0 +1,27 @@
+libhsa-amd-aqlprofile64 library is unfree
+Bug: https://github.com/ROCm/ROCm/issues/1781
+--- a/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
++++ b/runtime/hsa-runtime/core/runtime/amd_gpu_agent.cpp
+@@ -1333,11 +1333,6 @@ hsa_status_t GpuAgent::GetInfo(hsa_agent_info_t attribute, void* value) const {
+         setFlag(HSA_EXTENSION_AMD_PC_SAMPLING);
+       }
+ 
+-      if (os::LibHandle lib = os::LoadLib(kAqlProfileLib)) {
+-        os::CloseLib(lib);
+-        setFlag(HSA_EXTENSION_AMD_AQLPROFILE);
+-      }
+-
+       setFlag(HSA_EXTENSION_AMD_PROFILER);
+ 
+       break;
+--- a/runtime/hsa-runtime/core/runtime/hsa.cpp
++++ b/runtime/hsa-runtime/core/runtime/hsa.cpp
+@@ -490,7 +490,7 @@ hsa_status_t hsa_system_get_major_extension_table(uint16_t extension, uint16_t v
+     return HSA_STATUS_SUCCESS;
+   }
+ 
+-  if (extension == HSA_EXTENSION_AMD_AQLPROFILE) {
++  if (0) {
+     if (version_major != hsa_ven_amd_aqlprofile_VERSION_MAJOR) {
+       debug_print("aqlprofile API incompatible ver %d, current ver %d\n",
+         version_major, hsa_ven_amd_aqlprofile_VERSION_MAJOR);
diff --git a/pkgs/development/rocm-modules/10/rocm-smi/default.nix b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
new file mode 100644
index 000000000000..ad5309419916
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  pkg-config,
+  libdrm,
+  cmake,
+  wrapPython,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocm-smi";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocm-smi-lib"
+      "shared"
+    ];
+    hash = "sha256-Si8SbeVKUBtqk6h2QJ9ssQV68bLq6TvESrYXJuArHd8=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocm-smi-lib";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  propagatedBuildInputs = [
+    libdrm
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    wrapPython
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBEXECDIR" "libexec")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ];
+
+  postInstall =
+    # wrap python programs, but undo two that need to be importable at that path
+    ''
+      wrapPythonProgramsIn $out
+      mv $out/libexec/rocm_smi/.rsmiBindingsInit.py-wrapped $out/libexec/rocm_smi/rsmiBindingsInit.py
+      mv $out/libexec/rocm_smi/.rsmiBindings.py-wrapped $out/libexec/rocm_smi/rsmiBindings.py
+    ''
+    # workaround: propagate libdrm/ manually
+    # rocm-toolchain doesn't automatically add buildInputs to isystem include path like
+    # wrapper based toolchains, cmake files often don't find_package(rocm-smi) so
+    # can't rely on cmake propagated interface
+    # upstream have been shipping libdrm copied into /opt/rocm
+    + ''
+      ln -s ${libdrm.dev}/include/libdrm/ $out/include/
+    '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "System management interface for AMD GPUs supported by ROCm";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/rocm-smi-lib";
+    changelog = "https://github.com/ROCm/rocm-systems/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "rocm-smi";
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocminfo/default.nix b/pkgs/development/rocm-modules/10/rocminfo/default.nix
new file mode 100644
index 000000000000..1cfbe4ddc9b7
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocminfo/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  rocm-runtime,
+  busybox,
+  python3,
+  gnugrep,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "7.2.4";
+  pname = "rocminfo";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocminfo"
+      "shared"
+    ];
+    hash = "sha256-0esRBEXVibC2uzyonpc0ABNNHQ2NAWZrBmmg6p1zP0c=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocminfo";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+    python3
+  ];
+
+  buildInputs = [ rocm-runtime ];
+  cmakeFlags = [ "-DROCRTST_BLD_TYPE=Release" ];
+
+  prePatch = ''
+    patchShebangs rocm_agent_enumerator
+    sed 's,lsmod | grep ,${busybox}/bin/lsmod | ${gnugrep}/bin/grep ,' -i rocminfo.cc
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "ROCm Application for Reporting System Info";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/rocminfo";
+    license = lib.licenses.ncsa;
+    mainProgram = "rocminfo";
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
new file mode 100644
index 000000000000..710985790d70
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  numactl,
+  libpciaccess,
+  libxml2,
+  elfutils,
+  glog,
+  fmt,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  clang,
+  python3Packages,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocprofiler-register";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocprofiler-register"
+      "shared"
+    ];
+    hash = "sha256-XhxED3LHIjxBcSVyyEC3pgg0fyKyfKtHkF7umExSboM=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler-register";
+
+  patches = [
+    (fetchpatch {
+      # [rocprofiler-sdk][rocprofiler-register] add CPackComponent
+      url = "https://github.com/ROCm/rocm-systems/commit/ef7253365c420ca486f074b9e9119a222e30fea0.patch";
+      hash = "sha256-dwqvZ4AaTcOk2mSnxgHp/NbhjlD8W6KVz1H5ZF4i/Tw=";
+      relative = "projects/rocprofiler-register";
+    })
+    (fetchpatch {
+      # [rocprofiler-register] Fix compilation with system fmt/glog
+      url = "https://github.com/ROCm/rocm-systems/commit/c8ad2522083c6e00539ce5c1c22df766c20084fb.patch";
+      hash = "sha256-VloRKV6kUzIfIInltx/bV1EM0FUfeQZrVAx6qgdsLyg=";
+      relative = "projects/rocprofiler-register";
+    })
+    (fetchpatch {
+      # fix(rocprofiler-sdk): include fmt/format.h instead of fmt/core.h for fmt::format
+      # fmt 12.2.0 changes the meaning of fmt/core.h so it no longer includes
+      # fmt::format, so this upstream commit switches to the correct header.
+      url = "https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a.patch";
+      hash = "sha256-ip/s7tmUptcXMen3fyQJYKiZKwoe3SH0XqTVb0YBA7k=";
+      relative = "projects/rocprofiler-register";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    clang
+  ];
+
+  buildInputs = [
+    numactl
+    libpciaccess
+    libxml2
+    elfutils
+    glog
+    fmt
+
+    python3Packages.lxml
+    python3Packages.cppheaderparser
+    python3Packages.pyyaml
+    python3Packages.barectf
+    python3Packages.pandas
+  ];
+  cmakeFlags = [
+    "-DROCPROFILER_REGISTER_BUILD_TESTS=0"
+    "-DROCPROFILER_REGISTER_BUILD_SAMPLES=0"
+    "-DROCPROFILER_REGISTER_BUILD_GLOG=OFF"
+    "-DROCPROFILER_REGISTER_BUILD_FMT=OFF"
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Profiling with perf-counters and derived metrics";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/rocprofiler-register";
+    license = lib.licenses.mit; # mitx11
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/roctracer/default.nix b/pkgs/development/rocm-modules/10/roctracer/default.nix
new file mode 100644
index 000000000000..6cc979eb3648
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/roctracer/default.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  clr,
+  rocm-device-libs,
+  libxml2,
+  doxygen,
+  graphviz,
+  gcc-unwrapped,
+  libbacktrace,
+  rocm-runtime,
+  python3Packages,
+  buildDocs ? false, # Nothing seems to be generated, so not making the output
+  buildTests ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "roctracer";
+  version = "7.2.4";
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals buildDocs [
+    "doc"
+  ]
+  ++ lib.optionals buildTests [
+    "test"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/roctracer"
+      "shared"
+    ];
+    hash = "sha256-Ps9b/MMdxXthGV96ZDg0kZGPdmn7Sy5if1a/Fjx2fEE=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/roctracer";
+
+  nativeBuildInputs = [
+    cmake
+    clr
+  ]
+  ++ lib.optionals buildDocs [
+    doxygen
+    graphviz
+  ];
+
+  buildInputs = [
+    libxml2
+    libbacktrace
+    python3Packages.python
+    python3Packages.cppheaderparser
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Needed with GCC 12
+    "-Wno-error=array-bounds"
+  ];
+
+  postPatch = ''
+    export HIP_DEVICE_LIB_PATH=${rocm-device-libs}/amdgcn/bitcode
+  ''
+  + lib.optionalString (!buildTests) ''
+    substituteInPlace CMakeLists.txt \
+      --replace "add_subdirectory(test)" ""
+  '';
+
+  # Tests always fail, probably need GPU
+  # doCheck = buildTests;
+
+  postInstall =
+    lib.optionalString buildDocs ''
+      mkdir -p $doc
+    ''
+    + lib.optionalString buildTests ''
+      mkdir -p $test/bin
+      # Not sure why this is an install target
+      find $out/test -executable -type f -exec mv {} $test/bin \;
+      rm $test/bin/{*.sh,*.py}
+      patchelf --set-rpath $out/lib:${
+        lib.makeLibraryPath (
+          finalAttrs.buildInputs
+          ++ [
+            clr
+            gcc-unwrapped.lib
+            rocm-runtime
+          ]
+        )
+      } $test/bin/*
+      rm -rf $out/test
+    '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Tracer callback/activity library";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/roctracer";
+    license = lib.licenses.mit; # mitx11
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})

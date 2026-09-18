From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages: enable OpenMP GPU offloading for clang and flang
Date: Fri, 18 Sep 2026 08:49:07 +0000
Message-ID: <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
In-Reply-To: <564489@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489/commits/2adb5a82e40f8bff69b81592c239aeff245b4d80
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.5.16 in VSCode 1.333.0

Add cudaSupport and rocmSupport flags to the LLVM packages scope.
When either is enabled, the OpenMP runtime (and the separate offload
runtime for LLVM 19+) is built with GPU device support:

  - CUDA: builds the NVPTX libomptarget plugin using cuda_nvcc,
    cuda_cudart, and cccl; targets are derived from
    cudaPackages.flags.cudaCapabilities
  - ROCm: builds the AMDGPU plugin using rocm-runtime and
    rocm-device-libs; targets are derived from
    rocmPackages.clr.gpuTargets

The clang and flang cc-wrappers are extended with:
  - The openmp (and offload for LLVM 19+) runtime on the library
    search path via cc-ldflags
  - ld.lld on PATH via the setup-hook for the device linker step
    (clang-offload-packager and clang-linker-wrapper are found by
    clang relative to its own binary, no symlinks needed)
  - lld in extraTools

A clang resource-dir layout (symlinks, no wrapper script) is created
for the DeviceRTL build to work around the split outputs of
clang-unwrapped (binary in out, resource directory headers in lib).
The offload derivation uses a clang-based stdenv
(overrideCC stdenv buildLlvmPackages.clang) so the DeviceRTL's
LINKER_LANGUAGE CXX uses clang++ with full include paths.

The offload derivation (common/offload/default.nix) is added for
LLVM 19+, where libomptarget was split out of the openmp directory
into a separate top-level offload project.

Usage:

  llvmPackages_22.override { rocmSupport = true; }
  llvmPackages_22.override { cudaSupport = true; }

cudaSupport and rocmSupport are mutually exclusive.
---
 .../cc-wrapper/add-clang-cc-cflags-before.sh  |  24 +--
 .../compilers/llvm/common/default.nix         | 166 +++++++++++++++---
 .../compilers/llvm/common/offload/default.nix | 160 +++++++++++++++++
 .../compilers/llvm/common/openmp/default.nix  |  69 +++++++-
 4 files changed, 386 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/common/offload/default.nix

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index 3a6443b60a94..8c332dce1852 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -33,18 +33,18 @@ elif [[ $0 != *cpp ]]; then
 
     # Add machine flags.  Flang does not understand all C/C++ machine flags
     # (e.g. -mtls-dialect), so filter those out for the Fortran compiler.
-    if [ "@isFlang@" != 1 ]; then
-        for f in @machineFlags@; do
-            extraBefore+=("$f")
-        done
-    else
-        for f in @machineFlags@; do
-            case "$f" in
-                -mtls-dialect*) ;; # skip: C/C++ TLS descriptor flag, not supported by flang
-                *) extraBefore+=("$f") ;;
-            esac
-        done
-    fi
+    for f in @machineFlags@; do
+        case "$f" in
+            -mtls-dialect*)
+                if [ "@isFlang@" != 1 ]; then
+                    extraBefore+=("$f")
+                fi
+                ;;
+            *)
+                extraBefore+=("$f")
+                ;;
+        esac
+    done
 
     if [[ "@explicitAbiValue@" != "" ]]; then
         extraBefore+=(-mabi=@explicitAbiValue@)
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index af2e39dced09..a8afbea672c4 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -26,6 +26,8 @@
   cmakeMinimal,
   python3,
   python3Minimal,
+  cudaSupport ? false,
+  rocmSupport ? false,
   # Allows passthrough to packages via newScope. This makes it possible to
   # do `(llvmPackages.override { <someLlvmDependency> = bar; }).clang` and get
   # an llvmPackages whose packages are overridden in an internally consistent way.
@@ -157,6 +159,103 @@ makeScopeWithSplicing' {
           ln -s "${targetLlvmPackages.compiler-rt.out}/share" "$rsrc/share"
         '';
 
+      # Packages and build commands for OpenMP GPU offloading.  When
+      # cudaSupport or rocmSupport is enabled, the libomptarget runtime
+      # (built as part of the openmp derivation for LLVM 18, or the offload
+      # derivation for LLVM 19+) must be on the library and include search
+      # paths so that `clang -fopenmp -fopenmp-targets=nvptx64-nvidia-cuda`
+      # or `clang -fopenmp -fopenmp-targets=amdgcn-amd-amdhsa` (and the
+      # corresponding flang invocations) work out of the box.
+      #
+      # Note: we do NOT put the offload derivation in extraPackages because
+      # the cc-wrapper splices extraPackages to the target platform, which
+      # would create a separate (non-rocmSupport) offload derivation.
+      # Instead, we reference the host scope's offload path directly in
+      # extraBuildCommands via -L flags.
+      gpuOffloadSupport = cudaSupport || rocmSupport;
+
+      openmpExtraPackages = lib.optionals gpuOffloadSupport [
+        targetLlvmPackages.openmp
+      ];
+
+      openmpExtraNixSupport = lib.optionalAttrs gpuOffloadSupport {
+        cc-ldflags = [
+          "-L${targetLlvmPackages.openmp}/lib"
+        ]
+        ++ lib.optionals (lib.versionAtLeast metadata.release_version "19") [
+          "-L${self.offload}/lib"
+        ];
+
+        # Offload-specific cflags that are only relevant when the user
+        # compiles with -fopenmp-targets=.  These are written to a separate
+        # nix-support file (cc-offload-cflags) and conditionally injected by
+        # the cc-wrapper-hook created in openmpExtraBuildCommands, so they
+        # don't break basic (non-offloading) compilation:
+        #   - -Wl,--device-linker= is only understood by clang-linker-wrapper,
+        #     not by ld.bfd, and causes "unknown option" errors otherwise.
+        #   - --rocm-device-lib-path= generates unused-argument warnings when
+        #     not doing offloading.
+        cc-offload-cflags =
+          # The device linker (ld.lld) invoked by clang-linker-wrapper needs
+          # to find libompdevice in the per-triple subdirectory of the offload
+          # runtime.  cc-ldflags only affect the host linker, so we use
+          # -Wl,--device-linker= to forward -L paths to the device linker via
+          # the compiler driver.
+          lib.optionals (lib.versionAtLeast metadata.release_version "19" && rocmSupport) [
+            "-Wl,--device-linker=-L"
+            "-Wl,--device-linker=${self.offload}/lib/amdgcn-amd-amdhsa"
+          ]
+          ++ lib.optionals (lib.versionAtLeast metadata.release_version "19" && cudaSupport) [
+            "-Wl,--device-linker=-L"
+            "-Wl,--device-linker=${self.offload}/lib/nvptx64-nvidia-cuda"
+          ]
+          # Tell clang where to find the ROCm device library bitcode, so users
+          # don't need to pass --rocm-device-lib-path manually.
+          ++ lib.optional rocmSupport "--rocm-device-lib-path=${pkgs.rocmPackages.rocm-device-libs}/amdgcn/bitcode";
+      };
+
+      openmpExtraBuildCommands = lib.optionalString gpuOffloadSupport ''
+        # Make offload tools available on PATH.  The cc-wrapper prepends
+        # $out/bin to PATH (cc-wrapper.sh), so symlinking the tools here
+        # makes them available during device compilation and linking.
+        # - ld.lld: device linker invoked by clang-linker-wrapper
+        # - clang-offload-packager: bundles device code into host objects
+        # - clang-linker-wrapper: orchestrates host+device linking (LLVM 19+)
+        #
+        # clang finds clang-offload-packager relative to its own binary.
+        # This works for the clang wrapper (binary in clang-unwrapped/bin/),
+        # but NOT for the flang wrapper (binary in flang-unwrapped/bin/),
+        # so we must symlink it here for flang to find it.
+        ln -s ${self.lld}/bin/ld.lld $out/bin/ld.lld
+        ln -s ${self.clang-unwrapped}/bin/clang-offload-packager $out/bin/clang-offload-packager
+        ${lib.optionalString (lib.versionAtLeast metadata.release_version "19") ''
+          ln -s ${self.clang-unwrapped}/bin/clang-linker-wrapper $out/bin/clang-linker-wrapper
+        ''}
+
+        # Create a cc-wrapper-hook that conditionally adds offload-specific
+        # cflags (cc-offload-cflags) only when -fopenmp-targets= is present
+        # in the command line.  The -Wl,--device-linker= and
+        # --rocm-device-lib-path= flags are only relevant during offloading;
+        # unconditionally injecting them breaks basic compilation with ld.bfd.
+        # Use a quoted heredoc and substitute @out@ with the store path.
+        cat > $out/nix-support/cc-wrapper-hook <<'HOOK'
+        for p in ''${params+"''${params[@]}"}; do
+            case "''$p" in
+                -fopenmp-targets*)
+                    if [ -f @out@/nix-support/cc-offload-cflags ]; then
+                        for flag in ''$(cat @out@/nix-support/cc-offload-cflags); do
+                            extraAfter+=("''$flag")
+                        done
+                    fi
+                    break
+                    ;;
+            esac
+        done
+        HOOK
+        substituteInPlace $out/nix-support/cc-wrapper-hook \
+          --replace '@out@' "$out"
+      '';
+
       bintoolsNoLibc' = if bootBintoolsNoLibc == null then self.bintoolsNoLibc else bootBintoolsNoLibc;
       bintools' = if bootBintools == null then self.bintools else bootBintools;
     in
@@ -221,15 +320,19 @@ makeScopeWithSplicing' {
         cc = self.clang-unwrapped;
         # libstdcxx is taken from gcc in an ad-hoc way in cc-wrapper.
         libcxx = null;
-        extraPackages = [ targetLlvmPackages.compiler-rt ];
-        extraBuildCommands = mkExtraBuildCommands cc;
+        extraPackages = [ targetLlvmPackages.compiler-rt ] ++ openmpExtraPackages;
+        extraTools = lib.optionals gpuOffloadSupport [ self.lld ];
+        extraBuildCommands = mkExtraBuildCommands cc + openmpExtraBuildCommands;
+        nixSupport = openmpExtraNixSupport;
       };
 
       libcxxClang = wrapCCWith rec {
         cc = self.clang-unwrapped;
         libcxx = targetLlvmPackages.libcxx;
-        extraPackages = [ targetLlvmPackages.compiler-rt ];
-        extraBuildCommands = mkExtraBuildCommands cc;
+        extraPackages = [ targetLlvmPackages.compiler-rt ] ++ openmpExtraPackages;
+        extraTools = lib.optionals gpuOffloadSupport [ self.lld ];
+        extraBuildCommands = mkExtraBuildCommands cc + openmpExtraBuildCommands;
+        nixSupport = openmpExtraNixSupport;
       };
 
       # Darwin uses the system libc++ by default. It is set up as its own clang definition so that `libcxxClang`
@@ -237,8 +340,10 @@ makeScopeWithSplicing' {
       systemLibcxxClang = wrapCCWith rec {
         cc = self.clang-unwrapped;
         libcxx = darwin.libcxx;
-        extraPackages = [ targetLlvmPackages.compiler-rt ];
-        extraBuildCommands = mkExtraBuildCommands cc;
+        extraPackages = [ targetLlvmPackages.compiler-rt ] ++ openmpExtraPackages;
+        extraTools = lib.optionals gpuOffloadSupport [ self.lld ];
+        extraBuildCommands = mkExtraBuildCommands cc + openmpExtraBuildCommands;
+        nixSupport = openmpExtraNixSupport;
       };
 
       lld = callPackage ./lld { };
@@ -464,12 +569,28 @@ makeScopeWithSplicing' {
         stdenv = overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
       };
 
-      openmp = callPackage ./openmp { };
+      openmp = callPackage ./openmp {
+        inherit cudaSupport rocmSupport;
+        inherit (pkgs) cudaPackages rocmPackages;
+      };
 
       mlir = callPackage ./mlir { };
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
       bolt = callPackage ./bolt { };
+
+      # The offload project (libomptarget) was split out of the openmp
+      # directory starting with LLVM 19.  For LLVM 18 it is still built
+      # as part of the openmp derivation.  When GPU offloading is enabled,
+      # the DeviceRTL linking step requires clang as the CXX compiler
+      # (it passes --target= and -fuse-ld=lld which g++ doesn't understand),
+      # so we use a clang-based stdenv from buildLlvmPackages.
+      offload = callPackage ./offload {
+        inherit cudaSupport rocmSupport;
+        inherit (pkgs) cudaPackages rocmPackages;
+        stdenv = if cudaSupport || rocmSupport then overrideCC stdenv buildLlvmPackages.clang else stdenv;
+        clang-unwrapped = buildLlvmPackages.clang-unwrapped;
+      };
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") (
       let
@@ -513,19 +634,24 @@ makeScopeWithSplicing' {
             wrapped = wrapCCWith rec {
               cc = flangUnwrapped;
               bintools = bintools';
-              extraPackages = [ targetLlvmPackages.flang-rt ];
-              extraBuildCommands = mkExtraBuildCommands0 cc + ''
-                # triplet however is not used in darwin
-                PLATFORM_DIR="${if stdenv.targetPlatform.isDarwin then "darwin" else stdenv.targetPlatform.config}"
-                RT_LIB_PATH="${targetLlvmPackages.flang-rt}/lib/clang/${clangVersion}/lib/$PLATFORM_DIR"
-                if [ -d "$RT_LIB_PATH" ]; then
-                  ln -s "$RT_LIB_PATH" "$rsrc"/lib
-                  echo "-L$rsrc/lib" >> $out/nix-support/cc-ldflags
-                else
-                  ln -s "${targetLlvmPackages.flang-rt}/lib" "$rsrc"/lib
-                  echo "-L$rsrc/lib" >> $out/nix-support/cc-ldflags
-                fi
-              '';
+              extraPackages = [ targetLlvmPackages.flang-rt ] ++ openmpExtraPackages;
+              extraTools = lib.optionals gpuOffloadSupport [ self.lld ];
+              extraBuildCommands =
+                mkExtraBuildCommands0 cc
+                + ''
+                  # triplet however is not used in darwin
+                  PLATFORM_DIR="${if stdenv.targetPlatform.isDarwin then "darwin" else stdenv.targetPlatform.config}"
+                  RT_LIB_PATH="${targetLlvmPackages.flang-rt}/lib/clang/${clangVersion}/lib/$PLATFORM_DIR"
+                  if [ -d "$RT_LIB_PATH" ]; then
+                    ln -s "$RT_LIB_PATH" "$rsrc"/lib
+                    echo "-L$rsrc/lib" >> $out/nix-support/cc-ldflags
+                  else
+                    ln -s "${targetLlvmPackages.flang-rt}/lib" "$rsrc"/lib
+                    echo "-L$rsrc/lib" >> $out/nix-support/cc-ldflags
+                  fi
+                ''
+                + openmpExtraBuildCommands;
+              nixSupport = openmpExtraNixSupport;
             };
             tests = callPackage ./flang/tests.nix {
               flang = wrapped;
diff --git a/pkgs/development/compilers/llvm/common/offload/default.nix b/pkgs/development/compilers/llvm/common/offload/default.nix
new file mode 100644
index 000000000000..37494d8f4d9d
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/offload/default.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  llvm_meta,
+  release_version,
+  monorepoSrc,
+  runCommand,
+  cmake,
+  ninja,
+  llvm,
+  lit,
+  clang-unwrapped,
+  lld,
+  python3,
+  version,
+  openmp,
+  cudaSupport ? false,
+  cudaPackages,
+  rocmSupport ? false,
+  rocmPackages,
+}:
+
+assert lib.assertMsg (
+  !(cudaSupport && rocmSupport)
+) "cudaSupport and rocmSupport are mutually exclusive";
+
+# The offload project (libomptarget) was split out of the openmp directory
+# starting with LLVM 19.  For LLVM 18 it is still built as part of openmp.
+assert lib.assertMsg (lib.versionAtLeast release_version "19")
+  "offload package is only available for LLVM 19+; use openmp for LLVM 18";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "offload";
+  inherit version;
+
+  src =
+    runCommand "${finalAttrs.pname}-src-${finalAttrs.version}"
+      {
+        inherit (monorepoSrc) passthru;
+      }
+      ''
+        mkdir -p "$out"
+        cp -r ${monorepoSrc}/cmake "$out"
+        cp -r ${monorepoSrc}/offload "$out"
+        cp -r ${monorepoSrc}/openmp "$out"
+        cp -r ${monorepoSrc}/libc "$out"
+        cp -r ${monorepoSrc}/third-party "$out"
+        cp -r ${monorepoSrc}/runtimes "$out"
+      '';
+
+  sourceRoot = "${finalAttrs.src.name}/offload";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    ninja
+    lit
+  ]
+  ++ lib.optionals (cudaSupport || rocmSupport) [
+    lld
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.rocm-device-libs
+  ];
+
+  buildInputs = [
+    llvm
+    openmp
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.cccl
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.rocm-runtime
+    rocmPackages.rocm-device-libs
+  ];
+
+  # Prevent setupCudaHook from overriding the host compiler — the
+  # libomptarget build uses clang (via CLANG_TOOL) for device code, not nvcc.
+  dontSetupCUDAToolkitCompilers = cudaSupport;
+
+  # When GPU offloading is enabled, the DeviceRTL build invokes clang
+  # directly via the CLANG_TOOL cmake variable to compile device-side
+  # bitcode.  For LLVM 19+, clang's resource directory headers (stdint.h,
+  # stddef.h, etc.) live in the lib output, separate from the binary in
+  # the out output.  clang searches for its resource directory relative
+  # to the binary at <bindir>/../lib/clang/<version>/, which doesn't
+  # exist when the binary and headers are in different store paths.
+  #
+  # We create a directory where bin/clang and lib/clang/<version>/ coexist
+  # via symlinks, so clang finds its resource directory through the default
+  # relative path — no wrapper script needed.
+  clangForOffload =
+    if cudaSupport || rocmSupport then
+      runCommand "clang-with-resource-dir" { } ''
+        mkdir -p $out/bin $out/lib/clang/${lib.versions.major version}
+        ln -s ${clang-unwrapped}/bin/clang $out/bin/clang
+        ln -s ${lib.getLib clang-unwrapped}/lib/clang/${lib.versions.major version}/include \
+          $out/lib/clang/${lib.versions.major version}/include
+      ''
+    else
+      clang-unwrapped;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CLANG_TOOL" "${finalAttrs.finalPackage.clangForOffload}/bin/clang")
+    (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
+    (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
+    (lib.cmakeFeature "PACKAGER_TOOL" "${clang-unwrapped}/bin/clang-offload-packager")
+    (lib.cmakeFeature "LIBOMP_INCLUDE_DIR" "${openmp.dev}/include")
+    (lib.cmakeFeature "LIBOMP_LIBRARY_DIR" "${lib.getLib openmp}/lib")
+    (lib.cmakeBool "OFFLOAD_INCLUDE_TESTS" false)
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "LIBOMPTARGET_DEVICE_ARCHITECTURES" (
+      lib.concatStringsSep ";" (
+        map (cap: "sm_" + lib.replaceStrings [ "." ] [ "" ] cap) cudaPackages.flags.cudaCapabilities
+      )
+    ))
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+  ]
+  ++ lib.optionals rocmSupport [
+    (lib.cmakeFeature "LIBOMPTARGET_DEVICE_ARCHITECTURES" (
+      lib.concatStringsSep ";" rocmPackages.clr.gpuTargets
+    ))
+    (lib.cmakeFeature "DEVICELIBS_ROOT" "${rocmPackages.rocm-device-libs}/amdgcn/bitcode")
+  ];
+
+  doCheck = false;
+
+  checkTarget = "check-offload";
+
+  meta = llvm_meta // {
+    homepage = "https://openmp.llvm.org/";
+    description = "LLVM OpenMP offloading runtime (libomptarget)";
+    longDescription = ''
+      The offload subproject of LLVM contains the libomptarget runtime library
+      that supports OpenMP target offloading to devices such as NVIDIA CUDA
+      (NVPTX) and AMD (AMDGPU) GPUs.
+    ''
+    + lib.optionalString cudaSupport ''
+      This build includes GPU offloading support for NVIDIA CUDA (NVPTX).
+    ''
+    + lib.optionalString rocmSupport ''
+      This build includes GPU offloading support for AMD (AMDGPU).
+    '';
+    license = with lib.licenses; [
+      mit
+      ncsa
+    ];
+  };
+})
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 2601e294fccf..6749d70e89bd 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -20,9 +20,16 @@
   ompdGdbSupport ? ompdSupport,
   getVersionFile,
   checkPhaseThreadLimitHook,
+  cudaSupport ? false,
+  cudaPackages,
+  rocmSupport ? false,
+  rocmPackages,
 }:
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
+assert lib.assertMsg (
+  !(cudaSupport && rocmSupport)
+) "cudaSupport and rocmSupport are mutually exclusive";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmp";
@@ -64,6 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     lit
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.rocm-device-libs
   ];
 
   propagatedNativeBuildInputs = [
@@ -75,20 +88,68 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (ompdSupport && ompdGdbSupport) [
     python3
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.cccl
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.rocm-runtime
+    rocmPackages.rocm-device-libs
   ];
 
   strictDeps = true;
 
+  # Prevent setupCudaHook from overriding the host compiler — the
+  # libomptarget build uses clang (via CLANG_TOOL) for device code, not nvcc.
+  dontSetupCUDAToolkitCompilers = cudaSupport;
+
+  # When GPU offloading is enabled, the DeviceRTL build invokes clang
+  # directly via the CLANG_TOOL cmake variable to compile device-side
+  # bitcode.  For LLVM 19+, clang's resource directory headers (stdint.h,
+  # stddef.h, etc.) live in the lib output, separate from the binary in
+  # the out output.  clang searches for its resource directory relative
+  # to the binary at <bindir>/../lib/clang/<version>/, which doesn't
+  # exist when the binary and headers are in different store paths.
+  #
+  # We create a directory where bin/clang and lib/clang/<version>/ coexist
+  # via symlinks, so clang finds its resource directory through the default
+  # relative path — no wrapper script needed.
+  clangForOffload =
+    if cudaSupport || rocmSupport then
+      runCommand "clang-with-resource-dir" { } ''
+        mkdir -p $out/bin $out/lib/clang/${lib.versions.major version}
+        ln -s ${clang-unwrapped}/bin/clang $out/bin/clang
+        ln -s ${lib.getLib clang-unwrapped}/lib/clang/${lib.versions.major version}/include \
+          $out/lib/clang/${lib.versions.major version}/include
+      ''
+    else
+      clang-unwrapped;
+
   cmakeFlags = [
     (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (
       !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries
     ))
     (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
     (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
-    (lib.cmakeFeature "CLANG_TOOL" "${clang-unwrapped}/bin/clang")
+    (lib.cmakeFeature "CLANG_TOOL" "${finalAttrs.finalPackage.clangForOffload}/bin/clang")
     (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
     (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
   ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "LIBOMPTARGET_DEVICE_ARCHITECTURES" (
+      lib.concatStringsSep ";" (
+        map (cap: "sm_" + lib.replaceStrings [ "." ] [ "" ] cap) cudaPackages.flags.cudaCapabilities
+      )
+    ))
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+  ]
+  ++ lib.optionals rocmSupport [
+    (lib.cmakeFeature "LIBOMPTARGET_DEVICE_ARCHITECTURES" (
+      lib.concatStringsSep ";" rocmPackages.clr.gpuTargets
+    ))
+    (lib.cmakeFeature "DEVICELIBS_ROOT" "${rocmPackages.rocm-device-libs}/amdgcn/bitcode")
+  ]
   ++ devExtraCmakeFlags;
 
   doCheck = false;
@@ -110,6 +171,12 @@ stdenv.mkDerivation (finalAttrs: {
       Contains the code for the runtime library against which code compiled by
       "clang -fopenmp" must be linked before it can run and the library that
       supports offload to target devices.
+    ''
+    + lib.optionalString cudaSupport ''
+      This build includes GPU offloading support for NVIDIA CUDA (NVPTX).
+    ''
+    + lib.optionalString rocmSupport ''
+      This build includes GPU offloading support for AMD (AMDGPU).
     '';
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":

From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages: account for dlopen'd runtime dependencies
Date: Wed, 05 Aug 2026 00:22:05 +0000
Message-ID: <549346.patch.67e5bee8a6a4@nixpkgs.nixlore.dev>
In-Reply-To: <549346@nixpkgs.nixlore.dev>
References: <549346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549346/commits/67e5bee8a6a41153ad5ede5eb54d533eeab978a0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook only resolves DT_NEEDED entries, so a library reached
only through dlopen never lands in any RUNPATH -- listing its provider
in buildInputs contributes nothing. Several components dlopen by bare
soname and so silently lose those libraries at runtime.

Add the missing paths with appendRunpaths for the redists, and an
explicit postFixup for the two source builds, which do not go through
buildRedist:

- cudnn, libcublas, libcufft, libcusparse, libcusparse_lt: NVRTC and
  nvJitLink, dlopen'd to compile kernels at runtime. libcublas gained
  the dlopen in 12.8 and libcusparse_lt in 0.8, so both are
  version-gated. libcusparse's libnvJitLink moved from DT_NEEDED to
  dlopen at 12.7.3.1; the entry is left unconditional because it is a
  no-op before that.
- libcufile: libudev, libmount, liburcu and libnuma.
- nccl, libnvshmem: libibverbs, libmlx5 and libgdrapi. NCCL builds
  with RDMA_CORE=0 and MLX5DV=0, so none of these are DT_NEEDED;
  without this NCCL logs at INFO and silently falls back to the socket
  transport. Both also gain autoAddDriverRunpath, which nothing was
  supplying -- libnccl dlopens libnvidia-ml.so.1, and the statically
  linked CUDA runtime dlopens libcuda.so.1.

Also:

- cuda_cupti: ship the static archives as their own output on
  linux-sbsa, where they were previously left in the propagated lib
  output. Gate on hostRedistSystem, since linux-aarch64 ships no
  archives at all and declaring an empty output fails the build.
- libcuobjclient: declare rdma-core, which had been resolved only by
  accident through libcufile's runpath.
- libcusolver: note the vendored METIS in meta.license.

Verified across cudaPackages_12_6 through _13_3 on linux-x86_64 and
linux-sbsa, and on linux-aarch64 for the CUDA 12 releases where that
redist system exists. nccl is unavailable on linux-aarch64, since
pre-Thor Jetsons are unsupported upstream, so libnvshmem builds there
with withNccl disabled.

Known and deliberately left alone: appendRunpaths is applied to every
ELF in every output, so it also writes into stubs outputs, where the
entries are inert. Nothing in-tree consumes the affected stubs
outputs.

Assisted-by: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../cuda-modules/packages/cuda_cupti.nix      | 12 ++-
 .../cuda-modules/packages/cudnn.nix           |  7 +-
 .../cuda-modules/packages/libcublas.nix       | 15 +++-
 .../cuda-modules/packages/libcufft.nix        | 17 +++-
 .../cuda-modules/packages/libcufile.nix       | 12 +++
 .../cuda-modules/packages/libcuobjclient.nix  |  4 +
 .../cuda-modules/packages/libcusolver.nix     |  5 ++
 .../cuda-modules/packages/libcusparse.nix     |  9 +++
 .../cuda-modules/packages/libcusparse_lt.nix  | 16 ++--
 .../cuda-modules/packages/libnvshmem.nix      | 77 +++++++++++++------
 .../cuda-modules/packages/nccl.nix            | 22 ++++++
 11 files changed, 159 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cupti.nix b/pkgs/development/cuda-modules/packages/cuda_cupti.nix
index 4a1eb1d19dac..74b30990774f 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cupti.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cupti.nix
@@ -3,7 +3,7 @@
   buildRedist,
   lib,
 }:
-buildRedist {
+buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_cupti";
 
@@ -14,7 +14,13 @@ buildRedist {
     "lib"
     "samples"
   ]
-  ++ lib.optionals (backendStdenv.hostNixSystem == "x86_64-linux") [ "static" ];
+  # NOTE: declaring an output with nothing to move into it is a build failure, and which redist
+  # systems ship static archives has changed over time: linux-x86_64 always has, linux-sbsa only
+  # since 12.6.37, and linux-aarch64 (Jetson) and linux-ppc64le never have.
+  ++ lib.optionals (
+    backendStdenv.hostRedistSystem == "linux-x86_64"
+    || (backendStdenv.hostRedistSystem == "linux-sbsa" && lib.versionAtLeast finalAttrs.version "12.6")
+  ) [ "static" ];
 
   allowFHSReferences = true;
 
@@ -27,4 +33,4 @@ buildRedist {
     homepage = "https://docs.nvidia.com/cupti";
     changelog = "https://docs.nvidia.com/cupti/release-notes/release-notes.html";
   };
-}
+})
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 594b94daa414..6ddcb109174e 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -45,8 +45,11 @@ buildRedist (
 
     # CuDNN depends on libnvrtc.so at runtime, as mentioned here in one small error description
     # https://docs.nvidia.com/deeplearning/cudnn/backend/latest/api/cudnn-graph-library.html
-    appendRunpaths = [
-      "${lib.getLib cuda_nvrtc}/lib"
+    # libcudnn_adv and libcudnn_engines_precompiled dlopen libcublasLt -- the soname lives in
+    # .rodata and is never DT_NEEDED, so the buildInputs entry above never reaches a runpath.
+    appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") [
+      cuda_nvrtc # libnvrtc.so.%s
+      libcublas # libcublasLt.so.%s
     ];
 
     # NOTE:
diff --git a/pkgs/development/cuda-modules/packages/libcublas.nix b/pkgs/development/cuda-modules/packages/libcublas.nix
index 0606bba7eb5d..1c774b529104 100644
--- a/pkgs/development/cuda-modules/packages/libcublas.nix
+++ b/pkgs/development/cuda-modules/packages/libcublas.nix
@@ -1,8 +1,17 @@
-{ buildRedist }:
-buildRedist {
+{
+  buildRedist,
+  cuda_nvrtc,
+  lib,
+}:
+buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "libcublas";
 
+  # libcublasLt dlopens NVRTC to compile kernels at runtime; absent before 12.8.
+  appendRunpaths = lib.optionals (lib.versionAtLeast finalAttrs.version "12.8") [
+    "${lib.getLib cuda_nvrtc}/lib" # libnvrtc.so.%s
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -19,4 +28,4 @@ buildRedist {
     '';
     homepage = "https://developer.nvidia.com/cublas";
   };
-}
+})
diff --git a/pkgs/development/cuda-modules/packages/libcufft.nix b/pkgs/development/cuda-modules/packages/libcufft.nix
index 7b7aa3611936..6850d27ba7e6 100644
--- a/pkgs/development/cuda-modules/packages/libcufft.nix
+++ b/pkgs/development/cuda-modules/packages/libcufft.nix
@@ -1,8 +1,23 @@
-{ buildRedist }:
+{
+  buildRedist,
+  cuda_nvrtc,
+  cudaAtLeast,
+  lib,
+  libnvjitlink,
+}:
 buildRedist {
   redistName = "cuda";
   pname = "libcufft";
 
+  # dlopen'd for LTO callbacks (cufftXtSetJITCallback, CUFFT_FORCE_LTO). Gated because libnvjitlink
+  # does not exist before CUDA 12.0, and 11.x libcufft references neither soname.
+  appendRunpaths = lib.optionals (cudaAtLeast "12.0") (
+    map (pkg: "${lib.getLib pkg}/lib") [
+      cuda_nvrtc # libnvrtc.so.%s
+      libnvjitlink # libnvJitLink.so.%s
+    ]
+  );
+
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/development/cuda-modules/packages/libcufile.nix b/pkgs/development/cuda-modules/packages/libcufile.nix
index c32a0d0478f1..a4959b1e629f 100644
--- a/pkgs/development/cuda-modules/packages/libcufile.nix
+++ b/pkgs/development/cuda-modules/packages/libcufile.nix
@@ -2,8 +2,11 @@
   buildRedist,
   cudaOlder,
   lib,
+  liburcu,
   numactl,
   rdma-core,
+  systemdLibs,
+  util-linux,
 }:
 buildRedist {
   redistName = "cuda";
@@ -25,6 +28,15 @@ buildRedist {
     rdma-core
   ];
 
+  # dlopen'd by libcufile.so, which is why the buildInputs above do not cover it. Note the
+  # unversioned sonames: the providing output must carry the .so symlink.
+  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") [
+    systemdLibs # libudev.so
+    util-linux # libmount.so
+    liburcu # liburcu-bp.so, liburcu-cds.so
+    numactl # libnuma.so.%s
+  ];
+
   # Before 11.7 libcufile depends on itself for some reason.
   autoPatchelfIgnoreMissingDeps = [
     "libcuda.so.1"
diff --git a/pkgs/development/cuda-modules/packages/libcuobjclient.nix b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
index e4e4655f8c36..660f88df7521 100644
--- a/pkgs/development/cuda-modules/packages/libcuobjclient.nix
+++ b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
@@ -2,6 +2,7 @@
   buildRedist,
   libcufile,
   numactl,
+  rdma-core,
 }:
 buildRedist {
   redistName = "cuda";
@@ -17,6 +18,9 @@ buildRedist {
   buildInputs = [
     libcufile
     numactl
+    # NOTE: DT_NEEDED, but until now resolved only because auto-patchelf harvests the runpath of
+    # libcufile's libcufile_rdma.so, which happens to point at rdma-core.
+    rdma-core # libibverbs.so.1, librdmacm.so.1, libmlx5.so.1
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/libcusolver.nix b/pkgs/development/cuda-modules/packages/libcusolver.nix
index 0ff5e26d7d52..d1f9c65197ac 100644
--- a/pkgs/development/cuda-modules/packages/libcusolver.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolver.nix
@@ -35,5 +35,10 @@ buildRedist {
       Optimization applications.
     '';
     homepage = "https://developer.nvidia.com/cusolver";
+    # The static output vendors METIS 5.1.0 (lib/libmetis_static.a).
+    license = [
+      lib.licenses.nvidiaCudaRedist
+      lib.licenses.asl20
+    ];
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/libcusparse.nix b/pkgs/development/cuda-modules/packages/libcusparse.nix
index 959cbf8d343b..1d4e69886120 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse.nix
@@ -17,6 +17,15 @@ buildRedist {
     "stubs"
   ];
 
+  # Through 12.6.3.3 libnvJitLink is DT_NEEDED and the buildInputs entry below covers it; from
+  # 12.7.3.1 it is dlopen'd instead, so it needs a runpath. Unconditional from 12.0 because the
+  # entry is a no-op on the releases which already resolve it. 12.7.x asks for the unversioned
+  # soname, so the providing output must carry the .so symlink. Gated like the buildInputs entry:
+  # libnvjitlink does not exist before CUDA 12.0, and libcusparse does not reference it there.
+  appendRunpaths = lib.optionals (cudaAtLeast "12.0") [
+    "${lib.getLib libnvjitlink}/lib" # libnvJitLink.so, libnvJitLink.so.%s
+  ];
+
   buildInputs =
     # Dependency from 12.0 and on
     lib.optionals (cudaAtLeast "12.0") [ libnvjitlink ];
diff --git a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
index 9b326baaa96a..f7a7c0704454 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
@@ -2,8 +2,8 @@
   _cuda,
   buildRedist,
   cuda_cudart,
+  cuda_nvrtc,
   lib,
-  libcublas,
 }:
 buildRedist (finalAttrs: {
   redistName = "cusparselt";
@@ -17,11 +17,15 @@ buildRedist (finalAttrs: {
     "static"
   ];
 
-  buildInputs = [
-    (lib.getLib libcublas)
-  ]
-  # For some reason, the 1.4.x release of cusparselt requires the cudart library.
-  ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (lib.getLib cuda_cudart) ];
+  # libcusparseLt dlopens NVRTC (the CASK kernel compiler) from 0.8.
+  appendRunpaths = lib.optionals (lib.versionAtLeast finalAttrs.version "0.8") [
+    "${lib.getLib cuda_nvrtc}/lib" # libnvrtc.so.%s
+  ];
+
+  # NOTE: libcusparseLt does not reference libcublas at all, so it is deliberately not an input.
+  buildInputs =
+    # For some reason, the 1.4.x release of cusparselt requires the cudart library.
+    lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (lib.getLib cuda_cudart) ];
 
   meta = {
     description = "High-performance CUDA library dedicated to general matrix-matrix operations in which at least one operand is a structured sparse matrix with 50% sparsity ratio";
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index abee35efd575..682b7817dbdf 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -1,5 +1,6 @@
 {
   _cuda,
+  autoAddDriverRunpath,
   backendStdenv,
   buildPackages,
   cmake,
@@ -21,6 +22,7 @@
   mpi,
   nccl,
   ninja,
+  patchelf,
   pmix,
   python3Packages,
   rdma-core,
@@ -48,7 +50,9 @@ let
     getLib
     licenses
     maintainers
+    makeLibraryPath
     optional
+    optionalString
     optionals
     teams
     ;
@@ -72,9 +76,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" ];
 
   nativeBuildInputs = [
+    # libnvshmem_host dlopens libcuda.so.1 and libnvidia-ml.so.1 by bare soname
+    # (src/host/init/{cudawrap,nvmlwrap}.cpp).
+    autoAddDriverRunpath
     cuda_nvcc
     cmake
     ninja
+    patchelf
 
     # NOTE: Python is required even if not building nvshmem4py:
     # https://github.com/NVIDIA/nvshmem/blob/131da55f643ac87c810ba0bc51d359258bf433a1/CMakeLists.txt#L173
@@ -189,28 +197,53 @@ backendStdenv.mkDerivation (finalAttrs: {
     mv -v "$out"/{changelog,git_commit.txt,License.txt,version.txt} "$out/share/"
   '';
 
-  # cmake_config/NVSHMEMEnv.cmake:156 bakes every -D*_HOME we pass into NVSHMEM_BUILD_VARS, a
-  # diagnostic banner that nvshmem-info and init.cu only print. Nix still counts the store paths, so
-  # build-only inputs become runtime dependencies -- and the banner is substituted into an installed
-  # header, so consumers inherit them too. Only the dev outputs and nvcc are stripped: gdrcopy and
-  # mpi appear in the same string but are genuine runtime dependencies. No disallowedRequisites
-  # guard here, unlike nccl and gdrcopy, because ucx and openmpi pull nvcc in on their own.
-  postFixup = ''
-    nixLog "removing build-time references baked into NVSHMEM_BUILD_VARS"
-    remove-references-to ${
-      concatMapStringsSep " " (p: ''-t "${p}"'') (
-        [ (getBin cuda_nvcc) ]
-        ++ optional withNccl (getDev nccl)
-        ++ optional withUcx (getDev ucx)
-        ++ optional withLibfabric (getDev libfabric)
-        ++ optional withPmix (getDev pmix)
-      )
-    } \
-      "$out"/bin/nvshmem-info \
-      "$out"/lib/libnvshmem_host.so.*.* \
-      "$out"/include/non_abi/nvshmem_version.h \
-      "$out"/share/src/*/include/non_abi/nvshmem_version.h
-  '';
+  # These are all dlopen'd by bare soname, so buildInputs alone never reaches a RUNPATH. The contrast
+  # is visible within this package: ibgda links libmlx5.so.1 and so does pick up rdma-core, while
+  # ibrc -- the default transport -- only dlopens libibverbs.so.1 and would get nothing.
+  postFixup =
+    # Skips entries already present, so ibgda does not end up with rdma-core twice.
+    ''
+      addMissing() {
+        local elf=$1 rp d
+        shift
+        rp=$(patchelf --print-rpath "$elf")
+        for d in "$@"; do [[ ":$rp:" == *":$d:"* ]] || rp=''${rp:+$rp:}$d; done
+        patchelf --set-rpath "$rp" "$elf"
+      }
+    ''
+    + ''
+      nixLog "adding dlopen'd transport libraries to the transport plugins' runpath"
+      for transport in "$out"/lib/nvshmem_transport_*.so.*.*; do
+        addMissing "$transport" ${makeLibraryPath ([ rdma-core ] ++ optional withGdrcopy gdrcopy)}
+      done
+    ''
+    # libnvshmem_host dlopens libnccl.so.2 for host-side collectives (src/host/coll/cpu_coll.cpp).
+    + optionalString withNccl ''
+      nixLog "adding nccl to libnvshmem_host's runpath"
+      addMissing "$out"/lib/libnvshmem_host.so.*.* "${getLib nccl}/lib"
+    ''
+    # cmake_config/NVSHMEMEnv.cmake:156 bakes every -D*_HOME we pass into NVSHMEM_BUILD_VARS, a
+    # diagnostic banner that nvshmem-info and init.cu only print. Nix still counts the store paths, so
+    # build-only inputs become runtime dependencies -- and the banner is substituted into an installed
+    # header, so consumers inherit them too. Only the dev outputs and nvcc are stripped: gdrcopy and
+    # mpi appear in the same string but are genuine runtime dependencies. No disallowedRequisites
+    # guard here, unlike nccl and gdrcopy, because ucx and openmpi pull nvcc in on their own.
+    + ''
+      nixLog "removing build-time references baked into NVSHMEM_BUILD_VARS"
+      remove-references-to ${
+        concatMapStringsSep " " (p: ''-t "${p}"'') (
+          [ (getBin cuda_nvcc) ]
+          ++ optional withNccl (getDev nccl)
+          ++ optional withUcx (getDev ucx)
+          ++ optional withLibfabric (getDev libfabric)
+          ++ optional withPmix (getDev pmix)
+        )
+      } \
+        "$out"/bin/nvshmem-info \
+        "$out"/lib/libnvshmem_host.so.*.* \
+        "$out"/include/non_abi/nvshmem_version.h \
+        "$out"/share/src/*/include/non_abi/nvshmem_version.h
+    '';
 
   doCheck = false;
 
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 7a3979c05dc0..849ebff60cfb 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -1,5 +1,6 @@
 {
   _cuda,
+  autoAddDriverRunpath,
   backendStdenv,
   cccl,
   cuda_cudart,
@@ -8,12 +9,18 @@
   cudaNamePrefix,
   fetchFromGitHub,
   flags,
+  gdrcopy,
   lib,
+  patchelf,
   python3,
+  rdma-core,
   removeReferencesTo,
   which,
   # passthru.updateScript
   gitUpdater,
+
+  withGdrcopy ? true,
+  withRdmaCore ? true,
 }:
 let
   inherit (_cuda.lib) _mkMetaBadPlatforms;
@@ -27,6 +34,8 @@ let
     getLib
     licenses
     maintainers
+    makeLibraryPath
+    optional
     optionalString
     teams
     versionAtLeast
@@ -74,7 +83,11 @@ backendStdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    # libnccl dlopens libnvidia-ml.so.1 (src/os/linux.cc), and the statically linked CUDA runtime
+    # (src/Makefile: CUDARTLIB ?= cudart_static) dlopens libcuda.so.1, both by bare soname.
+    autoAddDriverRunpath
     cuda_nvcc
+    patchelf
     python3
     removeReferencesTo
     which
@@ -137,6 +150,15 @@ backendStdenv.mkDerivation (finalAttrs: {
     remove-references-to -t "${lib.getBin cuda_nvcc}" \
       ''${!outputLib}/lib/libnccl.so.* \
       ''${!outputStatic}/lib/*.a
+  ''
+  # makefiles/common.mk sets RDMA_CORE=0 and MLX5DV=0, so libibverbs/libmlx5/libgdrapi are dlopen'd
+  # rather than DT_NEEDED and buildInputs would not reach the runpath. Losing them is quiet: NCCL
+  # logs at INFO and falls back to the socket transport.
+  + optionalString (withRdmaCore || withGdrcopy) ''
+    nixLog "adding dlopen'd transport libraries to libnccl's runpath"
+    patchelf --add-rpath "${
+      makeLibraryPath (optional withRdmaCore rdma-core ++ optional withGdrcopy gdrcopy)
+    }" "''${!outputLib:?}"/lib/libnccl.so.*.*
   '';
 
   # C.f. remove-references-to above. Ensure *all* references to cuda_nvcc are removed

From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages: stop leaking build-time paths into runtime closures
Date: Wed, 05 Aug 2026 00:22:04 +0000
Message-ID: <549346.patch.d7b4eb14e9ac@nixpkgs.nixlore.dev>
In-Reply-To: <549346@nixpkgs.nixlore.dev>
References: <549346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549346/commits/d7b4eb14e9ac6528ba908e8dcda15aaa3aebbed3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build systems bake absolute paths into installed artifacts: nvcc
records its own location in the linker command lines it embeds, and
CMake freezes whatever it resolved at configure time into exported
targets. Nix counts any store hash as a reference, so a compiler that
is only ever a nativeBuildInput ends up a runtime dependency.

- gdrcopy: gdrcopy_pplat is the only test built with relocatable
  device code, and nvlink embeds its command line, naming both
  cuda_nvcc and the cudart that supplied cudadevrt. Neither is needed
  at runtime: no binary here has libcudart in DT_NEEDED, and
  libcuda.so.1 comes from the driver. CUDA 13 only; on 13.3 the
  closure drops from 688,439,736 to 61,081,560 bytes, and all seven
  releases now have identical reference sets.

- cudnn-frontend: upstream passes CUDAToolkit_INCLUDE_DIRS to
  target_include_directories as a bare absolute path and never
  forwards the dependency, so consumers inherit a build-machine path
  instead of resolving the toolkit themselves. Confine the path to the
  build and export the dependency, so find_package(CUDAToolkit) runs
  in the consumer's environment. Closure drops from 1,360,621,552 to
  171,758,136 bytes. This is load-bearing rather than cosmetic: on
  CUDA 12 crt/ ships in cuda_nvcc and cuda_runtime_api.h includes it,
  so a consumer using only find_package(cudnn_frontend) previously
  relied on that exported path to compile at all.

- libnvshmem: NVSHMEMEnv.cmake bakes every -D*_HOME into
  NVSHMEM_BUILD_VARS, a diagnostic banner that nvshmem-info and
  init.cu only ever print, and substitutes it into an installed header
  so consumers inherit it too. Strip the dev outputs and nvcc; gdrcopy
  and mpi appear in the same string but are genuine runtime
  dependencies. References drop from 16 to 12.

gdrcopy also gains a disallowedRequisites guard so the leak cannot
return unnoticed. libnvshmem deliberately does not: ucx and openmpi
pull nvcc into its closure independently of the banner, so the guard
would fail for reasons unrelated to this change.

Assisted-by: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../packages/cudnn-frontend/package.nix       | 28 +++++++++++++++++++
 .../cuda-modules/packages/gdrcopy.nix         | 19 +++++++++++++
 .../cuda-modules/packages/libnvshmem.nix      | 26 +++++++++++++++++
 3 files changed, 73 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index b6acd3a2eff5..0873967727c8 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -21,8 +21,11 @@ let
   inherit (lib.lists) optionals;
   inherit (lib.strings)
     cmakeBool
+    escapeShellArg
     optionalString
     ;
+  compileFeatures = "target_compile_features(cudnn_frontend INTERFACE cxx_std_17)";
+  linkCudart = "target_link_libraries(cudnn_frontend INTERFACE CUDA::cudart)";
 in
 backendStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
@@ -50,6 +53,31 @@ backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         '#include "cudnn_frontend/thirdparty/nlohmann/json.hpp"' \
         '#include <nlohmann/json.hpp>'
+  ''
+  # Upstream resolves CUDAToolkit at configure time and freezes the result into the exported target
+  # as a bare absolute path, while its config file never forwards the dependency. Consumers then
+  # inherit a build-machine path -- under Nixpkgs, cuda_nvcc's include, a nativeBuildInput -- instead
+  # of resolving the toolkit themselves. Confine the path to the build and export the dependency, so
+  # consumers re-run find_package(CUDAToolkit) in their own environment. This matters beyond the
+  # closure: on CUDA 12 crt/ lives in cuda_nvcc, and cuda_runtime_api.h includes it, so consumers
+  # that do not otherwise pull in the toolkit would fail to compile.
+  # NOTE: the multi-line replacements are built as Nix strings with explicit newlines, so the
+  # formatter cannot reindent them into the substitution.
+  + ''
+    nixLog "patching $PWD/CMakeLists.txt to export CUDAToolkit as a dependency rather than a path"
+    substituteInPlace ./CMakeLists.txt \
+      --replace-fail \
+        '    ''${CUDAToolkit_INCLUDE_DIRS}' \
+        '    $<BUILD_INTERFACE:''${CUDAToolkit_INCLUDE_DIRS}>' \
+      --replace-fail \
+        ${escapeShellArg compileFeatures} \
+        ${escapeShellArg "${linkCudart}\n${compileFeatures}"}
+
+    nixLog "patching $PWD/cudnn_frontend-config.cmake.in to forward the CUDAToolkit dependency"
+    substituteInPlace ./cudnn_frontend-config.cmake.in \
+      --replace-fail \
+        '@PACKAGE_INIT@' \
+        ${escapeShellArg "@PACKAGE_INIT@\n\ninclude(CMakeFindDependencyMacro)\nfind_dependency(CUDAToolkit)"}
   '';
 
   # TODO: As a header-only library, we should make sure we have an `include` directory or similar which is not a
diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
index 1aeadb2ee6d5..c6f2e86b06da 100644
--- a/pkgs/development/cuda-modules/packages/gdrcopy.nix
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   flags,
   lib,
+  removeReferencesTo,
   # passthru.updateScript
   gitUpdater,
 }:
@@ -35,6 +36,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cuda_nvcc
+    removeReferencesTo
   ];
 
   postPatch = ''
@@ -86,6 +88,23 @@ backendStdenv.mkDerivation (finalAttrs: {
     "exes"
   ];
 
+  # Since CUDA 13, gdrcopy_pplat -- the only test built with relocatable device code -- embeds the
+  # nvlink command line, naming the store paths of both nvcc and the cudart supplying cudadevrt.
+  # Neither is needed at runtime: no binary here has libcudart in DT_NEEDED, and libcuda.so.1 comes
+  # from the driver. Same leak as nccl's; see https://github.com/NixOS/nixpkgs/pull/457803
+  postFixup = ''
+    remove-references-to \
+      -t "${lib.getBin cuda_nvcc}" \
+      -t "${lib.getLib cuda_cudart}" \
+      "$out"/bin/*
+  '';
+
+  # C.f. remove-references-to above. Ensure *all* such references are removed.
+  disallowedRequisites = [
+    (lib.getBin cuda_nvcc)
+    (lib.getLib cuda_cudart)
+  ];
+
   # Tests require gdrdrv be installed (don't know how to communicate dependency on the driver).
   doCheck = false;
 
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 88aef3aee66b..abee35efd575 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -24,6 +24,7 @@
   pmix,
   python3Packages,
   rdma-core,
+  removeReferencesTo,
   ucx,
   # passthru.updateScript
   gitUpdater,
@@ -40,6 +41,7 @@ let
   inherit (lib)
     cmakeBool
     cmakeFeature
+    concatMapStringsSep
     getBin
     getDev
     getExe
@@ -77,6 +79,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     # NOTE: Python is required even if not building nvshmem4py:
     # https://github.com/NVIDIA/nvshmem/blob/131da55f643ac87c810ba0bc51d359258bf433a1/CMakeLists.txt#L173
     python3Packages.python
+    removeReferencesTo
   ]
   ++ optionals withMpi [
     # NOTE: mpi is in nativeBuildInputs because it contains compilers and is only discoverable by CMake
@@ -186,6 +189,29 @@ backendStdenv.mkDerivation (finalAttrs: {
     mv -v "$out"/{changelog,git_commit.txt,License.txt,version.txt} "$out/share/"
   '';
 
+  # cmake_config/NVSHMEMEnv.cmake:156 bakes every -D*_HOME we pass into NVSHMEM_BUILD_VARS, a
+  # diagnostic banner that nvshmem-info and init.cu only print. Nix still counts the store paths, so
+  # build-only inputs become runtime dependencies -- and the banner is substituted into an installed
+  # header, so consumers inherit them too. Only the dev outputs and nvcc are stripped: gdrcopy and
+  # mpi appear in the same string but are genuine runtime dependencies. No disallowedRequisites
+  # guard here, unlike nccl and gdrcopy, because ucx and openmpi pull nvcc in on their own.
+  postFixup = ''
+    nixLog "removing build-time references baked into NVSHMEM_BUILD_VARS"
+    remove-references-to ${
+      concatMapStringsSep " " (p: ''-t "${p}"'') (
+        [ (getBin cuda_nvcc) ]
+        ++ optional withNccl (getDev nccl)
+        ++ optional withUcx (getDev ucx)
+        ++ optional withLibfabric (getDev libfabric)
+        ++ optional withPmix (getDev pmix)
+      )
+    } \
+      "$out"/bin/nvshmem-info \
+      "$out"/lib/libnvshmem_host.so.*.* \
+      "$out"/include/non_abi/nvshmem_version.h \
+      "$out"/share/src/*/include/non_abi/nvshmem_version.h
+  '';
+
   doCheck = false;
 
   passthru = {

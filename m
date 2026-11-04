From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.flashinfer-jit-cache: build providers in parallel
Date: Wed, 04 Nov 2026 23:26:30 +0000
Message-ID: <583378.patch.9cb81626870c@nixpkgs.nixlore.dev>
In-Reply-To: <583378@nixpkgs.nixlore.dev>
References: <583378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583378/commits/9cb81626870cccce0f06e75e4fab181578e54c4a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each `flashinfer-jit-cache-smXX` provider (the AOT-compiled kernels for one CUDA architecture) was
built in a loop inside a single derivation, which takes very long and rebuilds everything when one
architecture fails or changes.

Build each provider in its own derivation (provider.nix), exposed as `passthru.providers`, installed
in its own store path. `flashinfer-jit-cache` now only builds the shim and links the providers into
its output, so that they remain separate store paths instead of being copied into the shim's.
---
 .../flashinfer-jit-cache/default.nix          | 179 ++++++++----------
 .../flashinfer-jit-cache/provider.nix         | 135 +++++++++++++
 2 files changed, 210 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/development/python-modules/flashinfer-jit-cache/provider.nix

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index 469121c5dd22..e4fcd9927c79 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -1,20 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  build,
+  callPackage,
+  python,
+  lndir,
 
   # build-system
-  apache-tvm-ffi,
-  numpy,
-  nvidia-ml-py,
-  packaging,
-  requests,
   setuptools,
   torch,
-  tqdm,
 
-  # nativeBuildInputs
-  ninja,
   cudaPackages,
 
   # dependencies
@@ -28,12 +22,7 @@
   cudaCapabilities ? torch.cudaCapabilities,
 }:
 
-buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
-  pname = "flashinfer-jit-cache";
-  # flashinfer requires the exact same version for the jit cache
-  inherit (flashinfer-python) version src;
-  pyproject = true;
-
+let
   # Same source as flashinfer-python: also apply its patches
   inherit (flashinfer-python) patches;
 
@@ -48,78 +37,53 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
           "if has_sm80 or has_sm90 or has_sm100 or has_sm103 or has_sm107 or has_sm110 or has_sm120 or has_sm121: jit_specs.append(gen_fp4_kv_dequantization_module())"
     '';
 
-  build-system = [
-    apache-tvm-ffi
-    numpy
-    nvidia-ml-py
-    packaging
-    requests
-    setuptools
-    torch
-    tqdm
-  ];
+  mkProviderForCap =
+    cudaCapability:
+    callPackage ./provider.nix {
+      inherit
+        cudaCapability
+        patches
+        postPatch
+        ;
+    };
+
+  # The `flashinfer-jit-cache` distribution is only a shim discovering the per-architecture
+  # providers (`flashinfer-jit-cache-smXX`) which contain the AOT-compiled kernels.
+  # Each provider is built in its own derivation, so that they build in parallel.
+  providers = lib.genAttrs cudaCapabilities mkProviderForCap;
+in
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
+  pname = "flashinfer-jit-cache";
+  # flashinfer requires the exact same version for the jit cache
+  inherit (flashinfer-python) version src;
+  pyproject = true;
 
-  nativeBuildInputs = [
-    build
-    ninja
-    (lib.getBin cudaPackages.cuda_nvcc)
-  ];
+  inherit
+    patches
+    postPatch
+    ;
 
-  buildInputs = with cudaPackages; [
-    cccl
-    cuda_cudart
-    libcublas
-    libcurand
+  build-system = [
+    setuptools
+    # wheel
   ];
 
   env = {
-    # The JIT compiler expects a regular CUDA toolkit layout (`bin/nvcc`, `include`, `lib64`)
-    CUDA_HOME = flashinfer-python.cudaHome;
     # Dependencies of the shim: one `flashinfer-jit-cache-smXX` provider per architecture
     FLASHINFER_JIT_CACHE_PROVIDER_ARCHS = lib.concatStringsSep " " cudaCapabilities;
-    # The trtllm-gen/DeepGEMM artifacts come from `flashinfer-cubin`: fail early if one is missing
-    # instead of retrying to download it in the sandbox
-    FLASHINFER_NO_DOWNLOAD = "1";
   };
-  # Exposed as a bash array (`__structuredAttrs`) to build one provider per architecture
-  inherit cudaCapabilities;
 
-  preBuild =
-    # Otherwise, fails at build time with:
-    #   PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
-    ''
-      export FLASHINFER_WORKSPACE_BASE=$(mktemp -d)
-    ''
-    # Otherwise, ninja uses all the available cores
-    + ''
-      export MAX_JOBS=$NIX_BUILD_CORES
-    ''
-    # The `flashinfer-jit-cache` distribution is only a shim discovering the per-architecture
-    # providers (`flashinfer-jit-cache-smXX`) which contain the AOT-compiled kernels.
-    # Build one provider wheel per architecture, all installed alongside the shim, as they share the
-    # `flashinfer_jit_cache` python package.
-    + ''
-      for arch in "''${cudaCapabilities[@]}"; do
-        nixLog "Building flashinfer-jit-cache provider for CUDA architecture $arch"
-
-        FLASHINFER_JIT_CACHE_PROVIDER_ARCH="$arch" \
-          pyproject-build --no-isolation --skip-dependency-check --wheel --outdir dist/ \
-          flashinfer-jit-cache-provider
-
-        # Do not leak build artifacts into the next provider
-        rm -rf \
-          flashinfer-jit-cache-provider/build \
-          flashinfer-jit-cache-provider/*.egg-info \
-          flashinfer-jit-cache-provider/flashinfer_jit_cache_provider/jit_cache \
-          flashinfer-jit-cache-provider/flashinfer_jit_cache_provider/manifest.json
-      done
-    '';
+  # Only the (pure metadata) shim is built here.
+  # The providers are linked into its output, so that they remain separate store paths.
+  # They are not declared as dependencies, as they install into the shim's own
+  # `flashinfer_jit_cache` package, which Python only looks up in a single directory.
+  nativeBuildInputs = [ lndir ];
 
-  pypaBuildFlags = [ "flashinfer-jit-cache" ];
+  postInstall = lib.concatMapStrings (provider: ''
+    lndir -silent ${provider}/${python.sitePackages} $out/${python.sitePackages}
+  '') (lib.attrValues providers);
 
-  # The AOT modules reference template instantiations that are never called (nor compiled).
-  # This only works with lazy binding, which `bindnow` (`-z now`) breaks: "undefined symbol".
-  hardeningDisable = [ "bindnow" ];
+  pypaBuildFlags = [ "flashinfer-jit-cache" ];
 
   dependencies = [
     # Provides the trtllm-gen/DeepGEMM artifacts (headers, checksums.txt and cubins), both when
@@ -128,7 +92,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     flashinfer-python
   ];
 
-  # The shim only depends on the providers, which are built (but not yet installed) alongside it
+  # The shim only depends on the providers, which are linked into its output
   dontCheckRuntimeDeps = true;
 
   pythonImportsCheck = [ "flashinfer_jit_cache" ];
@@ -143,33 +107,40 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     EOF
   '';
 
-  passthru.gpuCheck =
-    (cudaPackages.writeGpuTestPython
-      {
-        name = "flashinfer-jit-cache-smoke-test";
-        libraries = ps: [ ps.flashinfer-jit-cache ];
-        gpuCheckArgs.nativeBuildInputs = [
-          # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
-          writableTmpDirAsHomeHook
-        ];
-      }
-      # Run a kernel on the available GPU, from its provider, without falling back to JIT compilation
-      ''
-        import os
-        import runpy
-        import sys
-
-        os.environ["FLASHINFER_DISABLE_JIT"] = "1"
-
-        from flashinfer.jit import env
-
-        sys.argv = ["smoke-test", "--provider", env._cuda_architecture_for_device(0)]
-        runpy.run_path(
-            "${finalAttrs.src}/scripts/smoke_test_jit_cache_provider.py",
-            run_name="__main__",
-        )
-      ''
-    ).gpuCheck;
+  passthru =
+    let
+      gpuCheckTester =
+        cudaPackages.writeGpuTestPython
+          {
+            name = "flashinfer-jit-cache-smoke-test";
+            libraries = ps: [ ps.flashinfer-jit-cache ];
+            gpuCheckArgs.nativeBuildInputs = [
+              # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+              writableTmpDirAsHomeHook
+            ];
+          }
+          # Run a kernel on the available GPU, from its provider, without falling back to JIT compilation
+          ''
+            import os
+            import runpy
+            import sys
+
+            os.environ["FLASHINFER_DISABLE_JIT"] = "1"
+
+            from flashinfer.jit import env
+
+            sys.argv = ["smoke-test", "--provider", env._cuda_architecture_for_device(0)]
+            runpy.run_path(
+                "${finalAttrs.src}/scripts/smoke_test_jit_cache_provider.py",
+                run_name="__main__",
+            )
+          '';
+    in
+    {
+      inherit providers;
+
+      inherit (gpuCheckTester) gpuCheck;
+    };
 
   meta = {
     broken = !cudaSupport;
diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix b/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix
new file mode 100644
index 000000000000..94f6d570638d
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix
@@ -0,0 +1,135 @@
+# One `flashinfer-jit-cache-smXX` provider: the AOT-compiled kernels for a single CUDA architecture,
+# installed in its own store path. `flashinfer-jit-cache` links it into its output.
+# Building each provider in its own derivation lets them build in parallel.
+{
+  lib,
+  python,
+  cudaPackages,
+  torch,
+
+  # nativeBuildInputs
+  ninja,
+
+  # build-system
+  apache-tvm-ffi,
+  build,
+  installer,
+  numpy,
+  nvidia-ml-py,
+  packaging,
+  requests,
+  setuptools,
+  tqdm,
+
+  flashinfer-cubin,
+  flashinfer-python,
+
+  cudaCapability,
+  patches,
+  postPatch,
+}:
+let
+  providerTag = "sm" + lib.replaceStrings [ "." ] [ "" ] cudaCapability;
+
+  buildPython = python.withPackages (_: [
+    apache-tvm-ffi
+    build
+    installer
+    numpy
+    nvidia-ml-py
+    packaging
+    requests
+    setuptools
+    torch
+    tqdm
+
+    # The AOT build imports `flashinfer` from the source tree, which needs its dependencies
+    flashinfer-python
+    # Provides the trtllm-gen/DeepGEMM artifacts (headers, checksums.txt)
+    flashinfer-cubin
+  ]);
+in
+torch.stdenv.mkDerivation {
+  pname = "${python.libPrefix}-flashinfer-jit-cache-${providerTag}";
+  inherit (flashinfer-python)
+    version
+    src
+    ;
+  inherit
+    patches
+    postPatch
+    ;
+
+  nativeBuildInputs = [
+    buildPython
+    ninja
+    (lib.getBin cudaPackages.cuda_nvcc)
+  ];
+
+  buildInputs = with cudaPackages; [
+    cccl
+    cuda_cudart
+    libcublas
+    libcurand
+  ];
+
+  env = {
+    # The JIT compiler expects a regular CUDA toolkit layout (`bin/nvcc`, `include`, `lib64`)
+    CUDA_HOME = flashinfer-python.cudaHome;
+    FLASHINFER_JIT_CACHE_PROVIDER_ARCH = cudaCapability;
+
+    # The trtllm-gen/DeepGEMM artifacts come from `flashinfer-cubin`: fail early if one is missing
+    # instead of retrying to download it in the sandbox
+    FLASHINFER_NO_DOWNLOAD = "1";
+  };
+
+  # The AOT modules reference template instantiations that are never called (nor compiled).
+  # This only works with lazy binding, which `bindnow` (`-z now`) breaks: "undefined symbol".
+  hardeningDisable = [ "bindnow" ];
+
+  buildPhase = ''
+    runHook preBuild
+  ''
+  # Otherwise, fails at build time with:
+  #   PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+  + ''
+    export FLASHINFER_WORKSPACE_BASE=$(mktemp -d)
+  ''
+  # Otherwise, ninja uses all the available cores
+  + ''
+    export MAX_JOBS=$NIX_BUILD_CORES
+  ''
+  + ''
+    pyproject-build \
+      --no-isolation \
+      --skip-dependency-check \
+      --wheel \
+      --outdir dist/ \
+      flashinfer-jit-cache-provider
+  ''
+  + ''
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    python -m installer --prefix $out dist/*.whl
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit
+      cudaCapability
+      providerTag
+      ;
+  };
+
+  meta = {
+    broken = !torch.cudaSupport;
+    description = "Pre-compiled FlashInfer JIT cache for ${providerTag}";
+    homepage = "https://github.com/flashinfer-ai/flashinfer/tree/main/flashinfer-jit-cache-provider";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}

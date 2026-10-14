From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.mathdx: init at 26.06.1
Date: Wed, 14 Oct 2026 19:09:41 +0000
Message-ID: <574105.patch.2709eb98e45b@nixpkgs.nixlore.dev>
In-Reply-To: <574105@nixpkgs.nixlore.dev>
References: <574105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574105/commits/2709eb98e45b3a165df305fc46068bc39accac47
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MathDx bundles NVIDIA's device-side math libraries: cuBLASDx, cuFFTDx,
cuRANDDx, cuSolverDx, and nvCOMPDx.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../_cuda/db/bootstrap/redist.nix             |   1 +
 .../_cuda/manifests/cublasdx/README.md        |  18 ++
 .../manifests/cublasdx/redistrib_25.06.1.json |  15 ++
 .../manifests/cublasdx/redistrib_26.06.1.json |  15 ++
 .../cuda-modules/packages/mathdx.nix          | 182 ++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |   9 +
 6 files changed, 240 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_25.06.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
 create mode 100644 pkgs/development/cuda-modules/packages/mathdx.nix

diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
index 52e91f81c35c..da39b5721cb7 100644
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
@@ -9,6 +9,7 @@
     ```
   */
   redistNames = [
+    "cublasdx" # NOTE: MathDx; no manifests are published, so ours are made by hand
     "cublasmp"
     "cuda"
     "cudnn"
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
new file mode 100644
index 000000000000..e2d86c734640
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
@@ -0,0 +1,18 @@
+# cublasdx
+
+Link: <https://developer.nvidia.com/cublasdx-downloads>
+
+Requirements: <https://docs.nvidia.com/cuda/mathdx/release_notes.html>
+
+NVIDIA publishes MathDx (cuBLASDx, cuFFTDx, cuRANDDx, cuSolverDx, and nvCOMPDx) under the `cublasdx` redistributable
+directory, but without a redistributable manifest, so these manifests are made by hand. Each release supports a single
+CUDA major version with one archive for all platforms, which is listed under `linux-all`: 25.06.1 is the last release
+for CUDA 12 (12.6.3 and newer), and 26.x supports CUDA 13.0 and newer.
+
+Construct an entry from the archive's relative path, e.g. `cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz`:
+
+```console
+$ url=https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz
+$ path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
+$ sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
+```
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_25.06.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_25.06.1.json
new file mode 100644
index 000000000000..5706f970f1dc
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_25.06.1.json
@@ -0,0 +1,15 @@
+{
+  "release_label": "25.06.1",
+  "release_product": "mathdx",
+  "mathdx": {
+    "name": "NVIDIA MathDx",
+    "license": "MathDx",
+    "version": "25.06.1",
+    "linux-all": {
+      "md5": "bb5e013e92bd8b8d443ec4f2453ea617",
+      "relative_path": "cublasdx/cuda12/nvidia-mathdx-25.06.1-cuda12.tar.gz",
+      "sha256": "d4952f6e1a7864d29d9ec4e01c21628d84086e941cf4a3da2df1e11ba5f13f84",
+      "size": "35931874"
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
new file mode 100644
index 000000000000..0b5686737a95
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
@@ -0,0 +1,15 @@
+{
+  "release_label": "26.06.1",
+  "release_product": "mathdx",
+  "mathdx": {
+    "name": "NVIDIA MathDx",
+    "license": "MathDx",
+    "version": "26.06.1",
+    "linux-all": {
+      "md5": "2ea075c221b979afdaa8b5fd6d1b6527",
+      "relative_path": "cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz",
+      "sha256": "59a9233db34b75568acbcc5284e6cefe6fad5577ee644f85044971d62eeea353",
+      "size": "37377287"
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/packages/mathdx.nix b/pkgs/development/cuda-modules/packages/mathdx.nix
new file mode 100644
index 000000000000..9cdc6af5e075
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/mathdx.nix
@@ -0,0 +1,182 @@
+{
+  addDriverRunpath,
+  backendStdenv,
+  buildRedist,
+  cccl,
+  cmake,
+  cuda_cudart,
+  cuda_nvcc,
+  cuda_nvrtc,
+  cudaAtLeast,
+  cudaMajorVersion,
+  flags,
+  lib,
+  libcublas,
+  libcufft,
+  libcurand,
+  libcusolver,
+  libcusparse,
+  libnvjitlink,
+  ninja,
+}:
+let
+  # Example targets the gpuCheck builds and runs, by example project.
+  # NOTE: MathDx 25.06.1 is the last release for CUDA 12 (see the cublasdx manifests).
+  examples = lib.filterAttrs (_: targets: targets != [ ]) (
+    if cudaMajorVersion == "12" then
+      {
+        cublasdx = [ "introduction_example" ];
+        cufftdx = [ "introduction_example" ];
+        curanddx = [ "philox_thread_api" ];
+        # On aarch64, the cuSolverDx examples need CUDA 12.8 or newer to link its fatbin.
+        cusolverdx = lib.optionals (backendStdenv.hostPlatform.isx86_64 || cudaAtLeast "12.8") [
+          "posv_batched"
+        ];
+      }
+    else
+      {
+        # cuBLASDx's TRSM needs its fatbin, which the examples skip for architecture-specific targets before CUDA 13.2
+        # (NVBUG5504462).
+        cublasdx = [
+          "introduction_example"
+        ]
+        ++ lib.optionals (
+          cudaAtLeast "13.2"
+          || !lib.any (cap: lib.hasSuffix "a" cap || lib.hasSuffix "f" cap) backendStdenv.cudaCapabilities
+        ) [ "trsm_block" ];
+        cufftdx = [ "introduction_example" ];
+        curanddx = [ "philox_thread_api" ];
+        cusolverdx = [ "posv_batched_block" ];
+      }
+  );
+in
+buildRedist (finalAttrs: {
+  redistName = "cublasdx";
+  pname = "mathdx";
+
+  # The archive's contents are in nvidia/mathdx/<major>.<minor>.
+  setSourceRoot = "sourceRoot=$(echo */nvidia/mathdx/${lib.versions.majorMinor finalAttrs.version})";
+
+  # The layout is otherwise kept as-is: the CMake package configuration files locate the headers, libraries, and
+  # bundled CUTLASS relative to themselves.
+  # NOTE: libcusolverdx.a and libnvcompdx.a hold x86_64 code on every platform (elsewhere, CMake uses the lib*.fatbin
+  # variants), but the CMake targets require them to exist.
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  outputToPatterns.doc = [
+    "doc"
+    "example"
+  ];
+
+  # cuFFTDx's example Makefiles expect a CUDA Toolkit in /usr/local/cuda; the examples also build with CMake, as in the
+  # gpuCheck.
+  postPatch = ''
+    find example -name Makefile -print -delete
+  '';
+
+  # Don't strip the x86_64 static libraries.
+  dontStrip = true;
+
+  # Builds NVIDIA's example projects against the installed package and runs an example from each library.
+  passthru.gpuCheck = backendStdenv.mkDerivation {
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    name = "${finalAttrs.finalPackage.name}-gpu-check";
+
+    src = "${finalAttrs.finalPackage.doc}/example";
+
+    nativeBuildInputs = [
+      cmake
+      cuda_nvcc
+      ninja
+    ];
+
+    buildInputs = [
+      cccl
+      cuda_cudart
+      cuda_nvrtc
+      finalAttrs.finalPackage
+      libcublas # cuSolverDx examples
+      libcufft # cuFFTDx examples
+      libcurand # cuRANDDx examples
+      libcusolver # cuSolverDx examples
+      libcusparse # cuSolverDx examples
+      libnvjitlink
+    ];
+
+    dontUseCmakeConfigure = true;
+
+    # NOTE: For device linking, nvlink only searches the nvcc.profile directories, which lack cuda_cudart's
+    # libcudadevrt.
+    buildPhase = ''
+      runHook preBuild
+    ''
+    + lib.concatStrings (
+      lib.mapAttrsToList (project: targets: ''
+        cmake -G Ninja -S ${project} -B build-${project} \
+          -DCMAKE_BUILD_TYPE=Release \
+          -D${lib.toUpper project}_CUDA_ARCHITECTURES=${lib.escapeShellArg flags.cmakeCudaArchitecturesString} \
+          -DCMAKE_CUDA_FLAGS=-L${lib.getLib cuda_cudart}/lib
+        ninja -C build-${project} ${lib.escapeShellArgs targets}
+      '') examples
+    )
+    + ''
+      runHook postBuild
+    '';
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+
+      export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+      for example in ${
+        lib.escapeShellArgs (
+          lib.concatLists (lib.mapAttrsToList (project: map (target: "build-${project}/${target}")) examples)
+        )
+      }; do
+        # Examples are built in per-project subdirectories which vary between releases.
+        example="$(find "$(dirname "$example")" -type f -name "$(basename "$example")" -executable -print -quit)"
+        nixLog "running $example"
+        "$example"
+      done
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      touch "$out"
+      runHook postInstall
+    '';
+
+    requiredSystemFeatures = [ "cuda" ];
+
+    meta = {
+      inherit (finalAttrs.finalPackage.meta) badPlatforms platforms teams;
+    };
+  };
+
+  meta = {
+    description = "NVIDIA Math Libraries Device Extensions (cuBLASDx, cuFFTDx, cuRANDDx, cuSolverDx, and nvCOMPDx)";
+    longDescription = ''
+      MathDx is a collection of device function libraries for performing mathematical operations (dense linear
+      algebra, FFTs, random number generation, solvers, and compression) inside CUDA kernels, allowing them to be
+      fused with other operations.
+    '';
+    homepage = "https://developer.nvidia.com/mathdx";
+    downloadPage = "https://developer.nvidia.com/cublasdx-downloads";
+    changelog = "https://docs.nvidia.com/cuda/mathdx/release_notes.html";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      fromSource # headers and bundled CUTLASS
+    ];
+    license = with lib.licenses; [
+      nvidiaMath_sdk_sla
+      bsd3 # bundled CUTLASS
+    ];
+  };
+})
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 70a88ff5c547..ab9a3f474a43 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -33,6 +33,7 @@ let
   #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2.1, so Jetson devices use
   #     TensorRT 10.x with CUDA 12 and CUDA 13.0 and 13.1, and TensorRT 11.1.0 (which supports Orin and Thor with
   #     CUDA 13.2 and later) with CUDA 13.2 and later.
+  # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
   #     CUDA 12, and use the latest release everywhere else.
@@ -43,6 +44,7 @@ let
   #   - NVIDIA dropped CUDA 12 support with 0.9.0, so we keep 0.8.1 for CUDA 12.9.
 
   cudaPackages_12_6 = mkCudaPackages {
+    cublasdx = "25.06.1";
     cublasmp = "0.10.0";
     cuda = "12.6.3";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
@@ -66,6 +68,7 @@ let
   };
 
   cudaPackages_12_8 = mkCudaPackages {
+    cublasdx = "25.06.1";
     cublasmp = "0.10.0";
     cuda = "12.8.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
@@ -89,6 +92,7 @@ let
   };
 
   cudaPackages_12_9 = mkCudaPackages {
+    cublasdx = "25.06.1";
     cublasmp = "0.10.0";
     cuda = "12.9.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
@@ -112,6 +116,7 @@ let
   };
 
   cudaPackages_13_0 = mkCudaPackages {
+    cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.0.3";
     cudnn = "9.27.0";
@@ -129,6 +134,7 @@ let
   };
 
   cudaPackages_13_1 = mkCudaPackages {
+    cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.1.2";
     cudnn = "9.27.0";
@@ -146,6 +152,7 @@ let
   };
 
   cudaPackages_13_2 = mkCudaPackages {
+    cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.2.2";
     cudnn = "9.27.0";
@@ -163,6 +170,7 @@ let
   };
 
   cudaPackages_13_3 = mkCudaPackages {
+    cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.3.1";
     cudnn = "9.27.0";
@@ -180,6 +188,7 @@ let
   };
 
   cudaPackages_13_4 = mkCudaPackages {
+    cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.4.3";
     cudnn = "9.27.0";

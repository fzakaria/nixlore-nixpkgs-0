From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.nvcomp: add gpuCheck
Date: Wed, 14 Oct 2026 20:45:31 +0000
Message-ID: <574138.patch.de02de0054a5@nixpkgs.nixlore.dev>
In-Reply-To: <574138@nixpkgs.nixlore.dev>
References: <574138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574138/commits/de02de0054a51a805943dceb19f8e1d8ef2e99f2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compresses and decompresses a batch with the LZ4 C API on the GPU and
checks the result.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cuda-modules/packages/nvcomp.nix          |  36 ------
 .../cuda-modules/packages/nvcomp/package.nix  |  83 +++++++++++++
 .../cuda-modules/packages/nvcomp/roundtrip.cu | 112 ++++++++++++++++++
 3 files changed, 195 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/packages/nvcomp.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nvcomp/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/nvcomp/roundtrip.cu

diff --git a/pkgs/development/cuda-modules/packages/nvcomp.nix b/pkgs/development/cuda-modules/packages/nvcomp.nix
deleted file mode 100644
index fbee0ac1313a..000000000000
--- a/pkgs/development/cuda-modules/packages/nvcomp.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  backendStdenv,
-  buildRedist,
-  lib,
-}:
-buildRedist {
-  redistName = "nvcomp";
-  pname = "nvcomp";
-
-  outputs = [
-    "out"
-    "dev"
-    "include"
-    "lib"
-    "static"
-  ];
-
-  # https://docs.nvidia.com/cuda/nvcomp/installation.html
-  platformAssertions = [
-    {
-      message =
-        "nvCOMP supports CUDA compute capabilities 7.0 and newer"
-        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
-      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
-    }
-  ];
-
-  meta = {
-    description = "High-speed data compression and decompression library optimized for NVIDIA GPUs";
-    longDescription = ''
-      NVIDIA nvCOMP is a high-speed data compression and decompression library optimized for NVIDIA GPUs.
-    '';
-    homepage = "https://developer.nvidia.com/nvcomp";
-    changelog = "https://docs.nvidia.com/cuda/nvcomp/release_notes.html";
-  };
-}
diff --git a/pkgs/development/cuda-modules/packages/nvcomp/package.nix b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
new file mode 100644
index 000000000000..7a874146024d
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
@@ -0,0 +1,83 @@
+{
+  addDriverRunpath,
+  backendStdenv,
+  buildRedist,
+  cuda_cudart,
+  cuda_nvcc,
+  lib,
+}:
+buildRedist (finalAttrs: {
+  redistName = "nvcomp";
+  pname = "nvcomp";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+    "static"
+  ];
+
+  # https://docs.nvidia.com/cuda/nvcomp/installation.html
+  platformAssertions = [
+    {
+      message =
+        "nvCOMP supports CUDA compute capabilities 7.0 and newer"
+        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
+    }
+  ];
+
+  # Compresses and decompresses a batch with the LZ4 C API on the GPU and checks the result.
+  passthru.gpuCheck = backendStdenv.mkDerivation {
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    name = "${finalAttrs.finalPackage.name}-gpu-check";
+
+    src = ./roundtrip.cu;
+    dontUnpack = true;
+
+    nativeBuildInputs = [ cuda_nvcc ];
+
+    buildInputs = [
+      cuda_cudart
+      finalAttrs.finalPackage
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      nvcc -o roundtrip "$src" -lnvcomp
+      runHook postBuild
+    '';
+
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
+      export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+      ./roundtrip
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
+    description = "High-speed data compression and decompression library optimized for NVIDIA GPUs";
+    longDescription = ''
+      NVIDIA nvCOMP is a high-speed data compression and decompression library optimized for NVIDIA GPUs.
+    '';
+    homepage = "https://developer.nvidia.com/nvcomp";
+    changelog = "https://docs.nvidia.com/cuda/nvcomp/release_notes.html";
+  };
+})
diff --git a/pkgs/development/cuda-modules/packages/nvcomp/roundtrip.cu b/pkgs/development/cuda-modules/packages/nvcomp/roundtrip.cu
new file mode 100644
index 000000000000..7528043f0c0d
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvcomp/roundtrip.cu
@@ -0,0 +1,112 @@
+// Compresses and decompresses a batch of chunks with nvCOMP's batched LZ4 C API and checks the result.
+#include <cuda_runtime.h>
+#include <nvcomp/lz4.h>
+#include <nvcomp/version.h>
+
+#include <cstdio>
+#include <cstdlib>
+#include <cstring>
+#include <vector>
+
+#define CHECK_CUDA(call)                                                                       \
+  do {                                                                                         \
+    cudaError_t err = (call);                                                                  \
+    if (err != cudaSuccess) {                                                                  \
+      std::fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__, cudaGetErrorString(err));        \
+      std::exit(1);                                                                            \
+    }                                                                                          \
+  } while (0)
+
+#define CHECK_NVCOMP(call)                                                                     \
+  do {                                                                                         \
+    nvcompStatus_t status = (call);                                                            \
+    if (status != nvcompSuccess) {                                                             \
+      std::fprintf(stderr, "%s:%d: nvCOMP error %d\n", __FILE__, __LINE__, (int)status);       \
+      std::exit(1);                                                                            \
+    }                                                                                          \
+  } while (0)
+
+template <typename T> T *deviceCopy(const std::vector<T> &host) {
+  T *device;
+  CHECK_CUDA(cudaMalloc(&device, host.size() * sizeof(T)));
+  CHECK_CUDA(cudaMemcpy(device, host.data(), host.size() * sizeof(T), cudaMemcpyHostToDevice));
+  return device;
+}
+
+template <typename T> std::vector<T> hostCopy(const T *device, size_t count) {
+  std::vector<T> host(count);
+  CHECK_CUDA(cudaMemcpy(host.data(), device, count * sizeof(T), cudaMemcpyDeviceToHost));
+  return host;
+}
+
+int main() {
+  const size_t chunkBytes = 65536, numChunks = 8, totalBytes = chunkBytes * numChunks;
+  std::printf("nvCOMP %d.%d.%d\n", NVCOMP_VER_MAJOR, NVCOMP_VER_MINOR, NVCOMP_VER_PATCH);
+
+  std::vector<unsigned char> input(totalBytes);
+  for (size_t i = 0; i < totalBytes; i++)
+    input[i] = (unsigned char)((i / 7) % 61); // compressible
+
+  cudaStream_t stream;
+  CHECK_CUDA(cudaStreamCreate(&stream));
+
+  size_t maxCompressedChunkBytes;
+  CHECK_NVCOMP(nvcompBatchedLZ4CompressGetMaxOutputChunkSize(chunkBytes, nvcompBatchedLZ4CompressDefaultOpts,
+                                                             &maxCompressedChunkBytes));
+
+  unsigned char *input_d = deviceCopy(input), *compressed_d, *decompressed_d;
+  CHECK_CUDA(cudaMalloc(&compressed_d, maxCompressedChunkBytes * numChunks));
+  CHECK_CUDA(cudaMalloc(&decompressed_d, totalBytes));
+
+  std::vector<void *> inputPtrs(numChunks), compressedPtrs(numChunks), decompressedPtrs(numChunks);
+  for (size_t i = 0; i < numChunks; i++) {
+    inputPtrs[i] = input_d + i * chunkBytes;
+    compressedPtrs[i] = compressed_d + i * maxCompressedChunkBytes;
+    decompressedPtrs[i] = decompressed_d + i * chunkBytes;
+  }
+  void **inputPtrs_d = deviceCopy(inputPtrs), **compressedPtrs_d = deviceCopy(compressedPtrs),
+       **decompressedPtrs_d = deviceCopy(decompressedPtrs);
+  size_t *chunkBytes_d = deviceCopy(std::vector<size_t>(numChunks, chunkBytes)), *compressedBytes_d,
+         *decompressedBytes_d;
+  nvcompStatus_t *statuses_d;
+  CHECK_CUDA(cudaMalloc(&compressedBytes_d, numChunks * sizeof(size_t)));
+  CHECK_CUDA(cudaMalloc(&decompressedBytes_d, numChunks * sizeof(size_t)));
+  CHECK_CUDA(cudaMalloc(&statuses_d, numChunks * sizeof(nvcompStatus_t)));
+
+  size_t compressTempBytes, decompressTempBytes;
+  CHECK_NVCOMP(nvcompBatchedLZ4CompressGetTempSize(numChunks, chunkBytes, nvcompBatchedLZ4CompressDefaultOpts,
+                                                   &compressTempBytes, totalBytes, stream));
+  CHECK_NVCOMP(nvcompBatchedLZ4DecompressGetTempSize(numChunks, chunkBytes, nvcompBatchedLZ4DecompressDefaultOpts,
+                                                     &decompressTempBytes, totalBytes, stream));
+  void *temp_d;
+  CHECK_CUDA(cudaMalloc(&temp_d, compressTempBytes > decompressTempBytes ? compressTempBytes : decompressTempBytes));
+
+  CHECK_NVCOMP(nvcompBatchedLZ4CompressAsync(inputPtrs_d, chunkBytes_d, chunkBytes, numChunks, temp_d,
+                                             compressTempBytes, compressedPtrs_d, compressedBytes_d,
+                                             nvcompBatchedLZ4CompressDefaultOpts, statuses_d, stream));
+  CHECK_NVCOMP(nvcompBatchedLZ4DecompressAsync(compressedPtrs_d, compressedBytes_d, chunkBytes_d,
+                                               decompressedBytes_d, numChunks, temp_d, decompressTempBytes,
+                                               decompressedPtrs_d, nvcompBatchedLZ4DecompressDefaultOpts,
+                                               statuses_d, stream));
+  CHECK_CUDA(cudaStreamSynchronize(stream));
+
+  std::vector<size_t> compressedBytes = hostCopy(compressedBytes_d, numChunks),
+                      decompressedBytes = hostCopy(decompressedBytes_d, numChunks);
+  std::vector<nvcompStatus_t> statuses = hostCopy(statuses_d, numChunks);
+  std::vector<unsigned char> output = hostCopy(decompressed_d, totalBytes);
+
+  size_t totalCompressedBytes = 0;
+  for (size_t i = 0; i < numChunks; i++) {
+    totalCompressedBytes += compressedBytes[i];
+    if (statuses[i] != nvcompSuccess || decompressedBytes[i] != chunkBytes) {
+      std::fprintf(stderr, "chunk %zu: status %d, %zu bytes\n", i, (int)statuses[i], decompressedBytes[i]);
+      return 1;
+    }
+  }
+  if (std::memcmp(input.data(), output.data(), totalBytes) != 0) {
+    std::fprintf(stderr, "decompressed data differs from the input\n");
+    return 1;
+  }
+  std::printf("LZ4 round trip: %zu -> %zu bytes\n", totalBytes, totalCompressedBytes);
+  return 0;
+}

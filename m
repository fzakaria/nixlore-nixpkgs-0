From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: build the LLM CUDA sources for SM120+ real architectures
Date: Tue, 13 Oct 2026 20:24:33 +0000
Message-ID: <573755.patch.b95469eeda91@nixpkgs.nixlore.dev>
In-Reply-To: <573755@nixpkgs.nixlore.dev>
References: <573755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573755/commits/b95469eeda913c1f743aede444c1b36f3df06990
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With only SM120+ real architectures (e.g. cudaCapabilities = [ "12.1a" ]),
the general LLM CUDA sources were filtered down to an empty architecture
list, so onnxruntime_providers_cuda_llm was not built and
libonnxruntime_providers_cuda.so had undefined MoeGemmRunner symbols.

Restrict the EXCLUDE_SM120_REAL filter to MSVC, as upstream did in
microsoft/onnxruntime@f1d07f0d15d91ba4be889b7f0b02f304329bed89 (included
in 1.30.0), which doesn't apply to this version.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cuda-llm-sources-for-sm120-real.patch     | 27 +++++++++++++++++++
 pkgs/by-name/on/onnxruntime/package.nix       |  8 ++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime/cuda-llm-sources-for-sm120-real.patch

diff --git a/pkgs/by-name/on/onnxruntime/cuda-llm-sources-for-sm120-real.patch b/pkgs/by-name/on/onnxruntime/cuda-llm-sources-for-sm120-real.patch
new file mode 100644
index 000000000000..d5ee4fe68d16
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/cuda-llm-sources-for-sm120-real.patch
@@ -0,0 +1,27 @@
+diff --git a/cmake/onnxruntime_providers_cuda.cmake b/cmake/onnxruntime_providers_cuda.cmake
+index 62b47465..8ebf7c0a 100644
+--- a/cmake/onnxruntime_providers_cuda.cmake
++++ b/cmake/onnxruntime_providers_cuda.cmake
+@@ -521,12 +521,17 @@
+ 
+       # LLM OBJECT library: SM75+ (backward compatible with fpA_intB_gemv/gemm which support SM75).
+       # Restricts CUDA_ARCHITECTURES to avoid compiling heavy CUTLASS templates for pre-Turing GPUs.
+-      # Excludes SM120+ real (native SASS) architectures because SM120-specific kernels are already
+-      # compiled in the separate SM120 TMA OBJECT library, and compiling the general LLM code for
+-      # sm_120a triggers CCCL tcgen05 PTX headers that fail on Windows/MSVC. The virtual arch
+-      # (PTX) is kept so SM120 devices can JIT-compile the code.
++      # On MSVC, excludes SM120+ real (native SASS) architectures because compiling the general LLM
++      # code for sm_120a triggers CCCL tcgen05 PTX headers that fail there; the virtual arch (PTX)
++      # is kept so SM120 devices can JIT-compile the code. Elsewhere SM120+ real is kept: an
++      # architecture list with only SM120+ real entries would otherwise leave this library out,
++      # and with it the MoE GEMM runner instantiations, so the CUDA provider can't be loaded.
+       if(onnxruntime_cuda_llm_srcs)
+-        onnxruntime_filter_cuda_archs(_ort_llm_cuda_architectures MIN_SM 75 EXCLUDE_SM120_REAL)
++        if(MSVC)
++          onnxruntime_filter_cuda_archs(_ort_llm_cuda_architectures MIN_SM 75 EXCLUDE_SM120_REAL)
++        else()
++          onnxruntime_filter_cuda_archs(_ort_llm_cuda_architectures MIN_SM 75)
++        endif()
+         if(_ort_llm_cuda_architectures)
+           onnxruntime_add_cuda_object_library(
+             NAME onnxruntime_providers_cuda_llm
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index b026d8844e22..fa05f9f48523 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -137,6 +137,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream
     # Fix submitted upstream: https://github.com/microsoft/onnxruntime/pull/31139
     ./drop-orphaned-sharded-moe.patch
+
+    # Keep SM120+ real architectures for the general LLM CUDA sources (MoE GEMM, fpA_intB, ...) on
+    # non-MSVC builds. They were limited to virtual SM120+ architectures, so with only SM120+ real
+    # architectures (e.g. cudaCapabilities = [ "12.1a" ]) the library was left out and
+    # libonnxruntime_providers_cuda.so had undefined MoeGemmRunner symbols. Upstream made the same
+    # change in https://github.com/microsoft/onnxruntime/commit/f1d07f0d15d91ba4be889b7f0b02f304329bed89
+    # (included in 1.30.0), which doesn't apply to this version.
+    ./cuda-llm-sources-for-sm120-real.patch
   ];
 
   postPatch = ''

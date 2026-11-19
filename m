From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cudaPackages: update CUDA redistributables and TensorRT consumers
Date: Thu, 19 Nov 2026 18:17:06 +0000
Message-ID: <590547.patch.125c8d907299@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/125c8d907299bf9de0ba13dab2d2ea6adf9e37a8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/to/torch-tensorrt/package.nix    |  23 +---
 .../manifests/cublas/redistrib_13.10.1.json   |  30 +++++
 .../manifests/cudnn/redistrib_9.27.0.json     | 119 ------------------
 .../manifests/cudnn/redistrib_9.28.1.json     | 115 +++++++++++++++++
 .../_cuda/manifests/cuquantum/README.md       |   2 +-
 .../cuquantum/redistrib_26.09.0.json          |  43 -------
 .../cuquantum/redistrib_26.11.0.json          |  43 +++++++
 .../cusolvermp/redistrib_0.10.0.json          |  43 +++++++
 .../_cuda/manifests/tensorrt/README.md        |   6 +-
 .../manifests/tensorrt/redistrib_11.4.1.json  |  21 ++++
 .../manifests/tensorrt/redistrib_11.5.0.json  |  36 ++++++
 .../cuda-modules/packages/cudnn.nix           |   2 +-
 .../cuda-modules/packages/cuquantum.nix       |  12 +-
 .../cuda-modules/packages/libcusolvermp.nix   |   2 +
 .../packages/tensorrt-samples/package.nix     |   8 ++
 .../packages/tensorrt-samples/passthru.nix    |   4 +-
 .../cuda-modules/packages/tensorrt.nix        |  12 +-
 .../python-modules/polygraphy/default.nix     |   2 +-
 pkgs/top-level/cuda-packages.nix              |  81 ++++++------
 19 files changed, 371 insertions(+), 233 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.28.1.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.11.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.10.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.0.json

diff --git a/pkgs/by-name/to/torch-tensorrt/package.nix b/pkgs/by-name/to/torch-tensorrt/package.nix
index 1d59ee250e9d..f523c85cd9cb 100644
--- a/pkgs/by-name/to/torch-tensorrt/package.nix
+++ b/pkgs/by-name/to/torch-tensorrt/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   nix-update-script,
 
   # nativeBuildInputs
@@ -25,32 +24,23 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
 
   pname = "torch-tensorrt";
   # Releases track PyTorch minor versions (each requires torch>=X.Y,<X.(Y+1)); keep this in step with torch.
-  version = "2.14.0";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "TensorRT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zBnEy/BMwweEt9V41i2WnT3oJxqrrKLHZLXpclAvcwc=";
+    hash = "sha256-/OAn52yAYy8gY8nlFn2D9RcIO+ref1AlPgpXh/+c31s=";
   };
 
   patches = [
-    # Don't query the CUDA device on import (`import torch_tensorrt` fails without a GPU, as in pythonImportsCheck).
-    # https://github.com/pytorch/TensorRT/pull/4504, merged after 2.14.0; remove when updating to 2.15.
-    (fetchpatch2 {
-      name = "fix-cpu-only-import.patch";
-      url = "https://github.com/pytorch/TensorRT/commit/1caa73d0748391700d53ef4c3c66d1a78650766f.patch?full_index=1";
-      hash = "sha256-QNNjuaF2OHk1V1wo0w17zWlFpyJDfAsS2sC0Qp8v2EI=";
-    })
-
     # Upstream builds the libraries with Bazel, which uses the installed torch but downloads TensorRT and its Bazel
     # module dependencies. Its CMake build, used here instead, builds with C++17, which PyTorch's headers no longer
     # compile with, and lacks sources and a define the Bazel build has: the runtime settings and runtime config (without
     # which linking torchtrtc fails with undefined references), TRT_HAS_IRUNTIME_CONFIG, three TorchScript converters,
     # and the plugins in libtorchtrt. Upstream's main branch (154a1bd) still lacks them. Not submitted upstream:
     # upstream's CI builds libtorchtrt and torchtrtc only with Bazel and never configures this CMake build (its CMake
-    # jobs build only the ExecuTorch backend and examples), so this patch is checked here, against each release. Made
-    # with `git format-patch` from a commit on top of v2.14.0.
+    # jobs build only the ExecuTorch backend and examples), so this patch is checked here against each release.
     ./cmake-build-bazel-sources.patch
 
     # torch_tensorrt._C allocates TRTEngine objects that libtorchtrt's constructor initializes. TRTEngine's layout
@@ -58,7 +48,7 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
     # (TRT_HAS_IRUNTIME_CONFIG, and USE_C10D_NCCL when torch has NCCL), so the extension allocates less memory than the
     # constructor writes: an engine made by torch._C._jit_to_backend corrupts the heap, and glibc aborts. Upstream's
     # wheels have the same mismatch. Declare the members those macros add whatever the macros; this also re-enables
-    # upstream's test of that path, tests/py/ts/integrations/test_to_backend_api.py. A backport to v2.14.0 of
+    # upstream's test of that path, tests/py/ts/integrations/test_to_backend_api.py. A backport of
     # https://github.com/pytorch/TensorRT/pull/4940, which is not merged, made with `git format-patch`; remove when
     # updating to a release that contains it.
     ./trtengine-layout-independent-of-macros.patch
@@ -90,12 +80,11 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
           'f"{tensorrt_linux_external_dir()}/include"' \
           '"${getInclude cudaPackages.tensorrt}/include"'
     ''
-    # Upstream builds 2.14.0 with TensorRT 11.1; this uses cudaPackages' default TensorRT (11.4 when written), with
-    # which python3Packages.torch-tensorrt's GPU checks pass. Record it in torch_tensorrt._version instead of 11.1.0.
+    # Record the TensorRT version from the package set used for the build.
     + ''
       substituteInPlace dev_dep_versions.yml \
         --replace-fail \
-          '__tensorrt_version__: "11.1.0"' \
+          '__tensorrt_version__: "11.4.0"' \
           '__tensorrt_version__: "${cudaPackages.tensorrt.version}"'
     '';
 
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
new file mode 100644
index 000000000000..e0d996ad02da
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
@@ -0,0 +1,30 @@
+{
+    "release_date": "2026-11-17",
+    "release_label": "13.10.1",
+    "release_product": "cublas",
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "cuBLAS library",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.10.1.6",
+        "linux-x86_64": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.10.1.6_cuda13-archive.tar.xz",
+                "sha256": "2352f4b5e8dee115bed44d398dc7761d9ca3273cf37587cc8753782f1219906c",
+                "md5": "009c6bbd2551e9b5eec297d53b90484d",
+                "size": "888339428"
+            }
+        },
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.10.1.6_cuda13-archive.tar.xz",
+                "sha256": "98d9a471d5dc25b3da1ccc308d909359c6b1ee7783386a6a20cd30af97744ea8",
+                "md5": "60c9dc4821b8190772b9ab5db6429852",
+                "size": "1114456244"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json
deleted file mode 100644
index ef3a654cd632..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-    "release_date": "2026-09-29",
-    "release_label": "9.27.0",
-    "release_product": "cudnn",
-    "cudnn": {
-        "name": "NVIDIA CUDA Deep Neural Network library",
-        "license": "cudnn",
-        "license_path": "cudnn/LICENSE.txt",
-        "version": "9.27.0.42",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.27.0.42_cuda12-archive.tar.xz",
-                "sha256": "dc45f8c5fd44955c6e950c690ea92c28ea848ffb1fefbaabf3a9d175d961263a",
-                "md5": "ed425f0870fffc15c95695073c2ace41",
-                "size": "1012666264"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.27.0.42_cuda13-archive.tar.xz",
-                "sha256": "dd3245ba3aca8593934fc946d08649ad3a5ee8500e8da3870bc23bf7ddccd7f9",
-                "md5": "8c1fa627b96da6e1db93bd53f4bebad9",
-                "size": "937996620"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.27.0.42_cuda12-archive.tar.xz",
-                "sha256": "397efa8eb25285ee289ef10274e643218edb7cbe6088cdb453afca1030e149c9",
-                "md5": "df468798c6bc44caa543e5c6031f89d2",
-                "size": "1012822668"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.27.0.42_cuda13-archive.tar.xz",
-                "sha256": "74912c0c6182d7af2cd35619241674781dd4ca716a5ba87b01157b78ee959001",
-                "md5": "8ff0a68511930bb5f00a22025a7d4495",
-                "size": "1075252712"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.27.0.42_cuda12-archive.zip",
-                "sha256": "93949680d6499ad0f17fc1abb131825c9dd41b460844513f608e840e0c8ce72b",
-                "md5": "7a8abbde235f0efca1d23635d8ab1b62",
-                "size": "1924314965"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.27.0.42_cuda13-archive.zip",
-                "sha256": "15595c7b52896262a0e590f02b3b3851c6a2c9046a72047526deaf59a9cbf7d5",
-                "md5": "1b4a1f17afda9b80fc71b6954d678ea1",
-                "size": "1330803635"
-            }
-        },
-        "windows-arm64": {
-            "cuda13": {
-                "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.27.0.42_cuda13-archive.zip",
-                "sha256": "c34d906b19df16d370d31b78b1ee480a07e6f827fdabfea63acb914528a9b85c",
-                "md5": "d503f0497c3c0a4ef8775b0a62a2d24d",
-                "size": "468155439"
-            },
-            "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.27.0.42_cuda13.4-archive.zip",
-            "sha256": "1fe473fc57095ac23ff39b2709edd5f8c3dec8376e6a6f3b812cf4617a29060d",
-            "md5": "56543bd41fcadd374b8c5b754fd19308",
-            "size": "481633269"
-        }
-    },
-    "cudnn_jit": {
-        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
-        "license": "cudnn",
-        "license_path": "cudnn_jit/LICENSE.txt",
-        "version": "9.27.0.42",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.27.0.42_cuda12-archive.tar.xz",
-                "sha256": "d5e4b5d4a7d853b82d90aba72bf0ee8c93b61e795a76265bb097c418d6578c26",
-                "md5": "b8a854ff0ad88c174e7fe95930232e29",
-                "size": "49140424"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.27.0.42_cuda13-archive.tar.xz",
-                "sha256": "8d8ec6ebc08c5f9255db8bc073c3b8c694d0343f4340a8b0dada50911c46ac6c",
-                "md5": "cdd7191ee51a11588a92c9dbadbfaa95",
-                "size": "55122904"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.27.0.42_cuda12-archive.tar.xz",
-                "sha256": "e954e75fc32d1cf3b3426ec2bfabada3b52b228d8b3b440b9b4941fe7a6d8bc1",
-                "md5": "a1499b86dfe3e848984c62d316c90474",
-                "size": "47595112"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.27.0.42_cuda13-archive.tar.xz",
-                "sha256": "20faac91433538922888a45e87392e69de284ccdc9c2f12c335ec047ff932c99",
-                "md5": "6ba55786a4a87baadd2d12eb7f45b87b",
-                "size": "51705624"
-            }
-        }
-    },
-    "cudnn_samples": {
-        "name": "NVIDIA cuDNN samples",
-        "license": "cudnn",
-        "license_path": "cudnn_samples/LICENSE.txt",
-        "version": "9.27.0.42",
-        "source": {
-            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.27.0.42-archive.tar.xz",
-            "sha256": "377b785723c93eada574ead9279bb46352863714c2d4bf31bff2f37394fd8832",
-            "md5": "d1ceb0b2420ca75a42aff94f51ed9f29",
-            "size": "1665944"
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.28.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.28.1.json
new file mode 100644
index 000000000000..07accd0050f0
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.28.1.json
@@ -0,0 +1,115 @@
+{
+    "release_date": "2026-11-06",
+    "release_label": "9.28.1",
+    "release_product": "cudnn",
+    "cudnn": {
+        "name": "NVIDIA CUDA Deep Neural Network library",
+        "license": "cudnn",
+        "license_path": "cudnn/LICENSE.txt",
+        "version": "9.28.1.4",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.28.1.4_cuda12-archive.tar.xz",
+                "sha256": "bcd9fdf9e80812e400954eb948b1b59f41ac8bd20fd990d9aa5ada32745e6253",
+                "md5": "45ece3e8bd66f40ae66696a04f4c6820",
+                "size": "1027537968"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.28.1.4_cuda13-archive.tar.xz",
+                "sha256": "324d85cd0f3415c28cf5b193584ea5a2903feb92ac77fb8995017fd3ecbb4283",
+                "md5": "b24ad2b5127c035a711aa1bcc50b7148",
+                "size": "901892424"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.28.1.4_cuda12-archive.tar.xz",
+                "sha256": "adfec8061883a6eae8245bbe78d44eda2613c4b51d267125721d8d53abff53da",
+                "md5": "3a031d3895903863d2bb9db7102b835f",
+                "size": "1029978696"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.28.1.4_cuda13-archive.tar.xz",
+                "sha256": "f7fba7acb2c12e05ca926cf68999e723e1070ffb6785f30ac455c8ef8ec134b8",
+                "md5": "ef7d709b8e1956a45d0922808c55558a",
+                "size": "1040058848"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.28.1.4_cuda12-archive.zip",
+                "sha256": "75bf8c4201adfe994213ac080b97ecba0e04ee86be10c1774982e837bee3ee8f",
+                "md5": "b90c56d0da4f5ed0aa412874198eb249",
+                "size": "1885727510"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.28.1.4_cuda13-archive.zip",
+                "sha256": "5963a8776803a2c3772a5b71ecbb27cba81977321612f5d794c0468af4e5e66b",
+                "md5": "832425c1f55b9c40cc57075585566b1f",
+                "size": "1299382450"
+            }
+        },
+        "windows-arm64": {
+            "cuda13": {
+                "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.28.1.4_cuda13-archive.zip",
+                "sha256": "319a867159cbf0fc831025917e7497a7df1320c2ffb113b70155b3c7e7de707d",
+                "md5": "854616c36ba1c8b09d61dd30e7da69a4",
+                "size": "1029941075"
+            }
+        }
+    },
+    "cudnn_jit": {
+        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
+        "license": "cudnn",
+        "license_path": "cudnn_jit/LICENSE.txt",
+        "version": "9.28.1.4",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.28.1.4_cuda12-archive.tar.xz",
+                "sha256": "e5b94625cbc45cda5fc3787ef728c6b338779cce3e7d4f69ef12cfa13ccf6bce",
+                "md5": "70c73f7f060fd6f1d0f1735939f4492d",
+                "size": "49321316"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.28.1.4_cuda13-archive.tar.xz",
+                "sha256": "cfc8898e699c243ca4d9f5334e629b18af7b512eec86f0672d33d371726f0492",
+                "md5": "1e7a61f9befc38966f712bb935812fd2",
+                "size": "57855580"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.28.1.4_cuda12-archive.tar.xz",
+                "sha256": "0c741098e9745168f38e0d45df0a87434215cf0d291b03e44eed03045ebd7572",
+                "md5": "e5ee79a032bb1314e855ba469563fac6",
+                "size": "47649332"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.28.1.4_cuda13-archive.tar.xz",
+                "sha256": "66742a8ad85af30ab9b51f6bfbdeaf230f30440213a8849940cb417078775e06",
+                "md5": "085d0fac50ab95d4a007c7a344c63aa6",
+                "size": "55203500"
+            }
+        }
+    },
+    "cudnn_samples": {
+        "name": "NVIDIA cuDNN samples",
+        "license": "cudnn",
+        "license_path": "cudnn_samples/LICENSE.txt",
+        "version": "9.28.1.4",
+        "source": {
+            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.28.1.4-archive.tar.xz",
+            "sha256": "f415813b6d6673d07054e8c651a32af01cbb2bcf748867b7232161b0fa936786",
+            "md5": "13f4e1e42364823ee79cc9d5d976897f",
+            "size": "1665896"
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
index 9a122c500836..7df6d7a3e44f 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/README.md
@@ -4,4 +4,4 @@ Link: <https://developer.download.nvidia.com/compute/cuquantum/redist/>
 
 Requirements: <https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies>
 
-NOTE: 26.09.0 requires cuTENSOR 2.8.0 or newer.
+NOTE: 26.11.0 requires cuTENSOR 2.8.0 or newer. Distributed cuTensorNet requires cuSOLVERMp 0.9.1 through 0.9.x.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json
deleted file mode 100644
index f6c6ef038065..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.09.0.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2026-09-10",
-    "release_label": "26.09.0",
-    "release_product": "cuquantum",
-    "cuquantum": {
-        "name": "NVIDIA cuQuantum",
-        "license": "cuQuantum",
-        "license_path": "cuquantum/LICENSE.txt",
-        "version": "26.09.0.8",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.09.0.8_cuda12-archive.tar.xz",
-                "sha256": "b908cc21b032a83cf3c157a00e5fb230efa54035920d20a73c16568e6ee17ad7",
-                "md5": "0351b60bb4cbd2a4a7ea0db156b139b1",
-                "size": "242065308"
-            },
-            "cuda13": {
-                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.09.0.8_cuda13-archive.tar.xz",
-                "sha256": "92ecbba2b5783db20a966aa67e24206501eef3907ec09dd51cfb4753aea65731",
-                "md5": "9403535af63f7ad58ce748e7fa80fee7",
-                "size": "247873656"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.09.0.8_cuda12-archive.tar.xz",
-                "sha256": "23089657fd50470cdcfbccb48acc36e501ec3b927fa58279b8729a85e99078cb",
-                "md5": "5c244a44e6025e0b4653b1465b274838",
-                "size": "242723752"
-            },
-            "cuda13": {
-                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.09.0.8_cuda13-archive.tar.xz",
-                "sha256": "5698f5a97572e35653d55d87fc15428ea4a10911e711b82e0d5162efc152db67",
-                "md5": "2e610f607b7674fd44d8f883183b5a5b",
-                "size": "247096484"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.11.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.11.0.json
new file mode 100644
index 000000000000..bf9c5b15bf6c
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuquantum/redistrib_26.11.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-11-10",
+    "release_label": "26.11.0",
+    "release_product": "cuquantum",
+    "cuquantum": {
+        "name": "NVIDIA cuQuantum",
+        "license": "cuQuantum",
+        "license_path": "cuquantum/LICENSE.txt",
+        "version": "26.11.0.4",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.11.0.4_cuda12-archive.tar.xz",
+                "sha256": "adcbdc26e6407d799e484a0a6690bf6835737df41a9a8fd5e6d58dda970903a1",
+                "md5": "369808685f14f60a47263d18b78c15c8",
+                "size": "245181800"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-x86_64/cuquantum-linux-x86_64-26.11.0.4_cuda13-archive.tar.xz",
+                "sha256": "ba3fad12993c9dc2725b41b10d9794885920e520c8486564ffe664423e1c7256",
+                "md5": "953ec55434a9289a9e102c93928d50ac",
+                "size": "250292292"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.11.0.4_cuda12-archive.tar.xz",
+                "sha256": "c7bc76516898188bb1867669b50fee9cff674c6ec324551d14fec654665c4193",
+                "md5": "f7a3f94647feb85a14d1f80ade798b85",
+                "size": "242589348"
+            },
+            "cuda13": {
+                "relative_path": "cuquantum/linux-sbsa/cuquantum-linux-sbsa-26.11.0.4_cuda13-archive.tar.xz",
+                "sha256": "be1a540fd0870ea3bc7e8f69f6f35d0cf404c8ae4c6cc67211504ae2e930c0f6",
+                "md5": "80a2e3507170331a939351cd6fba8427",
+                "size": "249026292"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.10.0.json
new file mode 100644
index 000000000000..f9036137e0a2
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.10.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-11-16",
+    "release_label": "0.10.0",
+    "release_product": "cusolvermp",
+    "libcusolvermp": {
+        "name": "NVIDIA libcusolvermp library",
+        "license": "libcusolvermp library",
+        "license_path": "libcusolvermp/LICENSE.txt",
+        "version": "0.10.0.27368",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.10.0.27368_cuda12-archive.tar.xz",
+                "sha256": "a3f75039c3e95853ca23fac698b533eb220ae2705ebea4b53c1b05de1af9240a",
+                "md5": "312ad8d6f18d29991d0f01b99fa1b9a5",
+                "size": "10261260"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.10.0.27368_cuda13-archive.tar.xz",
+                "sha256": "97311662867bdb953eef5b77a9e7f13c8b3682219dee1aaab1c72d284fd4994c",
+                "md5": "09bf8d9849b7cb388bb9a59618558ca9",
+                "size": "10578684"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.10.0.27368_cuda12-archive.tar.xz",
+                "sha256": "7f39c21c81c136c53c117b4d8ef7126a9fcd1132cb483beb86d6a18a341ca2e2",
+                "md5": "524716bc013ec3d4c6cb3db62e94fb5d",
+                "size": "11043712"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.10.0.27368_cuda13-archive.tar.xz",
+                "sha256": "635ffed3111dfa18dbfbd2077ba93b0de2b5923734b901fdf66a6225d9a81d6c",
+                "md5": "3bfdc4311d07844e81427b7e5dd56918",
+                "size": "10800932"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index d9019a1d49ff..a0b9f2bd0eb8 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -29,9 +29,9 @@ main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.
 
 I set the `release_date` to the date of the corresponding release on their GitHub: <https://github.com/NVIDIA/TensorRT/releases>.
 
-TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2.1. 11.1.0 is the latest release
-which supports Jetson Orin and Thor (with CUDA 13.2 Update 1 and later); NVIDIA provides only a linux-sbsa build made
-with CUDA 13.3 for it, which the support matrix lists for both Linux SBSA (CUDA 13.3) and JetPack (CUDA 13.2).
+TensorRT 11.x has no linux-sbsa build for CUDA 12. JetPack 7.2.2 and later use the Linux SBSA archive for TensorRT
+11.4.1, built with CUDA 13.4. TensorRT 11.1.0 supports Jetson Orin and Thor with CUDA 13.2 Update 1 and later, using
+the Linux SBSA archive built with CUDA 13.3.
 
 The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as the x86_64
 tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.1.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.1.json
new file mode 100644
index 000000000000..4f0fd326d4a0
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.1.json
@@ -0,0 +1,21 @@
+{
+    "release_date": "2026-10-28",
+    "release_label": "11.4.1",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.4.1.31",
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "d5726fa24be0604b1e5f9988be1f6cf4",
+                "relative_path": "tensorrt/11.4.1/tars/TensorRT-Enterprise-11.4.1.31-Linux-aarch64-cuda-13.4-Release-external.tar.zst",
+                "sha256": "13425c25ecf79b7b7fb6cec77d1bf0cdba34db3037e3ac9c0de8aa6aba4da519",
+                "size": "2548427986"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.0.json
new file mode 100644
index 000000000000..affb02fbcd86
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.5.0.json
@@ -0,0 +1,36 @@
+{
+    "release_date": "2026-11-18",
+    "release_label": "11.5.0",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.5.0.63",
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "fcc1434304ed2423cd43c468fd4174a1",
+                "relative_path": "tensorrt/11.5.0/tars/TensorRT-Enterprise-11.5.0.63-Linux-aarch64-cuda-13.5-Release-external.tar.zst",
+                "sha256": "4b7eb62dafa5eb336d0f160d79107801260535760f60f7736990f60cf74d719d",
+                "size": "2564874427"
+            }
+        },
+        "linux-x86_64": {
+            "cuda12": {
+                "md5": "29d4a90909f77f74b2abc6788c5f53d8",
+                "relative_path": "tensorrt/11.5.0/tars/TensorRT-Enterprise-11.5.0.63-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
+                "sha256": "12cde91af7f94579a99c1d3ecd6b0176870b0fc21628ea735010760df09d809e",
+                "size": "3528446645"
+            },
+            "cuda13": {
+                "md5": "b92687e3f7ce3082225ed3b150d7652c",
+                "relative_path": "tensorrt/11.5.0/tars/TensorRT-Enterprise-11.5.0.63-Linux-x86_64-cuda-13.5-Release-external.tar.zst",
+                "sha256": "ebeaadd0e259e461c2c39d21ca8232f6a575241006eb0d93050e38d6b324d7bc",
+                "size": "3748232581"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 011ae4b367ba..9cb79447dd70 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -75,7 +75,7 @@ buildRedist (
     #   to do static linking against some odd combination of CUDA 11 and cuDNN, that's on them.
     #
     #   From 9.23.0, the forward compatibility promise covers only the dynamic build: the static build supports linking
-    #   only against the CUDA release it was built with (12.9 and 13.4.1 for 9.27.0).
+    #   only against the CUDA release it was built with (12.9 and 13.5 for 9.28.1).
     #
     # NOTE:
     #
diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 960a7d59b6e0..488762bd4e1f 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -1,4 +1,5 @@
 {
+  _cuda,
   backendStdenv,
   buildRedist,
   cuda_cudart,
@@ -15,6 +16,15 @@ buildRedist (
   let
     inherit (backendStdenv) cudaCapabilities;
     cuquantumAtLeast = lib.versionAtLeast finalAttrs.version;
+    # cuTensorNet in cuQuantum 26.11 requires cuSOLVERMp >= 0.9.1 and < 0.10.0 for distributed decompositions.
+    # https://docs.nvidia.com/cuda/cuquantum/26.11.0/getting-started/index.html#dependencies
+    libcusolvermpForCuTensorNet =
+      if lib.versionAtLeast libcusolvermp.version "0.10" then
+        libcusolvermp.override {
+          release = _cuda.manifests.cusolvermp."0.9.1".libcusolvermp;
+        }
+      else
+        libcusolvermp;
   in
   {
     redistName = "cuquantum";
@@ -41,7 +51,7 @@ buildRedist (
     # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
     appendRunpaths =
       lib.optionals (cuquantumAtLeast "26.09" && libcusolvermp.meta.available) [
-        "${lib.getLib libcusolvermp}/lib" # libcusolverMp.so.%s
+        "${lib.getLib libcusolvermpForCuTensorNet}/lib" # libcusolverMp.so.%s
       ]
       ++ lib.optionals (cuquantumAtLeast "26.09" && nccl.meta.available) [
         "${lib.getLib nccl}/lib" # libnccl.so.%s
diff --git a/pkgs/development/cuda-modules/packages/libcusolvermp.nix b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
index f8c5ead6da90..0d82b85202ec 100644
--- a/pkgs/development/cuda-modules/packages/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
@@ -10,6 +10,7 @@
   libcublasmp,
   libcusolver,
   nccl,
+  release ? null,
 }:
 buildRedist (
   finalAttrs:
@@ -95,4 +96,5 @@ buildRedist (
       changelog = "https://docs.nvidia.com/cuda/cusolvermp/release_notes";
     };
   }
+  // lib.optionalAttrs (release != null) { inherit release; }
 )
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 8acf63f40acf..58b065aad0c8 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -139,6 +139,14 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v11.4";
         hash = "sha256-zSV5taL+LmPWNkY4ZKX2wQvJi+Ogo0lrElLTN48BDxc=";
       };
+      "11.4.1" = {
+        tag = "v11.4";
+        hash = "sha256-zSV5taL+LmPWNkY4ZKX2wQvJi+Ogo0lrElLTN48BDxc=";
+      };
+      "11.5.0" = {
+        tag = "v11.5";
+        hash = "sha256-VqdX3Ibn4AMhxDJzkkeJUolYYKU+47dDfUVnD3SUckI=";
+      };
     }
   );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 73fda1a7a9b7..c3f0d9cc0cd8 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -38,7 +38,9 @@ in
           "11.0.0" = sample-data_11_0_0;
           "11.1.0" = sample-data_11_0_0;
           "11.3.0" = sample-data_11_0_0;
-          "11.4.0" = sample-data_11_0_0; # Releases 11.1 through 11.4 are missing sample data
+          "11.4.0" = sample-data_11_0_0;
+          "11.4.1" = sample-data_11_0_0;
+          "11.5.0" = sample-data_11_0_0; # Releases 11.1 through 11.5 are missing sample data
         }
     );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 0ffb50e6aeaa..1da6635e4fc3 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -185,8 +185,8 @@ buildRedist (
     '';
 
     # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
-    # NOTE: The support matrix lists only CUDA 13.4 Update 1 for the linux-sbsa release of 11.4.0 (built with CUDA 13.4
-    # Update 1), while stating that its packages require CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
+    # TensorRT 11.4.1 supports Jetson Orin and Thor with JetPack 7.2.2 or newer, using the Linux SBSA CUDA 13.4 build.
+    # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes-11/11.4.1.html
     # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
     # supports Jetson Orin (8.7) and Thor (11.0).
     # NOTE: The support matrix lists CUDA 13.3 for the linux-sbsa release of 11.1.0 (built with CUDA 13.3) and CUDA 13.2
@@ -220,10 +220,10 @@ buildRedist (
         assertion = tensorrtAtLeast105 -> allCCNewerThan75;
       }
       {
-        message =
-          "tensorrt releases since 11.2.1 (found ${finalAttrs.version})"
-          + " do not support Jetson devices (found ${cudaCapabilitiesJSON})";
-        assertion = tensorrtAtLeast "11.2.1" -> !hasJetsonCudaCapability;
+        message = "TensorRT ${finalAttrs.version} does not support Jetson devices (found ${cudaCapabilitiesJSON})";
+        assertion =
+          tensorrtAtLeast "11.2.1" && _cuda.lib.majorMinorPatch finalAttrs.version != "11.4.1"
+          -> !hasJetsonCudaCapability;
       }
     ];
 
diff --git a/pkgs/development/python-modules/polygraphy/default.nix b/pkgs/development/python-modules/polygraphy/default.nix
index 2d259874a0d0..5503ef3e2122 100644
--- a/pkgs/development/python-modules/polygraphy/default.nix
+++ b/pkgs/development/python-modules/polygraphy/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   # `__version__` of polygraphy, which is versioned independently of TensorRT. A cudaPackages.tensorrt update that changes
   # `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in the same
   # change. It also fails where cudaPackages uses an older TensorRT, such as with Jetson capabilities.
-  version = "0.53.6";
+  version = "0.53.9";
   pyproject = true;
 
   # cudaPackages.tensorrt-samples's source, the TensorRT OSS release of cudaPackages.tensorrt, so that Nixpkgs has one
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 6aa02c464d89..c418e1ad4401 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -28,16 +28,16 @@ let
   #   - linux-sbsa (server ARM, Jetson Thor, and Jetson Orin from CUDA 13.2) comes in second; NVIDIA dropped support for
   #     CUDA 12 with 10.13.2 (there is no 10.13.1), so we use 10.13.0 for all CUDA 12 releases.
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
-  #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2.1, so Jetson devices use
-  #     TensorRT 10.x with CUDA 12 and CUDA 13.0 and 13.1, and TensorRT 11.1.0 (which supports Orin and Thor with
-  #     CUDA 13.2 and later) with CUDA 13.2 and later.
+  #   - TensorRT 11.x has no linux-sbsa build for CUDA 12. Jetson devices use TensorRT 10.x with CUDA 12 and CUDA 13.0
+  #     and 13.1, 11.1.0 with CUDA 13.2 and 13.3, and the JetPack 7.2.2+ release 11.4.1 with CUDA 13.4 and later.
   # - cublas: a package set selects a standalone release only when it is a newer patch release of the cuBLAS shipped
   #   with its CUDA release (same major and minor version); evaluation fails otherwise, so drop or update the pin when
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
   #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.0 (13.1.1.3), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4
   #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.3.11, 13.6.3.23, and 13.8.2.12.
-  #   - CUDA 12.6, 13.1, and 13.5 (13.10.0.20): no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
+  #   - CUDA 13.5 (13.10.0.20): standalone 13.10.1.6.
+  #   - CUDA 12.6 and 13.1: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
@@ -54,10 +54,10 @@ let
     cublasdx = "25.06.1";
     cublasmp = "0.11.0";
     cuda = "12.6.3";
-    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
+    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.6.3";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -71,7 +71,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.4.0";
+        "11.5.0";
   };
 
   cudaPackages_12_8 = mkCudaPackages {
@@ -79,10 +79,10 @@ let
     cublasdx = "25.06.1";
     cublasmp = "0.11.0";
     cuda = "12.8.2";
-    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
+    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.7.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -96,7 +96,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.4.0";
+        "11.5.0";
   };
 
   cudaPackages_12_9 = mkCudaPackages {
@@ -104,10 +104,10 @@ let
     cublasdx = "25.06.1";
     cublasmp = "0.11.0";
     cuda = "12.9.2";
-    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
+    cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.8.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -121,7 +121,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.4.0";
+        "11.5.0";
   };
 
   cudaPackages_13_0 = mkCudaPackages {
@@ -129,10 +129,10 @@ let
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.0.3";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -140,17 +140,17 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.5.0";
   };
 
   cudaPackages_13_1 = mkCudaPackages {
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.1.2";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -158,7 +158,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.5.0";
   };
 
   cudaPackages_13_2 = mkCudaPackages {
@@ -166,10 +166,10 @@ let
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.2.2";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -177,7 +177,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.5.0";
   };
 
   cudaPackages_13_3 = mkCudaPackages {
@@ -185,10 +185,10 @@ let
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.3.1";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -196,7 +196,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.5.0";
   };
 
   cudaPackages_13_4 = mkCudaPackages {
@@ -204,10 +204,10 @@ let
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.4.3";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -216,17 +216,18 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "11.4.1" else "11.5.0";
   };
 
   cudaPackages_13_5 = mkCudaPackages {
+    cublas = "13.10.1";
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.5.0";
-    cudnn = "9.27.0";
+    cudnn = "9.28.1";
     cudss = "1.0.0";
-    cuquantum = "26.09.0";
-    cusolvermp = "0.9.1";
+    cuquantum = "26.11.0";
+    cusolvermp = "0.10.0";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -235,7 +236,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
+    tensorrt = if hasJetsonCudaCapability then "11.4.1" else "11.5.0";
   };
 in
 {

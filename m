From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] cudaPackages.cudnn: 9.22.0 -> 9.27.0
Date: Sun, 04 Oct 2026 14:24:32 +0000
Message-ID: <570160.patch.d193d7403679@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/d193d740367941580a13d7627236592b45a7c1d9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetson devices using CUDA 12 move from 9.13.0 to 9.20.0, the last release with linux-aarch64 builds for CUDA 12.
Pre-Thor Jetson devices using CUDA 13 remain on 9.13.0.

libcudnn_engines_runtime_compiled now links directly against libcuda.so.1, which is provided by the driver at
runtime.

Changelog: https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cudnn/README.md           |   3 +
 .../manifests/cudnn/redistrib_9.20.0.json     | 115 +++++++++++++++++
 .../manifests/cudnn/redistrib_9.22.0.json     | 107 ----------------
 .../manifests/cudnn/redistrib_9.27.0.json     | 119 ++++++++++++++++++
 .../cuda-modules/packages/cudnn.nix           |   3 +
 pkgs/top-level/cuda-packages.nix              |  21 ++--
 6 files changed, 251 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.20.0.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.22.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
index ca6a04ea7074..c091150e9c5f 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
@@ -6,3 +6,6 @@ Requirements: <https://docs.nvidia.com/deeplearning/cudnn/backend/v9.8.0/referen
 
 8.9.7 is the latest release from the 8.x series and supports everything but Jetson.
 8.9.5 is the latest release from the 8.x series that supports Jetson.
+
+9.20.0 is the latest release that supports linux-aarch64 (pre-Thor Jetson) with CUDA 12.
+9.14.0 is the latest release that supports linux-aarch64 (pre-Thor Jetson) with CUDA 13.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.20.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.20.0.json
new file mode 100644
index 000000000000..0913e54a8a7f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.20.0.json
@@ -0,0 +1,115 @@
+{
+    "release_date": "2026-03-09",
+    "release_label": "9.20.0",
+    "release_product": "cudnn",
+    "cudnn": {
+        "name": "NVIDIA CUDA Deep Neural Network library",
+        "license": "cudnn",
+        "license_path": "cudnn/LICENSE.txt",
+        "version": "9.20.0.48",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.20.0.48_cuda12-archive.tar.xz",
+                "sha256": "c10623d2ee9fd4cd0a5d809237958b80884405c2f8a122712dd7b98c1d780a92",
+                "md5": "3ac9ab9e411485b7011731abc3847834",
+                "size": "890794116"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.20.0.48_cuda13-archive.tar.xz",
+                "sha256": "73f091ee57668dc18e8b1b61811c0ddff2ec0b762efe613e9f27f9ebfd6c20c0",
+                "md5": "f0ea39c5411bf356a139b55fa3db69d3",
+                "size": "673041224"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.20.0.48_cuda12-archive.tar.xz",
+                "sha256": "6ca43b54656cd3f65585b289cace425dccb421e4e8bba0ad3cb4d844db3cc01e",
+                "md5": "14c886a643fc56025cf47a0fd0d9fc5b",
+                "size": "895007584"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.20.0.48_cuda13-archive.tar.xz",
+                "sha256": "21140178191c620799ec09620ae1d89649c9b95441163f8ef956e1493a0e3704",
+                "md5": "37c76536551b9c451875f1207e20390b",
+                "size": "815145372"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.20.0.48_cuda12-archive.zip",
+                "sha256": "003a5d022899268f7deef0c3530f1587a3195a93905a16fd0e3c9da0c46b88ab",
+                "md5": "545b6c822bba2b2932d60141ad5a676d",
+                "size": "634960681"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.20.0.48_cuda13-archive.zip",
+                "sha256": "d3ccce59130f10f68fe09365feea65b622bcecace79a0682fe43ee07b88a6a29",
+                "md5": "e78a6a1c041e352c152c6b3de6f640c9",
+                "size": "349802474"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-aarch64/cudnn-linux-aarch64-9.20.0.48_cuda12-archive.tar.xz",
+                "sha256": "07fd758fcafbefa078ee845a00b520be1e81c5215088b126a2248929f162dbc6",
+                "md5": "cc30317778c5be1b6364caefb5e3045a",
+                "size": "956092692"
+            }
+        }
+    },
+    "cudnn_jit": {
+        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
+        "license": "cudnn",
+        "license_path": "cudnn_jit/LICENSE.txt",
+        "version": "9.20.0.48",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.20.0.48_cuda12-archive.tar.xz",
+                "sha256": "ac9bc4b5e0b8d4fee6bc851f6c0616790828b418732114d4f72bf9d50eb13c8d",
+                "md5": "a131579c6133e92ed42310eb252c80a2",
+                "size": "13635400"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.20.0.48_cuda13-archive.tar.xz",
+                "sha256": "d21fcb285707df92f7995f8883124505f4202b75d7ad66751561df1761f386ad",
+                "md5": "8892057cbb0bf754d8f5d34a9ae79663",
+                "size": "13323136"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.20.0.48_cuda12-archive.tar.xz",
+                "sha256": "4210bd6b886e5808f90b163156377fdf2b5362d196b293faf50bb65239235370",
+                "md5": "1ee1c8e03ec42fce82c0d6a107264115",
+                "size": "14599668"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.20.0.48_cuda13-archive.tar.xz",
+                "sha256": "a7eb54c42da3ca44317336bac9fa66d0c145bc9cab7e74ce5ca74cbc00abc778",
+                "md5": "744e9d9657d62a98b8311ad2b998a9b4",
+                "size": "14597700"
+            }
+        }
+    },
+    "cudnn_samples": {
+        "name": "NVIDIA cuDNN samples",
+        "license": "cudnn",
+        "license_path": "cudnn_samples/LICENSE.txt",
+        "version": "9.20.0.48",
+        "source": {
+            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.20.0.48-archive.tar.xz",
+            "sha256": "968fcdfb9e4b2d43a2cc03afe91386b2a8f09d712ab396035ed56060345c39c0",
+            "md5": "39e9bf1ef99a5e8c91a6b84150c4b031",
+            "size": "1666364"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.22.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.22.0.json
deleted file mode 100644
index a52594977801..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.22.0.json
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-    "release_date": "2026-05-08",
-    "release_label": "9.22.0",
-    "release_product": "cudnn",
-    "cudnn": {
-        "name": "NVIDIA CUDA Deep Neural Network library",
-        "license": "cudnn",
-        "license_path": "cudnn/LICENSE.txt",
-        "version": "9.22.0.52",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.22.0.52_cuda12-archive.tar.xz",
-                "sha256": "3c350637c820f586c292501124fda0d8ae1104f4ccdb688ad06aa929cf23f112",
-                "md5": "ac17703926f0e0e048afc64e838eebc6",
-                "size": "959541460"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.22.0.52_cuda13-archive.tar.xz",
-                "sha256": "6853561e3fbb545e2d25ad567876eadbfff4db49e210abd285e82b55bcb982b0",
-                "md5": "4246179d88fc98af8660b31d6eca3f8e",
-                "size": "900775012"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.22.0.52_cuda12-archive.tar.xz",
-                "sha256": "262bd96796be659746d1179b0d5954af1deb2968b2eedb1c9575b2c71647fc5c",
-                "md5": "2a34e340717108946bbc58f1c1af3a19",
-                "size": "1008891848"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.22.0.52_cuda13-archive.tar.xz",
-                "sha256": "37fb82cc142cc95f9bde1915970cf527edb4949ca99e6f9a337b5ab2e3ec4ecb",
-                "md5": "66dcaa8627fe3442d823a629042b1d14",
-                "size": "1076455496"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.22.0.52_cuda12-archive.zip",
-                "sha256": "a1515e809b9a269b1e1756923a6d48944393de24d82ddd7e18c85f8440e72a20",
-                "md5": "4b9d29b6c912ad4a0797fbd364e6ee73",
-                "size": "1826587315"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.22.0.52_cuda13-archive.zip",
-                "sha256": "11f714ad2699f1d548546fe8797ca563c498d4c66d5a4e9b6c2948325ca8da7d",
-                "md5": "62029f3058dc11c94a9dc040141680b6",
-                "size": "1262900618"
-            }
-        }
-    },
-    "cudnn_jit": {
-        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
-        "license": "cudnn",
-        "license_path": "cudnn_jit/LICENSE.txt",
-        "version": "9.22.0.52",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.22.0.52_cuda12-archive.tar.xz",
-                "sha256": "46ebd101756c055e8c61b644868813e6d2488c54c4e5e218d5562cc9f8701f1b",
-                "md5": "46953e9ffdbbd778f14566a9bc581ac7",
-                "size": "45201028"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.22.0.52_cuda13-archive.tar.xz",
-                "sha256": "8043f5fdc06d603309da29b0c228ec3113c78aaca2914182ed6039c468ff88c9",
-                "md5": "5bbbe893367bf6ca88a91c2584558dac",
-                "size": "47070044"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.22.0.52_cuda12-archive.tar.xz",
-                "sha256": "5002f74513a076b5082ada6dcd7e926a1b7063b3ecbc3fee10bb98470de396f5",
-                "md5": "571a7587ba0dc6f61d96364ffd63e397",
-                "size": "43473568"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.22.0.52_cuda13-archive.tar.xz",
-                "sha256": "5f536e1d91b6b22c6b21dfc8bc0616a9aca78f64e8d6370d78e1e0975355dbd5",
-                "md5": "62cdc32a21b76d83090437feb0238ca3",
-                "size": "44695488"
-            }
-        }
-    },
-    "cudnn_samples": {
-        "name": "NVIDIA cuDNN samples",
-        "license": "cudnn",
-        "license_path": "cudnn_samples/LICENSE.txt",
-        "version": "9.22.0.52",
-        "source": {
-            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.22.0.52-archive.tar.xz",
-            "sha256": "be8f0b63546d89d46d498bac1f28a5ba487c78c0360ee2957c5b359382274cf6",
-            "md5": "676a9f1ff3d0e9812f38683013f4a83e",
-            "size": "1665684"
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json
new file mode 100644
index 000000000000..ef3a654cd632
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.27.0.json
@@ -0,0 +1,119 @@
+{
+    "release_date": "2026-09-29",
+    "release_label": "9.27.0",
+    "release_product": "cudnn",
+    "cudnn": {
+        "name": "NVIDIA CUDA Deep Neural Network library",
+        "license": "cudnn",
+        "license_path": "cudnn/LICENSE.txt",
+        "version": "9.27.0.42",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.27.0.42_cuda12-archive.tar.xz",
+                "sha256": "dc45f8c5fd44955c6e950c690ea92c28ea848ffb1fefbaabf3a9d175d961263a",
+                "md5": "ed425f0870fffc15c95695073c2ace41",
+                "size": "1012666264"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.27.0.42_cuda13-archive.tar.xz",
+                "sha256": "dd3245ba3aca8593934fc946d08649ad3a5ee8500e8da3870bc23bf7ddccd7f9",
+                "md5": "8c1fa627b96da6e1db93bd53f4bebad9",
+                "size": "937996620"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.27.0.42_cuda12-archive.tar.xz",
+                "sha256": "397efa8eb25285ee289ef10274e643218edb7cbe6088cdb453afca1030e149c9",
+                "md5": "df468798c6bc44caa543e5c6031f89d2",
+                "size": "1012822668"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.27.0.42_cuda13-archive.tar.xz",
+                "sha256": "74912c0c6182d7af2cd35619241674781dd4ca716a5ba87b01157b78ee959001",
+                "md5": "8ff0a68511930bb5f00a22025a7d4495",
+                "size": "1075252712"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.27.0.42_cuda12-archive.zip",
+                "sha256": "93949680d6499ad0f17fc1abb131825c9dd41b460844513f608e840e0c8ce72b",
+                "md5": "7a8abbde235f0efca1d23635d8ab1b62",
+                "size": "1924314965"
+            },
+            "cuda13": {
+                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.27.0.42_cuda13-archive.zip",
+                "sha256": "15595c7b52896262a0e590f02b3b3851c6a2c9046a72047526deaf59a9cbf7d5",
+                "md5": "1b4a1f17afda9b80fc71b6954d678ea1",
+                "size": "1330803635"
+            }
+        },
+        "windows-arm64": {
+            "cuda13": {
+                "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.27.0.42_cuda13-archive.zip",
+                "sha256": "c34d906b19df16d370d31b78b1ee480a07e6f827fdabfea63acb914528a9b85c",
+                "md5": "d503f0497c3c0a4ef8775b0a62a2d24d",
+                "size": "468155439"
+            },
+            "relative_path": "cudnn/windows-arm64/cudnn-windows-arm64-9.27.0.42_cuda13.4-archive.zip",
+            "sha256": "1fe473fc57095ac23ff39b2709edd5f8c3dec8376e6a6f3b812cf4617a29060d",
+            "md5": "56543bd41fcadd374b8c5b754fd19308",
+            "size": "481633269"
+        }
+    },
+    "cudnn_jit": {
+        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
+        "license": "cudnn",
+        "license_path": "cudnn_jit/LICENSE.txt",
+        "version": "9.27.0.42",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.27.0.42_cuda12-archive.tar.xz",
+                "sha256": "d5e4b5d4a7d853b82d90aba72bf0ee8c93b61e795a76265bb097c418d6578c26",
+                "md5": "b8a854ff0ad88c174e7fe95930232e29",
+                "size": "49140424"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.27.0.42_cuda13-archive.tar.xz",
+                "sha256": "8d8ec6ebc08c5f9255db8bc073c3b8c694d0343f4340a8b0dada50911c46ac6c",
+                "md5": "cdd7191ee51a11588a92c9dbadbfaa95",
+                "size": "55122904"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.27.0.42_cuda12-archive.tar.xz",
+                "sha256": "e954e75fc32d1cf3b3426ec2bfabada3b52b228d8b3b440b9b4941fe7a6d8bc1",
+                "md5": "a1499b86dfe3e848984c62d316c90474",
+                "size": "47595112"
+            },
+            "cuda13": {
+                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.27.0.42_cuda13-archive.tar.xz",
+                "sha256": "20faac91433538922888a45e87392e69de284ccdc9c2f12c335ec047ff932c99",
+                "md5": "6ba55786a4a87baadd2d12eb7f45b87b",
+                "size": "51705624"
+            }
+        }
+    },
+    "cudnn_samples": {
+        "name": "NVIDIA cuDNN samples",
+        "license": "cudnn",
+        "license_path": "cudnn_samples/LICENSE.txt",
+        "version": "9.27.0.42",
+        "source": {
+            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.27.0.42-archive.tar.xz",
+            "sha256": "377b785723c93eada574ead9279bb46352863714c2d4bf31bff2f37394fd8832",
+            "md5": "d1ceb0b2420ca75a42aff94f51ed9f29",
+            "size": "1665944"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 317ee9d6a746..33b870f7097a 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -43,6 +43,9 @@ buildRedist (
       ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
     '';
 
+    # libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at runtime.
+    autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" ];
+
     # CuDNN depends on libnvrtc.so at runtime, as mentioned here in one small error description
     # https://docs.nvidia.com/deeplearning/cudnn/backend/latest/api/cudnn-graph-library.html
     # libcudnn_adv and libcudnn_engines_precompiled dlopen libcublasLt -- the soname lives in
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4521d95ba6ac..01ce6a1876f7 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -19,8 +19,9 @@ let
   #     10.13.1), so we use 10.13.0 for all CUDA 12 releases.
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
   # - cudnn:
-  #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support after 9.13.0, so we keep 9.13.0 for pre-Thor
-  #     Jetson and use the latest release everywhere else.
+  #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 13 after 9.14.0 and for CUDA 12 after 9.20.0,
+  #     so we keep 9.20.0 for Jetson with CUDA 12, 9.13.0 for pre-Thor Jetson with CUDA 13, and use the latest
+  #     release everywhere else.
 
   cudaPackages_12_6 =
     let
@@ -29,7 +30,7 @@ let
     mkCudaPackages {
       cublasmp = "0.8.1";
       cuda = "12.6.3";
-      cudnn = if hasJetsonCudaCapability then "9.13.0" else "9.22.0";
+      cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -56,7 +57,7 @@ let
     mkCudaPackages {
       cublasmp = "0.8.1";
       cuda = "12.8.2";
-      cudnn = if hasJetsonCudaCapability then "9.13.0" else "9.22.0";
+      cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -83,7 +84,7 @@ let
     mkCudaPackages {
       cublasmp = "0.8.1";
       cuda = "12.9.2";
-      cudnn = if hasJetsonCudaCapability then "9.13.0" else "9.22.0";
+      cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -114,7 +115,7 @@ let
       cublasmp = "0.8.1";
       cuda = "13.0.3";
       cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -137,7 +138,7 @@ let
       cublasmp = "0.8.1";
       cuda = "13.1.2";
       cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -160,7 +161,7 @@ let
       cublasmp = "0.8.1";
       cuda = "13.2.2";
       cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -183,7 +184,7 @@ let
       cublasmp = "0.8.1";
       cuda = "13.3.1";
       cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";
@@ -206,7 +207,7 @@ let
       cublasmp = "0.8.1";
       cuda = "13.4.2";
       cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.8.0";

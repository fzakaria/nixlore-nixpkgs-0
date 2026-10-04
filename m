From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/35] cudaPackages.libnvtiff: 0.5.1 -> 0.8.0
Date: Sun, 04 Oct 2026 14:24:41 +0000
Message-ID: <570160.patch.8bff902407de@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/8bff902407dedfcb8a293894e066d5e3ae930ad3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.0 contains breaking API changes (e.g., nvtiffStreamParse* is renamed to nvtiffStreamOpen*).

Changelog: https://docs.nvidia.com/cuda/nvtiff/releasenotes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/nvtiff/redistrib_0.5.1.json     | 96 -------------------
 .../manifests/nvtiff/redistrib_0.8.0.json     | 65 +++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 ++--
 3 files changed, 73 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.5.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.5.1.json b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.5.1.json
deleted file mode 100644
index 03e84ce292d4..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.5.1.json
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-    "release_date": "2025-08-05",
-    "release_label": "0.5.1",
-    "release_product": "nvtiff",
-    "libnvtiff": {
-        "name": "NVIDIA nvTIFF",
-        "license": "nvTIFF",
-        "license_path": "libnvtiff/LICENSE.txt",
-        "version": "0.5.1.75",
-        "linux-x86_64": {
-            "cuda11": {
-                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.5.1.75_cuda11-archive.tar.xz",
-                "sha256": "5adabfe9c4eac59916bfc464b7325866da99752ade30bbc3ddd3cd9c852f69e7",
-                "md5": "93e04a669a8dd4ff696950bac5e77e7d",
-                "size": "1332668"
-            },
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.5.1.75_cuda12-archive.tar.xz",
-                "sha256": "1f97778f92c938f5174fda74a913370d4ff200d77809570cecdafcd8aaff84b6",
-                "md5": "1c8508be2791abbd5d78f059bbc3a2be",
-                "size": "1922764"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.5.1.75_cuda13-archive.tar.xz",
-                "sha256": "5d63be4128daf28676ae01a81d2e69f828d2e7eda332c039079ff57b42915d20",
-                "md5": "0aa016e6e9d70866dae1367ee5d8731a",
-                "size": "1498124"
-            }
-        },
-        "cuda_variant": [
-            "11",
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda11": {
-                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.5.1.75_cuda11-archive.tar.xz",
-                "sha256": "9274e74f58c2d85d13089ba3be3e3464c2cb34d2332c9f7a96ec42765bf2b034",
-                "md5": "e174a596cf84862ca903f79a2db356c2",
-                "size": "1236416"
-            },
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.5.1.75_cuda12-archive.tar.xz",
-                "sha256": "d20309617df0bca6b373dfa33bac99703993a0e3759af70d2691d3b829df4d33",
-                "md5": "1a25761b4bfeb2ff7016114701d132b6",
-                "size": "1829060"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.5.1.75_cuda13-archive.tar.xz",
-                "sha256": "415c507443c026db501bd58d49428d6378f7d5e02e371f8f05d9cbe421565a90",
-                "md5": "6fb9797d1cef94e17c0ed8c82e9b8bc8",
-                "size": "1559296"
-            }
-        },
-        "windows-x86_64": {
-            "cuda11": {
-                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.5.1.75_cuda11-archive.zip",
-                "sha256": "c140fb7c0cb40c8796cdc7f3cf604a7fbb85e5b6e0e3315d9c269cfa19caa46a",
-                "md5": "1747419ee8df0434010a89014757065d",
-                "size": "1157130"
-            },
-            "cuda12": {
-                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.5.1.75_cuda12-archive.zip",
-                "sha256": "a3db5d37c61845d97aa5f1c1a93f9885239741c169a4c577f1f93293dd139a0d",
-                "md5": "861f76739d7632b9ccf60f9bde2c2b36",
-                "size": "1805927"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.5.1.75_cuda13-archive.zip",
-                "sha256": "0e75603c23eed4df4d04d8ddd08bc106df9a4423596f32d238fbf7bb623280b1",
-                "md5": "83c07811a9ebcc9aaa3e8d296f018f4a",
-                "size": "1178242"
-            }
-        },
-        "linux-aarch64": {
-            "cuda11": {
-                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.5.1.75_cuda11-archive.tar.xz",
-                "sha256": "ef8f2f8472959be63e895997c0b13892db4e3c6bf3d06a4752c8e9292531c55a",
-                "md5": "ee0034f50b9c348ce64c7358ebc16ea5",
-                "size": "979744"
-            },
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.5.1.75_cuda12-archive.tar.xz",
-                "sha256": "7d37821154aca7846695ccf12369eeb8c0f263d58b6dfb43e23bd12f4c114ef0",
-                "md5": "0491eaec9a956a42a4450b546cc113d4",
-                "size": "1279516"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.5.1.75_cuda13-archive.tar.xz",
-                "sha256": "8d1b07af6d8b68776d6a6533b4c33134af01d5cb6a0d9c5bcc7a866559de600a",
-                "md5": "94e8fbcbeca5b26e177b3c9c71f18214",
-                "size": "1104224"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json
new file mode 100644
index 000000000000..163f8d6458b4
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-07-08",
+    "release_label": "0.8.0",
+    "release_product": "nvtiff",
+    "libnvtiff": {
+        "version": "0.8.0.82",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.8.0.82_cuda12-archive.tar.xz",
+                "sha256": "3f1093d321814d6f6264e1dc0a5fc4a799487a68c482ee29d61a924004d06f25",
+                "md5": "e4aecfab580f6c2ed53e00f8ae2db854",
+                "size": "3406288"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.8.0.82_cuda13-archive.tar.xz",
+                "sha256": "619422df0b6fe20282eda842cbba066cc2deb2ed95a87624325f0003984d69bc",
+                "md5": "9b2f7fa4b8fdce112c0b4106bfdd9d22",
+                "size": "2373232"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.8.0.82_cuda12-archive.tar.xz",
+                "sha256": "dea9cb0c4c4c5d20feed219854b2a62e4e73b16e9a95e554613b2c80c07e95ad",
+                "md5": "bda6dbf8a30f5661d2a6c0b8fabd76a3",
+                "size": "3264968"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.8.0.82_cuda13-archive.tar.xz",
+                "sha256": "30573605058e652495ee0a3079570d7ed13ed5530f294f49ea21ac572143a7b2",
+                "md5": "f7d2338af735b4300b84102226849674",
+                "size": "2518992"
+            }
+        },
+        "name": "NVIDIA nvTIFF",
+        "license": "nvTIFF",
+        "license_path": "libnvtiff/LICENSE.txt",
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.8.0.82_cuda12-archive.zip",
+                "sha256": "8290e27bdcf2fbf8239269d46eabaa0ecddde51dcd86a9cb2648a3b5824ea551",
+                "md5": "c1399ce189765d7dd69087027faf62ad",
+                "size": "3770572"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.8.0.82_cuda13-archive.zip",
+                "sha256": "7741f81fccbfc1702ae9eff00684222a778168b9149d5e24897d4710e3776a0c",
+                "md5": "1445d98326435289b0ffff2bdeae96d3",
+                "size": "1883708"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.8.0.82_cuda12-archive.tar.xz",
+                "sha256": "fe76586d093df036488374743512913efdb789b1a559c01cf064674797bd1222",
+                "md5": "879186c47f96500b17c0caf810ed65d9",
+                "size": "2001868"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index f6a8ef5602f5..b058f816a1cd 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -43,7 +43,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
           "10.7.0"
@@ -70,7 +70,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
           "10.7.0"
@@ -97,7 +97,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasJetsonCudaCapability then
           "10.7.0"
@@ -128,7 +128,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
@@ -151,7 +151,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
@@ -174,7 +174,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
@@ -197,7 +197,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
@@ -220,7 +220,7 @@ let
       nvcomp = "5.3.0";
       nvjpeg2000 = "0.11.0";
       nvpl = "25.5";
-      nvtiff = "0.5.1";
+      nvtiff = "0.8.0";
       tensorrt =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };

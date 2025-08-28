From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/99] cudaPackages.nvcomp: init at 5.0.0.6
Date: Thu, 28 Aug 2025 00:23:47 +0000
Message-ID: <437723.patch.f18468faf3d8@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/f18468faf3d8e4f720155c849a74af39c9ad4a8a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/nvcomp/README.md          |  5 ++
 .../manifests/nvcomp/redistrib_5.0.0.6.json   | 76 +++++++++++++++++++
 .../cuda-modules/packages/nvcomp.nix          | 22 ++++++
 pkgs/top-level/cuda-packages.nix              |  4 +
 4 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
 create mode 100644 pkgs/development/cuda-modules/packages/nvcomp.nix

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/README.md
new file mode 100644
index 000000000000..51bf4844fe93
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/README.md
@@ -0,0 +1,5 @@
+# nvcomp
+
+Link: <https://developer.download.nvidia.com/compute/nvcomp/redist/>
+
+Requirements: <https://docs.nvidia.com/cuda/nvcomp/installation.html>
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
new file mode 100644
index 000000000000..d5976c02450a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvcomp/redistrib_5.0.0.6.json
@@ -0,0 +1,76 @@
+{
+    "release_date": "2025-08-04",
+    "release_label": "5.0.0.6",
+    "release_product": "nvcomp",
+    "nvcomp": {
+        "name": "NVIDIA nvCOMP library",
+        "license": "nvCOMP library",
+        "license_path": "nvcomp/LICENSE.txt",
+        "version": "5.0.0.6",
+        "linux-x86_64": {
+            "cuda11": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda11-archive.tar.xz",
+                "sha256": "64f5f7cc622f36006c503ee5a3f9d730b5c6cc49e4fab0fc0507c1272d5efa7b",
+                "md5": "e7fcc75a1ed5c056211948c896dccf62",
+                "size": "21128508"
+            },
+            "cuda12": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda12-archive.tar.xz",
+                "sha256": "40ac1d5f8c0a2719f11b21a4d31b6050343607dffd1401d1fe9a154800b56e46",
+                "md5": "58436c6eb41b7a317ddf9131bfe7f92b",
+                "size": "40211608"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-x86_64/nvcomp-linux-x86_64-5.0.0.6_cuda13-archive.tar.xz",
+                "sha256": "4166e7c3825fa90139d50042154438ba06ea493985aeb7968fc1ad0d5fa5a22a",
+                "md5": "abb06ec210645ce491d66fdf26f89a35",
+                "size": "37072544"
+            }
+        },
+        "cuda_variant": [
+            "11",
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda11": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda11-archive.tar.xz",
+                "sha256": "e98a20570e56ad94709c5014960c9f1fa9b4b5a7eb132dede85dd8ffd6c5f3f8",
+                "md5": "d80c48f270668e50e61e718b13643080",
+                "size": "21312128"
+            },
+            "cuda12": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda12-archive.tar.xz",
+                "sha256": "e57e658e35f6b266399ca2286e9439e5e9c9f3db907a718c55a07e6338b1c5bf",
+                "md5": "a32f79f2cef263a7b304d681a3076af5",
+                "size": "40157632"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/linux-sbsa/nvcomp-linux-sbsa-5.0.0.6_cuda13-archive.tar.xz",
+                "sha256": "26f6189f302affba7a3df726164a809aa7a5118560283627bbaa9aaa860cbc96",
+                "md5": "57c04016e2506a63947e5ccedb3a0be3",
+                "size": "37327100"
+            }
+        },
+        "windows-x86_64": {
+            "cuda11": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda11-archive.zip",
+                "sha256": "5c2e1ee55398f47d28806eb7c53aca33b9e22d6d5b3acec86bbc4253c7e6d1d3",
+                "md5": "40e5c7250ad930aeb1e34d5e01f3ada1",
+                "size": "38916070"
+            },
+            "cuda12": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda12-archive.zip",
+                "sha256": "d851077cf6ebaea21a548c4e55db45f0dd45271e35e7cffda7dd9917603ab8d4",
+                "md5": "da94be1539cf0f709bf9cd2b6881ebd1",
+                "size": "61092352"
+            },
+            "cuda13": {
+                "relative_path": "nvcomp/windows-x86_64/nvcomp-windows-x86_64-5.0.0.6_cuda13-archive.zip",
+                "sha256": "d7d1397a438f6d16dbe9989a72ffcf9e7935f17c836316dd98403929c09c585a",
+                "md5": "b3195c7bbe9775a9ddcaea1c1f43664e",
+                "size": "43017930"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/nvcomp.nix b/pkgs/development/cuda-modules/packages/nvcomp.nix
new file mode 100644
index 000000000000..eb5889c69d60
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/nvcomp.nix
@@ -0,0 +1,22 @@
+{ buildRedist }:
+buildRedist {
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
+  meta = {
+    description = "High-speed data compression and decompression library optimized for NVIDIA GPUs";
+    longDescription = ''
+      NVIDIA nvCOMP is a high-speed data compression and decompression library optimized for NVIDIA GPUs.
+    '';
+    homepage = "https://developer.nvidia.com/nvcomp";
+    changelog = "https://docs.nvidia.com/cuda/nvcomp/release_notes.html";
+  };
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 3854f251a6c8..296ccba3c0b9 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -34,6 +34,7 @@ in
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
+      nvcomp = "5.0.0.6";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -50,6 +51,7 @@ in
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
+      nvcomp = "5.0.0.6";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -66,6 +68,7 @@ in
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
+      nvcomp = "5.0.0.6";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -82,6 +85,7 @@ in
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
+      nvcomp = "5.0.0.6";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };

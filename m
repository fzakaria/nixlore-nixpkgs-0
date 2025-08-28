From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/99] cudaPackages.npp_plus: init at 0.10.0
Date: Thu, 28 Aug 2025 00:23:43 +0000
Message-ID: <437723.patch.0d87dea8f244@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/0d87dea8f24410e72c74226b5ad6544d87b5eb3b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/nppplus/README.md         |  5 ++
 .../manifests/nppplus/redistrib_0.10.0.json   | 71 +++++++++++++++++++
 .../cuda-modules/packages/libnpp_plus.nix     | 24 +++++++
 pkgs/top-level/cuda-packages.nix              |  4 ++
 4 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nppplus/redistrib_0.10.0.json
 create mode 100644 pkgs/development/cuda-modules/packages/libnpp_plus.nix

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
new file mode 100644
index 000000000000..15ca836ce534
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
@@ -0,0 +1,5 @@
+# nppplus
+
+Link: <https://developer.download.nvidia.com/compute/nppplus/redist/>
+
+Requirements: <https://docs.nvidia.com/cuda/nppplus/>
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nppplus/redistrib_0.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/redistrib_0.10.0.json
new file mode 100644
index 000000000000..84c8b1a0d70d
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/redistrib_0.10.0.json
@@ -0,0 +1,71 @@
+{
+    "release_date": "2025-04-18",
+    "release_label": "0.10.0",
+    "release_product": "nppplus",
+    "libnpp_plus": {
+        "name": "NVIDIA NPP PLUS library",
+        "license": "NPP PLUS library",
+        "license_path": "libnpp_plus/LICENSE.txt",
+        "version": "0.10.0.0",
+        "linux-x86_64": {
+            "cuda11": {
+                "relative_path": "libnpp_plus/linux-x86_64/libnpp_plus-linux-x86_64-0.10.0.0_cuda11-archive.tar.xz",
+                "sha256": "dfd0995068504ab9cd14767036680222f73d01a0e38ab9a53f9968d53f9745f7",
+                "md5": "210b430b3b047956a43564f6102664a1",
+                "size": "365025464"
+            },
+            "cuda12": {
+                "relative_path": "libnpp_plus/linux-x86_64/libnpp_plus-linux-x86_64-0.10.0.0_cuda12-archive.tar.xz",
+                "sha256": "0a2f1138b941160863eb1ec75a9f5072b330b234c287504bc5ca06130c5342b9",
+                "md5": "71c7a351c31df634bb9c504ff8d3f9c1",
+                "size": "365024708"
+            }
+        },
+        "cuda_variant": [
+            "11",
+            "12"
+        ],
+        "linux-sbsa": {
+            "cuda11": {
+                "relative_path": "libnpp_plus/linux-sbsa/libnpp_plus-linux-sbsa-0.10.0.0_cuda11-archive.tar.xz",
+                "sha256": "108a3126d07c7e4ce5ad0c85a9076bed6c2abeeec66b4c23a35d30d45ecf9110",
+                "md5": "461dbe9d9dbdf1ed68b688634a3aaafa",
+                "size": "363897792"
+            },
+            "cuda12": {
+                "relative_path": "libnpp_plus/linux-sbsa/libnpp_plus-linux-sbsa-0.10.0.0_cuda12-archive.tar.xz",
+                "sha256": "7aab2e7cab1fade883463bdb85a240f66d956395e3a90ca78b5bf413fa9a2fd9",
+                "md5": "f0b042171c6c0290a9afaf1a5766994b",
+                "size": "363891396"
+            }
+        },
+        "windows-x86_64": {
+            "cuda11": {
+                "relative_path": "libnpp_plus/windows-x86_64/libnpp_plus-windows-x86_64-0.10.0.0_cuda11-archive.zip",
+                "sha256": "333b9181526d8421b3445bc1c2b50ea8a0a8dd06412bf1c5dce3ed760659ec73",
+                "md5": "13d9f5a50932e3c457fec8f38e0b914b",
+                "size": "310918881"
+            },
+            "cuda12": {
+                "relative_path": "libnpp_plus/windows-x86_64/libnpp_plus-windows-x86_64-0.10.0.0_cuda12-archive.zip",
+                "sha256": "55f352478ce111187e2a1a2944f95eff009e156fc16793786f36ed6ed6e334d6",
+                "md5": "5142a28d82bc8470d7a7eea698b10f56",
+                "size": "310918881"
+            }
+        },
+        "linux-aarch64": {
+            "cuda11": {
+                "relative_path": "libnpp_plus/linux-aarch64/libnpp_plus-linux-aarch64-0.10.0.0_cuda11-archive.tar.xz",
+                "sha256": "fa09d1306eadd304913fa7e9904790e00c8acb05bdddd9832b2681d591449ecf",
+                "md5": "0263b51a2cf5ca3b23464dfe5a688044",
+                "size": "114297704"
+            },
+            "cuda12": {
+                "relative_path": "libnpp_plus/linux-aarch64/libnpp_plus-linux-aarch64-0.10.0.0_cuda12-archive.tar.xz",
+                "sha256": "570c4e0c871f9dd0a3e5959c1d144a53b232e8308b7d7f4d496df705f9aa2269",
+                "md5": "44b1e1f7d5671aa08276bcabbe1cc458",
+                "size": "114297660"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libnpp_plus.nix b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
new file mode 100644
index 000000000000..44e905570472
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
@@ -0,0 +1,24 @@
+{ buildRedist }:
+buildRedist {
+  redistName = "nppplus";
+  pname = "libnpp_plus";
+
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+    "static"
+    "stubs"
+  ];
+
+  meta = {
+    description = "C++ support for interfacing with the NVIDIA Performance Primitives (NPP) library";
+    longDescription = ''
+      NPP is a library of over 5,000 primitives for image and signal processing that lets you easily perform tasks
+      such as color conversion, image compression, filtering, thresholding, and image manipulation.
+    '';
+    homepage = "https://developer.nvidia.com/npp";
+    changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes";
+  };
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index e6a4a3355e45..0e360dfad2c9 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -30,6 +30,7 @@ in
       cudnn = "9.13.0";
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
+      nppplus = "0.10.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -42,6 +43,7 @@ in
       cudnn = "9.13.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
+      nppplus = "0.10.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -54,6 +56,7 @@ in
       cudnn = "9.13.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
+      nppplus = "0.10.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };
@@ -66,6 +69,7 @@ in
       cudnn = "9.13.0";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
+      nppplus = "0.10.0";
       nvpl = "25.5";
       tensorrt = if hasJetsonCudaCapability then "10.7.0" else "10.9.0";
     };

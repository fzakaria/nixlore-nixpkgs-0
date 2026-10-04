From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] cudaPackages_13.libcusparse_lt: 0.8.1 -> 0.10.0
Date: Sun, 04 Oct 2026 14:24:38 +0000
Message-ID: <570160.patch.a3b29e488baa@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/a3b29e488baa51af7afe8c03b174cf5ef4ebdd9e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA dropped CUDA 12 support with 0.9.0, so CUDA 12 package sets keep their current versions.

Changelog: https://docs.nvidia.com/cuda/cusparselt/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cusparselt/README.md      |  2 +
 .../cusparselt/redistrib_0.10.0.json          | 38 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 13 ++++---
 3 files changed, 48 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.10.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
index 80252fca2261..cdc4fac1373a 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
@@ -5,3 +5,5 @@ Link: <https://developer.download.nvidia.com/compute/cusparselt/redist/>
 Requirements: <https://docs.nvidia.com/cuda/cusparselt/getting_started.html#prerequisites>
 
 NOTE: 0.7.1 only supports CUDA 12.8 and later.
+
+NOTE: 0.8.x is the last series with CUDA 12 builds; 0.9.0 and later only support CUDA 13.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.10.0.json
new file mode 100644
index 000000000000..0d2a31ead167
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.10.0.json
@@ -0,0 +1,38 @@
+{
+    "release_date": "2026-09-30",
+    "release_label": "0.10.0",
+    "release_product": "cusparselt",
+    "libcusparse_lt": {
+        "name": "NVIDIA cuSPARSELt",
+        "license": "cuSPARSELt",
+        "license_path": "libcusparse_lt/LICENSE.txt",
+        "version": "0.10.0.12",
+        "linux-x86_64": {
+            "cuda13": {
+                "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.10.0.12_cuda13-archive.tar.xz",
+                "sha256": "1b6a6230655b7f41b13029129b9cda9f560ed3c101901622363977d6c1c8824f",
+                "md5": "e255e8b836029fdeeb9335ac2f3349b1",
+                "size": "314201132"
+            }
+        },
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.10.0.12_cuda13-archive.tar.xz",
+                "sha256": "a79fa6cddffd2273de4be2c3fa8c8f21d70646a2872231c6b62e20d754530707",
+                "md5": "496567a969568e092441a82b6738c8da",
+                "size": "419310756"
+            }
+        },
+        "windows-x86_64": {
+            "cuda13": {
+                "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.10.0.12_cuda13-archive.zip",
+                "sha256": "a98c0eac0972231d6e4d18b4b623676b8ee3227fcf1275c993431beb39ca7231",
+                "md5": "183d087c72d6b9d082a96b54a3ae92e9",
+                "size": "155216258"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 35ace7b9fbbf..4b7e1c8cc555 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -22,6 +22,9 @@ let
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 13 after 9.14.0 and for CUDA 12 after 9.20.0,
   #     so we keep 9.20.0 for Jetson with CUDA 12, 9.13.0 for pre-Thor Jetson with CUDA 13, and use the latest
   #     release everywhere else.
+  # - cusparselt:
+  #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
+  #   - NVIDIA dropped CUDA 12 support with 0.9.0, so we keep 0.8.1 for CUDA 12.8 and 12.9.
 
   cudaPackages_12_6 =
     let
@@ -119,7 +122,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
@@ -142,7 +145,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
@@ -165,7 +168,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
@@ -188,7 +191,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
@@ -211,7 +214,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.10.0";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";

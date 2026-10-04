From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] cudaPackages.libcutensor: 2.3.1 -> 2.8.1
Date: Sun, 04 Oct 2026 14:24:36 +0000
Message-ID: <570160.patch.924723dc4769@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/924723dc47695ec24305a39b36e3e22d14e6fc7a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcutensorMp (beta since 2.4.0) links against libcudart and libnccl.

Changelog: https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cutensor/redistrib_2.3.1.json   | 57 -------------------
 .../manifests/cutensor/redistrib_2.8.1.json   | 57 +++++++++++++++++++
 .../cuda-modules/packages/libcutensor.nix     | 10 +++-
 pkgs/top-level/cuda-packages.nix              | 16 +++---
 4 files changed, 74 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.3.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.8.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.3.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.3.1.json
deleted file mode 100644
index 2a00c57e23b0..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.3.1.json
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-    "release_date": "2025-09-04",
-    "release_label": "2.3.1",
-    "release_product": "cutensor",
-    "libcutensor": {
-        "name": "NVIDIA cuTENSOR",
-        "license": "cuTensor",
-        "license_path": "libcutensor/LICENSE.txt",
-        "version": "2.3.1.0",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.3.1.0_cuda12-archive.tar.xz",
-                "sha256": "b1d7ad37b24cd66a446ae76ac33bd5125aa58007a604cb64fc9c014a8d685940",
-                "md5": "061f0d50d4642431d284bdd8ad9c45a4",
-                "size": "428900080"
-            },
-            "cuda13": {
-                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.3.1.0_cuda13-archive.tar.xz",
-                "sha256": "9cb1125f7de01ca319b5c72edeb7169b679b72beacc90354fb18a14056e24372",
-                "md5": "e94ea98ca6e88961a39d52da1c9470c7",
-                "size": "386539432"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.3.1.0_cuda12-archive.tar.xz",
-                "sha256": "f3763cdc7b03ca08e348efb6faa35d461537390ce7d059e279e415b33dad8291",
-                "md5": "048b99ec5a968df2dd2a3f6bd26d6f63",
-                "size": "427395404"
-            },
-            "cuda13": {
-                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.3.1.0_cuda13-archive.tar.xz",
-                "sha256": "2e4c24bd1621dac7497ca9edf90bfc5dbdcc38490dafd35821066f96f2934aef",
-                "md5": "05e13cda907130e2f77cf86bba05fa11",
-                "size": "385157096"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.3.1.0_cuda12-archive.zip",
-                "sha256": "8df4c1b856c40e72f41d5b92efee5729bf11f00a0e1e3afd546b0d35a360a6cb",
-                "md5": "3aae5e991b780b9c484a4f77883c84f8",
-                "size": "218109706"
-            },
-            "cuda13": {
-                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.3.1.0_cuda13-archive.zip",
-                "sha256": "8f933694164e310183fffa9cf27d4db43b6edb0fff53b5aa0ab23e705807ac12",
-                "md5": "d4a958abf9ba2f10234364a37302e1ee",
-                "size": "150006958"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.8.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.8.1.json
new file mode 100644
index 000000000000..9f3ee71273e1
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cutensor/redistrib_2.8.1.json
@@ -0,0 +1,57 @@
+{
+    "release_date": "2026-09-21",
+    "release_label": "2.8.1",
+    "release_product": "cutensor",
+    "libcutensor": {
+        "name": "NVIDIA cuTENSOR",
+        "license": "cuTensor",
+        "license_path": "libcutensor/LICENSE.txt",
+        "version": "2.8.1.0",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.8.1.0_cuda12-archive.tar.xz",
+                "sha256": "46dd5562fd7cc27fe89d07fd95ca006891680e835a6a30ea60579fb01f274690",
+                "md5": "6df55fa410e5185cfb283fecbe27a10c",
+                "size": "517566640"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/linux-x86_64/libcutensor-linux-x86_64-2.8.1.0_cuda13-archive.tar.xz",
+                "sha256": "03051950d98911ce21d977fd7ef697b6ff963b885df8844a326e25b9d400ae7a",
+                "md5": "b2f310627e9225a55c14cd450a80abf6",
+                "size": "457867668"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.8.1.0_cuda12-archive.tar.xz",
+                "sha256": "d2f2237b8e9db63189de6862b47f93f4ae76954033de81bcc8f67ea80c022e94",
+                "md5": "7a531848ea7c19edd06a5d357b89f07d",
+                "size": "516996236"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/linux-sbsa/libcutensor-linux-sbsa-2.8.1.0_cuda13-archive.tar.xz",
+                "sha256": "55e85748c2046e06838a125bd9b311339752afd0dfb73906e34f12397aceb475",
+                "md5": "4f02ec686d2d2e3dc28e71c63dcc5506",
+                "size": "456177460"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.8.1.0_cuda12-archive.zip",
+                "sha256": "62473d196a523887804d0e9b1fdc5adf3d31b32dc3d9416e0bb5420f60f3ace6",
+                "md5": "1cfab532ce9a71315184052d9a892ebe",
+                "size": "278268676"
+            },
+            "cuda13": {
+                "relative_path": "libcutensor/windows-x86_64/libcutensor-windows-x86_64-2.8.1.0_cuda13-archive.zip",
+                "sha256": "802f3b5dedc8f1d3e0eaa83e07d5ebdc0b93e8bc4a230a94a3bb124523f8b170",
+                "md5": "d2b3485c8ee3061a5056e03e665f4e34",
+                "size": "186703891"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index 5e95f0f1f97d..ef4e6455496c 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -4,6 +4,7 @@
   cuda_cudart,
   lib,
   libcublas,
+  nccl,
 }:
 buildRedist (finalAttrs: {
   redistName = "cutensor";
@@ -23,7 +24,14 @@ buildRedist (finalAttrs: {
     (lib.getLib libcublas)
   ]
   # For some reason, the 1.4.x release of cuTENSOR requires the cudart library.
-  ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (lib.getLib cuda_cudart) ];
+  ++ lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (lib.getLib cuda_cudart) ]
+  # libcutensorMp (beta since 2.4.0) links against libcudart and libnccl.
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "2.4") (
+    [ (lib.getLib cuda_cudart) ] ++ lib.optionals nccl.meta.available [ (lib.getLib nccl) ]
+  );
+
+  # NCCL is not available on all platforms (e.g., Jetson Orin); libcutensorMp is unusable without it.
+  autoPatchelfIgnoreMissingDeps = lib.optionals (!nccl.meta.available) [ "libnccl.so.2" ];
 
   meta = {
     description = "GPU-accelerated tensor linear algebra library for tensor contraction, reduction, and elementwise operations";
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index ce5030932215..63d84f9a448c 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -35,7 +35,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.6.3";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -62,7 +62,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -89,7 +89,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -120,7 +120,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -143,7 +143,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -166,7 +166,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -189,7 +189,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";
@@ -212,7 +212,7 @@ let
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
-      cutensor = "2.3.1";
+      cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.0.0.6";
       nvjpeg2000 = "0.9.0";

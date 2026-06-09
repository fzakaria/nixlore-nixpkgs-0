From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cudaPackages.tensorrt: Add 11.0.0 TensorRT release manifest
Date: Tue, 09 Jun 2026 15:16:42 +0000
Message-ID: <529978.patch.28fe7e37e209@nixpkgs.nixlore.dev>
In-Reply-To: <529978@nixpkgs.nixlore.dev>
References: <529978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529978/commits/28fe7e37e209c077366d59e5fcc8f59c070adf3f
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manifests/tensorrt/redistrib_11.0.0.json  | 37 +++++++++++++++++++
 .../cuda-modules/packages/tensorrt.nix        |  2 +-
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json
new file mode 100644
index 000000000000..baedba40c156
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json
@@ -0,0 +1,37 @@
+
+{
+    "release_date": "2026-05-26",
+    "release_label": "11.0.0",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.0.0.114",
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+         "cuda13": {
+            "md5": "2e7da5837d01e2241417807c9b5a4c94",
+            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-aarch64-cuda-13.2-Release-external.tar.zst",
+            "sha256": "64dc3c9668f84f9765856aaa3a58d60e8eaca583d16027cce581b53ff11bf9da",
+            "size": "2488916774"
+          }
+        },
+        "linux-x86_64": {
+          "cuda12": {
+            "md5": "81645a39fd79679a4409c1030218f0e0",
+            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
+            "sha256": "dc31c95dcadff91f57205ca82e0623f01912c0419d8b3154f5285ca4b76fbdac",
+            "size": "3454651633"
+          },
+          "cuda13": {
+            "md5": "7c82fb6cb93fad01dba05f9be3314f0d",
+            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-x86_64-cuda-13.2-Release-external.tar.zst",
+            "sha256": "ba9ce9c39da5b202bf1a3653002d66fa94e9dbfe5678a1f9fb4d931e6ba5c657",
+            "size": "3649471156"
+          }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index db14dfca9a06..8132098ff3ed 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -46,7 +46,7 @@ buildRedist (
     ++ optionals (tensorrtOlder "10.14.1") [
       "samples"
     ]
-    ++ [
+    ++ optionals (tensorrtOlder "11.0.0") [
       "static"
       # "stubs" removed in postInstall
     ];

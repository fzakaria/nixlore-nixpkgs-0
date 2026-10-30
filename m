From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] cudaPackages.libnvtiff: 0.8.0 -> 0.9.0
Date: Fri, 30 Oct 2026 20:00:32 +0000
Message-ID: <581112.patch.684efb784384@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/684efb7843845ccfb36805dd566667cf5d4f0584
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.9.0 fixes CVE-2025-33262 and requires nvCOMP 6.0 or newer, which every
package set uses.

Changelog: https://docs.nvidia.com/cuda/nvtiff/releasenotes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/nvtiff/redistrib_0.8.0.json     | 65 -------------------
 .../manifests/nvtiff/redistrib_0.9.0.json     | 65 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 ++---
 3 files changed, 73 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.9.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json
deleted file mode 100644
index 163f8d6458b4..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.8.0.json
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-    "release_date": "2026-07-08",
-    "release_label": "0.8.0",
-    "release_product": "nvtiff",
-    "libnvtiff": {
-        "version": "0.8.0.82",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.8.0.82_cuda12-archive.tar.xz",
-                "sha256": "3f1093d321814d6f6264e1dc0a5fc4a799487a68c482ee29d61a924004d06f25",
-                "md5": "e4aecfab580f6c2ed53e00f8ae2db854",
-                "size": "3406288"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.8.0.82_cuda13-archive.tar.xz",
-                "sha256": "619422df0b6fe20282eda842cbba066cc2deb2ed95a87624325f0003984d69bc",
-                "md5": "9b2f7fa4b8fdce112c0b4106bfdd9d22",
-                "size": "2373232"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.8.0.82_cuda12-archive.tar.xz",
-                "sha256": "dea9cb0c4c4c5d20feed219854b2a62e4e73b16e9a95e554613b2c80c07e95ad",
-                "md5": "bda6dbf8a30f5661d2a6c0b8fabd76a3",
-                "size": "3264968"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.8.0.82_cuda13-archive.tar.xz",
-                "sha256": "30573605058e652495ee0a3079570d7ed13ed5530f294f49ea21ac572143a7b2",
-                "md5": "f7d2338af735b4300b84102226849674",
-                "size": "2518992"
-            }
-        },
-        "name": "NVIDIA nvTIFF",
-        "license": "nvTIFF",
-        "license_path": "libnvtiff/LICENSE.txt",
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.8.0.82_cuda12-archive.zip",
-                "sha256": "8290e27bdcf2fbf8239269d46eabaa0ecddde51dcd86a9cb2648a3b5824ea551",
-                "md5": "c1399ce189765d7dd69087027faf62ad",
-                "size": "3770572"
-            },
-            "cuda13": {
-                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.8.0.82_cuda13-archive.zip",
-                "sha256": "7741f81fccbfc1702ae9eff00684222a778168b9149d5e24897d4710e3776a0c",
-                "md5": "1445d98326435289b0ffff2bdeae96d3",
-                "size": "1883708"
-            }
-        },
-        "linux-aarch64": {
-            "cuda12": {
-                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.8.0.82_cuda12-archive.tar.xz",
-                "sha256": "fe76586d093df036488374743512913efdb789b1a559c01cf064674797bd1222",
-                "md5": "879186c47f96500b17c0caf810ed65d9",
-                "size": "2001868"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.9.0.json b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.9.0.json
new file mode 100644
index 000000000000..2e801e4e6397
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvtiff/redistrib_0.9.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-10-29",
+    "release_label": "0.9.0",
+    "release_product": "nvtiff",
+    "libnvtiff": {
+        "name": "NVIDIA nvTIFF library",
+        "version": "0.9.0.86",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.9.0.86_cuda12-archive.tar.xz",
+                "sha256": "f604bdc3100260ab36c5bb555a7b3dec5233361c5ede64caf8cc22c21b0a62d2",
+                "md5": "0c6bb7af589261b84ac7e656e288f5ee",
+                "size": "3509456"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/linux-x86_64/libnvtiff-linux-x86_64-0.9.0.86_cuda13-archive.tar.xz",
+                "sha256": "1752eea376c9e37eb5a6a837ba401756edb0f72d042bd337701707f350629351",
+                "md5": "2de127cd1961949ea3561f1fda1678b9",
+                "size": "2491928"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.9.0.86_cuda12-archive.tar.xz",
+                "sha256": "248a62511d1416b29a699355e754d163994d5fb4d89395e898663af46bc28edf",
+                "md5": "dca77bc278367ba4729dc86c6e101eb8",
+                "size": "3364772"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/linux-sbsa/libnvtiff-linux-sbsa-0.9.0.86_cuda13-archive.tar.xz",
+                "sha256": "1b75c11d78c0a3f50d45745e78bde5c9872ca05c6b2b9c9bcc59185a4a70c187",
+                "md5": "05dc3743e7152db7c9ab5fa01243e985",
+                "size": "2653528"
+            }
+        },
+        "license": "nvTIFF",
+        "license_path": "libnvtiff/LICENSE.txt",
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.9.0.86_cuda12-archive.zip",
+                "sha256": "1d9b705d9f1bdd1588a0db82d01402284eda73d8a2f319c13a3e006f82864c74",
+                "md5": "fe918e7d88473e271c893d8c274c5222",
+                "size": "3796460"
+            },
+            "cuda13": {
+                "relative_path": "libnvtiff/windows-x86_64/libnvtiff-windows-x86_64-0.9.0.86_cuda13-archive.zip",
+                "sha256": "2a0cf18a0a7bcea84caacb4066c565a5c92586066c559113258808d491eee225",
+                "md5": "1f60965da936269a3290f44a51df10d8",
+                "size": "1973551"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libnvtiff/linux-aarch64/libnvtiff-linux-aarch64-0.9.0.86_cuda12-archive.tar.xz",
+                "sha256": "38154564908c77228c448040bc5ed91518fc2d853a34da7bfc97052aa68972e2",
+                "md5": "1720ddd22f86a9f96cf7693a8743004c",
+                "size": "2081596"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 3aaee714be18..dce8d38c5503 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -64,7 +64,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
         "10.7.0"
@@ -89,7 +89,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
         "10.7.0"
@@ -114,7 +114,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt =
       if hasJetsonCudaCapability then
         "10.7.0"
@@ -139,7 +139,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
 
@@ -157,7 +157,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
 
@@ -176,7 +176,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 
@@ -195,7 +195,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 
@@ -214,7 +214,7 @@ let
     nvcomp = "6.0.0";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.5";
-    nvtiff = "0.8.0";
+    nvtiff = "0.9.0";
     tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 in

From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] cudaPackages.mathdx: 26.06.1 -> 26.10.0
Date: Fri, 30 Oct 2026 20:00:34 +0000
Message-ID: <581112.patch.cfa70155cd74@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/cfa70155cd74e996211d11cf1b53af0aec9f8b7f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MathDx 26.10.0 supports CUDA 13.0 and newer, like 26.06.1, so CUDA 12
package sets keep 25.06.1.

Its cuBLASDx performance guide adds a helper script that isn't
executable, so patchShebangs leaves its `#!/usr/bin/env python3`, which
the FHS reference check rejects. It is run as `python3 suggest_tile.py`,
so drop the shebang.

Changelog: https://docs.nvidia.com/cuda/mathdx/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cublasdx/README.md            |  4 ++--
 .../manifests/cublasdx/redistrib_26.06.1.json     | 15 ---------------
 .../manifests/cublasdx/redistrib_26.10.0.json     | 15 +++++++++++++++
 pkgs/development/cuda-modules/packages/mathdx.nix |  6 ++++++
 pkgs/top-level/cuda-packages.nix                  | 10 +++++-----
 5 files changed, 28 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.10.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
index e2d86c734640..954b49c7abc3 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/README.md
@@ -9,10 +9,10 @@ directory, but without a redistributable manifest, so these manifests are made b
 CUDA major version with one archive for all platforms, which is listed under `linux-all`: 25.06.1 is the last release
 for CUDA 12 (12.6.3 and newer), and 26.x supports CUDA 13.0 and newer.
 
-Construct an entry from the archive's relative path, e.g. `cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz`:
+Construct an entry from the archive's relative path, e.g. `cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz`:
 
 ```console
-$ url=https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz
+$ url=https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz
 $ path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
 $ sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
 ```
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
deleted file mode 100644
index 0b5686737a95..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.06.1.json
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  "release_label": "26.06.1",
-  "release_product": "mathdx",
-  "mathdx": {
-    "name": "NVIDIA MathDx",
-    "license": "MathDx",
-    "version": "26.06.1",
-    "linux-all": {
-      "md5": "2ea075c221b979afdaa8b5fd6d1b6527",
-      "relative_path": "cublasdx/cuda13/nvidia-mathdx-26.06.1-cuda13.tar.gz",
-      "sha256": "59a9233db34b75568acbcc5284e6cefe6fad5577ee644f85044971d62eeea353",
-      "size": "37377287"
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.10.0.json
new file mode 100644
index 000000000000..e3b240c5f044
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasdx/redistrib_26.10.0.json
@@ -0,0 +1,15 @@
+{
+  "release_label": "26.10.0",
+  "release_product": "mathdx",
+  "mathdx": {
+    "name": "NVIDIA MathDx",
+    "license": "MathDx",
+    "version": "26.10.0",
+    "linux-all": {
+      "md5": "1cca694b5afd75746c73052eaadd771c",
+      "relative_path": "cublasdx/cuda13/nvidia-mathdx-26.10.0-cuda13.tar.gz",
+      "sha256": "09c24eea52010b494ad786cfa2bdbbae24906aa75ca8e85dbb0730a5a647688a",
+      "size": "39289739"
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/packages/mathdx.nix b/pkgs/development/cuda-modules/packages/mathdx.nix
index 9cdc6af5e075..96c69d1675f0 100644
--- a/pkgs/development/cuda-modules/packages/mathdx.nix
+++ b/pkgs/development/cuda-modules/packages/mathdx.nix
@@ -73,8 +73,14 @@ buildRedist (finalAttrs: {
 
   # cuFFTDx's example Makefiles expect a CUDA Toolkit in /usr/local/cuda; the examples also build with CMake, as in the
   # gpuCheck.
+  # cuBLASDx's performance guide helper is not executable, so patchShebangs leaves its /usr/bin/env shebang, which the
+  # FHS reference check rejects; its usage is `python3 suggest_tile.py`, so drop the shebang.
   postPatch = ''
     find example -name Makefile -print -delete
+  ''
+  + lib.optionalString (lib.versionAtLeast finalAttrs.version "26.10") ''
+    substituteInPlace example/cublasdx/performance_guide/suggest_tile.py \
+      --replace-fail '#!/usr/bin/env python3' ""
   '';
 
   # Don't strip the x86_64 static libraries.
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index c2b4fb2d2f87..4e0c3914d30b 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -126,7 +126,7 @@ let
 
   cudaPackages_13_0 = mkCudaPackages {
     cublas = "13.1.2";
-    cublasdx = "26.06.1";
+    cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.0.3";
     cudnn = "9.27.0";
@@ -144,7 +144,7 @@ let
   };
 
   cudaPackages_13_1 = mkCudaPackages {
-    cublasdx = "26.06.1";
+    cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.1.2";
     cudnn = "9.27.0";
@@ -163,7 +163,7 @@ let
 
   cudaPackages_13_2 = mkCudaPackages {
     cublas = "13.4.3";
-    cublasdx = "26.06.1";
+    cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.2.2";
     cudnn = "9.27.0";
@@ -182,7 +182,7 @@ let
 
   cudaPackages_13_3 = mkCudaPackages {
     cublas = "13.6.3";
-    cublasdx = "26.06.1";
+    cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.3.1";
     cudnn = "9.27.0";
@@ -201,7 +201,7 @@ let
 
   cudaPackages_13_4 = mkCudaPackages {
     cublas = "13.8.2";
-    cublasdx = "26.06.1";
+    cublasdx = "26.10.0";
     cublasmp = "0.11.0";
     cuda = "13.4.3";
     cudnn = "9.27.0";

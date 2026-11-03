From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_compat: add redist to support CUDA>=13.4
Date: Tue, 03 Nov 2026 00:10:32 +0000
Message-ID: <582479.patch.1bb3e1c1597e@nixpkgs.nixlore.dev>
In-Reply-To: <582479@nixpkgs.nixlore.dev>
References: <582479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582479/commits/1bb3e1c1597e873915a51404a0a7ca4b9e3bb974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/cuda-modules/README.md       | 26 ++++++++++++----
 .../_cuda/db/bootstrap/redist.nix             |  2 +-
 .../_cuda/manifests/nvidia-driver/README.md   | 19 ++++++++++++
 .../nvidia-driver/redistrib_615.71.10.json    | 30 +++++++++++++++++++
 .../cuda-modules/packages/cuda_compat.nix     |  7 ++++-
 pkgs/top-level/cuda-packages.nix              |  3 ++
 6 files changed, 79 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_615.71.10.json

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index e4cf737e9f9c..d1e80f191000 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -53,12 +53,26 @@ not straightforward to include. These packages are:
 available as `cudaPackages.cuda_compat`, is a component which makes it possible
 to run applications built against a newer CUDA toolkit (for example CUDA 12) on
 a machine with an older CUDA driver (for example CUDA 11), which isn't possible
-out of the box. At the time of writing, CUDA Compatibility is only available on
-the Nvidia Jetson architecture, but Nvidia might release support for more
-architectures in the future.
-
-As CUDA Compatibility strictly increases the range of supported applications, we
-try our best to enable it by default on supported platforms.
+out of the box. It is available on `linux-x86_64` and `linux-sbsa` (datacenter
+GPUs only), and on Jetson. It must be enabled with
+`config.enableCudaDriverCompat = true`.
+
+#### Source
+
+Up to CUDA 13.3, `cuda_compat` is part of the CUDA manifest. Starting with CUDA
+13.4, NVIDIA only lists `cuda_compat_orin` (Jetson) there, and publishes
+`cuda_compat` under the `nvidia-driver` redistributable directory instead:
+
+```
+https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/<redistSystem>/cuda_compat-<redistSystem>-<driverVersion>_cuda<major.minor>-archive.tar.xz
+```
+
+The driver manifests do not list these archives, so we maintain hand-made
+manifests in [`_cuda/manifests/nvidia-driver`](./_cuda/manifests/nvidia-driver/README.md).
+Package sets select one with the `nvidia-driver` key in
+[cuda-packages.nix](../../top-level/cuda-packages.nix), and `cuda_compat` uses
+it when the CUDA manifest has no `cuda_compat` entry. We pick the latest driver
+release built for each CUDA release (e.g. 615.71.10 for CUDA 13.4).
 
 #### Functioning
 
diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
index efb9332a7fc4..df8f58916889 100644
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/redist.nix
@@ -21,7 +21,7 @@
     "cutensor"
     "nppplus"
     "nvcomp"
-    # "nvidia-driver",  # NOTE: Some of the earlier manifests don't follow our scheme.
+    "nvidia-driver" # NOTE: only cuda_compat (CUDA 13.4+); the manifests are made by hand
     "nvjpeg2000"
     "nvpl"
     "nvtiff"
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
new file mode 100644
index 000000000000..1e4e9e7a4813
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/README.md
@@ -0,0 +1,19 @@
+# nvidia-driver
+
+Link: <https://developer.download.nvidia.com/compute/nvidia-driver/redist/>
+
+Requirements: <https://docs.nvidia.com/deploy/cuda-compatibility/>
+
+Starting with CUDA 13.4, NVIDIA no longer lists `cuda_compat` in the CUDA redistributable manifest, and publishes it
+under the `nvidia-driver` redistributable directory instead. The driver manifests (e.g. `redistrib_615.71.10.json`)
+do not list it either, so these manifests are made by hand and only contain `cuda_compat`. They are named after the
+driver version, and each archive is built for a single CUDA release, recorded as its `cuda_variant`.
+
+Construct an entry from the archive's relative path, e.g.
+`cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz`:
+
+```console
+$ url=https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz
+$ path="$(nix store prefetch-file --json "$url" | jq -r .storePath)"
+$ sha256sum "$path"; md5sum "$path"; stat -c %s "$path"
+```
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_615.71.10.json b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_615.71.10.json
new file mode 100644
index 000000000000..fec5d67f24a8
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nvidia-driver/redistrib_615.71.10.json
@@ -0,0 +1,30 @@
+{
+  "release_date": "2026-10-19",
+  "release_label": "615.71.10",
+  "release_product": "nvidia-driver",
+  "cuda_compat": {
+    "name": "CUDA Forward Compatability",
+    "license": "NVIDIA Driver",
+    "license_path": "cuda_compat/LICENSE.txt",
+    "version": "615.71.10",
+    "linux-x86_64": {
+      "cuda13.4": {
+        "relative_path": "cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-615.71.10_cuda13.4-archive.tar.xz",
+        "sha256": "05c32b72f6e5955f20f78d6014977fd6bca2e26e53f316ed9f63460b158cf663",
+        "md5": "3179b5d0fdaf037086aa6f86d72b9033",
+        "size": "103954308"
+      }
+    },
+    "cuda_variant": [
+      "13.4"
+    ],
+    "linux-sbsa": {
+      "cuda13.4": {
+        "relative_path": "cuda_compat/linux-sbsa/cuda_compat-linux-sbsa-615.71.10_cuda13.4-archive.tar.xz",
+        "sha256": "9009407b5735cc8f3d4aeef8b53f4081205171791c34958bd3addeb911e26d0f",
+        "md5": "c08022810f09d2a1399e7bdf24f45291",
+        "size": "94635132"
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 4e6f0aab18db..1d11788cf548 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -2,11 +2,14 @@
   buildRedist,
   config,
   lib,
+  manifests,
   openssl,
   stdenv,
 }:
 buildRedist {
-  redistName = "cuda";
+  # Starting with CUDA 13.4, cuda_compat is no longer in the CUDA manifest but in the driver redist.
+  # See ../_cuda/manifests/nvidia-driver/README.md
+  redistName = if manifests.cuda ? cuda_compat then "cuda" else "nvidia-driver";
   pname = "cuda_compat";
 
   # NOTE: Using multiple outputs with symlinks causes build cycles.
@@ -31,6 +34,8 @@ buildRedist {
   meta = {
     description = "Provides minor version forward compatibility for the CUDA runtime";
     homepage = "https://docs.nvidia.com/deploy/cuda-compatibility";
+    # Keep the license independent of where the archive is fetched from.
+    license = lib.licenses.nvidiaCudaRedist;
     problems = lib.optionalAttrs (!config.enableCudaDriverCompat) {
       cuda-compat-disabled = {
         kind = "broken";
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4e0c3914d30b..574253257a4b 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -49,6 +49,8 @@ let
   #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
   #   - 0.8.x supports CUDA 12.9 and newer, so we keep 0.7.1 for CUDA 12.8.
   #   - NVIDIA dropped CUDA 12 support with 0.9.0, so we keep 0.8.1 for CUDA 12.9.
+  # - nvidia-driver: only provides cuda_compat, which left the CUDA manifest with CUDA 13.4. We use the latest driver
+  #   release built for each CUDA release. Older CUDA releases keep the cuda_compat from their CUDA manifest.
 
   cudaPackages_12_6 = mkCudaPackages {
     cublasdx = "25.06.1";
@@ -212,6 +214,7 @@ let
     cutensor = "2.8.1";
     nppplus = "0.10.0";
     nvcomp = "6.0.0";
+    nvidia-driver = "615.71.10";
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";

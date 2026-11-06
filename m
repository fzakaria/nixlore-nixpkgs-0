From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.torch-bin: 2.14.1 -> 2.15.0
Date: Fri, 06 Nov 2026 23:16:36 +0000
Message-ID: <584198.patch.e4f831714044@nixpkgs.nixlore.dev>
In-Reply-To: <584198@nixpkgs.nixlore.dev>
References: <584198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584198/commits/e4f831714044f7e6ca0415bf8a8e3b816a97f436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/pytorch/compare/v2.14.1...v2.15.0

Changelog: https://github.com/pytorch/pytorch/releases/tag/v2.15.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../torch/bin/binary-hashes.nix               | 89 ++++++++-----------
 .../python-modules/torch/bin/default.nix      |  3 +-
 .../python-modules/torch/bin/prefetch.sh      |  5 +-
 3 files changed, 39 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/binary-hashes.nix b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
index cd1dfca217fb..7ee27594a45e 100644
--- a/pkgs/development/python-modules/torch/bin/binary-hashes.nix
+++ b/pkgs/development/python-modules/torch/bin/binary-hashes.nix
@@ -7,81 +7,66 @@
 
 version:
 builtins.getAttr version {
-  "2.14.1" = {
-    x86_64-linux-310 = {
-      name = "torch-2.14.1+cu130-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-UkA5vuH9t+lvlDdoM1upZKitKn1eQVJdptxIl64n7RY=";
-    };
+  "2.15.0" = {
     x86_64-linux-311 = {
-      name = "torch-2.14.1+cu130-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-kCO2pThxTjcP6eAn/CDFxgC743WbedmhpvB+c8QNuNA=";
+      name = "torch-2.15.0+cu132-cp311-cp311-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu132/torch-2.15.0%2Bcu132-cp311-cp311-manylinux_2_28_x86_64.whl";
+      hash = "sha256-6unuzm2v5oi7x6/WiXgbd3eAOMkEO6riHAhCYavk9a0=";
     };
     x86_64-linux-312 = {
-      name = "torch-2.14.1+cu130-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-U1myVaxowMq7gpOVKzjgDw0aVwgVzYfxm2GvcCwHFBA=";
+      name = "torch-2.15.0+cu132-cp312-cp312-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu132/torch-2.15.0%2Bcu132-cp312-cp312-manylinux_2_28_x86_64.whl";
+      hash = "sha256-hJNkhO0KLlX8ifKcflgL4u/0+0ycLEbIiEnPgGIoH5Y=";
     };
     x86_64-linux-313 = {
-      name = "torch-2.14.1+cu130-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-OnjqCk1mBcHjUbM6uKq+RN24FSOc7ADMb4VVXSbApaU=";
+      name = "torch-2.15.0+cu132-cp313-cp313-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu132/torch-2.15.0%2Bcu132-cp313-cp313-manylinux_2_28_x86_64.whl";
+      hash = "sha256-foj2P2eyXriJ7aSP6Gw7YU9n8i/uzbWEHyF5mqYHbU4=";
     };
     x86_64-linux-314 = {
-      name = "torch-2.14.1+cu130-cp314-cp314-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torch-2.14.1%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
-      hash = "sha256-Ugb6gxY6px3AGGY3sqouw/txFIkgOf3ePJG/VwvSO6g=";
-    };
-    aarch64-darwin-310 = {
-      name = "torch-2.14.1-cp310-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp310-cp310-macosx_14_0_arm64.whl";
-      hash = "sha256-46wKhi8egaI70rn/l5wYmiFU5zHAbUxTC/vyZC/wHd8=";
+      name = "torch-2.15.0+cu132-cp314-cp314-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu132/torch-2.15.0%2Bcu132-cp314-cp314-manylinux_2_28_x86_64.whl";
+      hash = "sha256-WT401aVy5DprpRaehRwe7bSqq0P1M4olfwv7MCQqlfw=";
     };
     aarch64-darwin-311 = {
-      name = "torch-2.14.1-cp311-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp311-cp311-macosx_14_0_arm64.whl";
-      hash = "sha256-ewZwtUXxtzKjIZlm5nBLJzmKMqdkvHzOBl5AsULc+KE=";
+      name = "torch-2.15.0-cp311-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0-cp311-cp311-macosx_14_0_arm64.whl";
+      hash = "sha256-6Ai2PWFqQ7Mm4aVnfUWi5bq+eoziftsD3bSOfdm21mM=";
     };
     aarch64-darwin-312 = {
-      name = "torch-2.14.1-cp312-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp312-cp312-macosx_14_0_arm64.whl";
-      hash = "sha256-nPMILSVWDvse75IYcVlSJ8DPMFq7d2HKRba5iO9s3UU=";
+      name = "torch-2.15.0-cp312-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0-cp312-cp312-macosx_14_0_arm64.whl";
+      hash = "sha256-WT5f0MIEKEiQ0cPf9kO+NOVJ4dJFI+E0AlEPlg1NpDg=";
     };
     aarch64-darwin-313 = {
-      name = "torch-2.14.1-cp313-none-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp313-cp313-macosx_14_0_arm64.whl";
-      hash = "sha256-gnYsdScHnx4Xp3FoQ2LtUUAOO8cpQt8wIX5A8nxoFtc=";
+      name = "torch-2.15.0-cp313-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0-cp313-cp313-macosx_14_0_arm64.whl";
+      hash = "sha256-++/XO1IdPHXFodfHcFayxjObgUaNFNTjPFX1JUGKWFU=";
     };
     aarch64-darwin-314 = {
-      name = "torch-2.14.1-cp314-cp314-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1-cp314-cp314-macosx_14_0_arm64.whl";
-      hash = "sha256-F7Mv1oq+lCnZNsZDV54kRl5xdKBsFou/zAE5WogbyK8=";
-    };
-    aarch64-linux-310 = {
-      name = "torch-2.14.1+cpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-uGn+k1jJDdgtAtuJrviXKd+TqJpIt8PiGncZq/VVhrM=";
+      name = "torch-2.15.0-cp314-cp314-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0-cp314-cp314-macosx_14_0_arm64.whl";
+      hash = "sha256-DSstlnT6C5s/UOgyMaplRaCxnkN6UvCvk5oiT6qkVRU=";
     };
     aarch64-linux-311 = {
-      name = "torch-2.14.1+cpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-NqA6P4fsh1yjnI4p7MuvD8cEYF94o/fxefFXBIw8OV4=";
+      name = "torch-2.15.0+cpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
+      hash = "sha256-l9xrCny60hCeYV2j6sA99ibGHoIelIZDiwJIuolheMY=";
     };
     aarch64-linux-312 = {
-      name = "torch-2.14.1+cpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-KvZJmUs23/xicXXD8wbZ5ROjCbWNRhmscQdXdhMzZFQ=";
+      name = "torch-2.15.0+cpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
+      hash = "sha256-dZQdQpqvRFC802Q0XXZ34tVKrUWzj7/LHAVSRQpunEA=";
     };
     aarch64-linux-313 = {
-      name = "torch-2.14.1+cpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-eDo97BDScuQO0/GgXsIoQAMA0yKbj3UhqTJ2RfrohkY=";
+      name = "torch-2.15.0+cpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
+      hash = "sha256-qzWHWxWsU2pkXhZbKWMA/tcd97Ty3brkDHJasI8KXng=";
     };
     aarch64-linux-314 = {
-      name = "torch-2.14.1+cpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torch-2.14.1%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      hash = "sha256-9WzSOjvwA7++09oGRboJs8zGbAovKscmqbmPNODkkm8=";
+      name = "torch-2.15.0+cpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torch-2.15.0%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
+      hash = "sha256-Ab3H0pHj9rXAPPctihcYpQEtn61fOA5ntWOwp2WSBVo=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index 52bbf0a7ee03..e8bb71ce1f07 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -38,7 +38,7 @@ let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "2.14.1";
+  version = "2.15.0";
   cuda-bindings' = cuda-bindings.override { inherit cudaPackages; };
 in
 buildPythonPackage {
@@ -83,7 +83,6 @@ buildPythonPackage {
       libcublas
       libcufft
       libcufile
-      libcurand
       libcusolver
       libcusparse
       libcusparse_lt
diff --git a/pkgs/development/python-modules/torch/bin/prefetch.sh b/pkgs/development/python-modules/torch/bin/prefetch.sh
index 8d9ae2e1367f..8d58292d493c 100755
--- a/pkgs/development/python-modules/torch/bin/prefetch.sh
+++ b/pkgs/development/python-modules/torch/bin/prefetch.sh
@@ -5,23 +5,20 @@ set -eou pipefail
 
 version=$1
 
-linux_cuda_version="cu130"
+linux_cuda_version="cu132"
 linux_cuda_bucket="https://download.pytorch.org/whl/${linux_cuda_version}"
 linux_cpu_bucket="https://download.pytorch.org/whl/cpu"
 darwin_bucket="https://download.pytorch.org/whl/cpu"
 
 url_and_key_list=(
-  "x86_64-linux-310 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp310-cp310-manylinux_2_28_x86_64.whl torch-${version}+${linux_cuda_version}-cp310-cp310-linux_x86_64.whl"
   "x86_64-linux-311 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp311-cp311-manylinux_2_28_x86_64.whl torch-${version}+${linux_cuda_version}-cp311-cp311-linux_x86_64.whl"
   "x86_64-linux-312 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp312-cp312-manylinux_2_28_x86_64.whl torch-${version}+${linux_cuda_version}-cp312-cp312-linux_x86_64.whl"
   "x86_64-linux-313 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp313-cp313-manylinux_2_28_x86_64.whl torch-${version}+${linux_cuda_version}-cp313-cp313-linux_x86_64.whl"
   "x86_64-linux-314 $linux_cuda_bucket/torch-${version}%2B${linux_cuda_version}-cp314-cp314-manylinux_2_28_x86_64.whl torch-${version}+${linux_cuda_version}-cp314-cp314-linux_x86_64.whl"
-  "aarch64-darwin-310 $darwin_bucket/torch-${version}-cp310-cp310-macosx_14_0_arm64.whl torch-${version}-cp310-none-macosx_14_0_arm64.whl"
   "aarch64-darwin-311 $darwin_bucket/torch-${version}-cp311-cp311-macosx_14_0_arm64.whl torch-${version}-cp311-none-macosx_14_0_arm64.whl"
   "aarch64-darwin-312 $darwin_bucket/torch-${version}-cp312-cp312-macosx_14_0_arm64.whl torch-${version}-cp312-none-macosx_14_0_arm64.whl"
   "aarch64-darwin-313 $darwin_bucket/torch-${version}-cp313-cp313-macosx_14_0_arm64.whl torch-${version}-cp313-none-macosx_14_0_arm64.whl"
   "aarch64-darwin-314 $darwin_bucket/torch-${version}-cp314-cp314-macosx_14_0_arm64.whl torch-${version}-cp314-cp314-macosx_14_0_arm64.whl"
-  "aarch64-linux-310 $linux_cpu_bucket/torch-${version}%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl torch-${version}+cpu-cp310-cp310-manylinux_2_28_aarch64.whl"
   "aarch64-linux-311 $linux_cpu_bucket/torch-${version}%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl torch-${version}+cpu-cp311-cp311-manylinux_2_28_aarch64.whl"
   "aarch64-linux-312 $linux_cpu_bucket/torch-${version}%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl torch-${version}+cpu-cp312-cp312-manylinux_2_28_aarch64.whl"
   "aarch64-linux-313 $linux_cpu_bucket/torch-${version}%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl torch-${version}+cpu-cp313-cp313-manylinux_2_28_aarch64.whl"

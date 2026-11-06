From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.torchvision-bin: 0.29.1 -> 0.29.2
Date: Fri, 06 Nov 2026 23:16:37 +0000
Message-ID: <584198.patch.21d66d182256@nixpkgs.nixlore.dev>
In-Reply-To: <584198@nixpkgs.nixlore.dev>
References: <584198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584198/commits/21d66d182256be2c235aa5f6eef0118caa5c54c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/vision/compare/v0.29.1...v0.29.2

Changelog: https://github.com/pytorch/vision/releases/tag/v0.29.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torchvision/bin.nix        |  5 +-
 .../torchvision/binary-hashes.nix             | 90 ++++---------------
 .../python-modules/torchvision/prefetch.sh    | 20 +----
 3 files changed, 21 insertions(+), 94 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
index 5668e09df040..1e1d89d6fd2a 100644
--- a/pkgs/development/python-modules/torchvision/bin.nix
+++ b/pkgs/development/python-modules/torchvision/bin.nix
@@ -19,10 +19,9 @@
 }:
 
 let
-  pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
-  version = "0.29.1";
+  version = "0.29.2";
 in
 buildPythonPackage {
   pname = "torchvision";
@@ -30,7 +29,7 @@ buildPythonPackage {
   format = "wheel";
   __structuredAttrs = true;
 
-  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
+  src = fetchurl srcs.${stdenv.system} or unsupported;
 
   disabled = pythonAtLeast "3.15";
 
diff --git a/pkgs/development/python-modules/torchvision/binary-hashes.nix b/pkgs/development/python-modules/torchvision/binary-hashes.nix
index 972228f14780..812b6773a9cd 100644
--- a/pkgs/development/python-modules/torchvision/binary-hashes.nix
+++ b/pkgs/development/python-modules/torchvision/binary-hashes.nix
@@ -7,81 +7,21 @@
 
 version:
 builtins.getAttr version {
-  "0.29.1" = {
-    x86_64-linux-310 = {
-      name = "torchvision-0.29.1-cp310-cp310-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp310-cp310-manylinux_2_28_x86_64.whl";
-      hash = "sha256-MP/hPCBfGzVU3AxSfLy9N+9uCe7kpFtboLvjM2792gE=";
-    };
-    x86_64-linux-311 = {
-      name = "torchvision-0.29.1-cp311-cp311-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp311-cp311-manylinux_2_28_x86_64.whl";
-      hash = "sha256-tNeSF/jqZ1ikWOPu1marryVuJ3u84d6r3Uyn5pz3SfY=";
-    };
-    x86_64-linux-312 = {
-      name = "torchvision-0.29.1-cp312-cp312-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp312-cp312-manylinux_2_28_x86_64.whl";
-      hash = "sha256-zmtR1f+tQesdIv9hyzBEFalcG/pDHcAKgMjs4Ggiw7c=";
-    };
-    x86_64-linux-313 = {
-      name = "torchvision-0.29.1-cp313-cp313-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp313-cp313-manylinux_2_28_x86_64.whl";
-      hash = "sha256-R/AArLJEmygdQ3B8kBFqMMf6ACx/e79pdrzCVi3VeHs=";
-    };
-    x86_64-linux-314 = {
-      name = "torchvision-0.29.1-cp314-cp314-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu130/torchvision-0.29.1%2Bcu130-cp314-cp314-manylinux_2_28_x86_64.whl";
-      hash = "sha256-pb2tZnAFwU5ELd95M8BI4CGDSvr0jmS5IMrra9HNfRU=";
-    };
-    aarch64-darwin-310 = {
-      name = "torchvision-0.29.1-cp310-cp310-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp310-cp310-macosx_14_0_arm64.whl";
-      hash = "sha256-nvjem0pHsA2+Cmo1u6IpB/hvCRre9Xp28VgVAtv8Wfg=";
-    };
-    aarch64-darwin-311 = {
-      name = "torchvision-0.29.1-cp311-cp311-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp311-cp311-macosx_14_0_arm64.whl";
-      hash = "sha256-iAwceJ/ZzcMc202+kGuMdL2Lm3BQnMn//muZatCg9lY=";
-    };
-    aarch64-darwin-312 = {
-      name = "torchvision-0.29.1-cp312-cp312-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp312-cp312-macosx_14_0_arm64.whl";
-      hash = "sha256-O2650vj+m5PZ03Y3dJ3zYe/u0TPZbd1QMYShtbErsn8=";
-    };
-    aarch64-darwin-313 = {
-      name = "torchvision-0.29.1-cp313-cp313-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp313-cp313-macosx_14_0_arm64.whl";
-      hash = "sha256-sLPedvLuVni3lQuplxz3LZxYh815k9theIVS83Fob+0=";
-    };
-    aarch64-darwin-314 = {
-      name = "torchvision-0.29.1-cp314-cp314-macosx_14_0_arm64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1-cp314-cp314-macosx_14_0_arm64.whl";
-      hash = "sha256-wzy9WWr6E8JN51Lq1DfrXaSChe/W3CoGVDlIghv95Xo=";
-    };
-    aarch64-linux-310 = {
-      name = "torchvision-0.29.1-cp310-cp310-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl";
-      hash = "sha256-DKn8x8NcoAaC4zonj7xZYjNVLlZBfiVIhhvN0CNmC1E=";
-    };
-    aarch64-linux-311 = {
-      name = "torchvision-0.29.1-cp311-cp311-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl";
-      hash = "sha256-4QAleqLNiEAIjTIcM48CZX+vQ9gC1HDdjct/9AA1U9I=";
-    };
-    aarch64-linux-312 = {
-      name = "torchvision-0.29.1-cp312-cp312-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl";
-      hash = "sha256-MFj4VeZQiTMOyYe4ysHM9eeibNR1+MqyBZe1V33ch2c=";
-    };
-    aarch64-linux-313 = {
-      name = "torchvision-0.29.1-cp313-cp313-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl";
-      hash = "sha256-8e91JBGgMddPeEiMLsk2GfDXWmx2JAm3pUGVkFRXjyw=";
-    };
-    aarch64-linux-314 = {
-      name = "torchvision-0.29.1-cp314-cp314-linux_aarch64.whl";
-      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.1%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl";
-      hash = "sha256-GSpG0cy4EYgQzvDDhS2Q9LpRYL/LCcZ0Bi03U7m5dxk=";
+  "0.29.2" = {
+    x86_64-linux = {
+      name = "torchvision-0.29.2-py3-none-linux_x86_64.whl";
+      url = "https://download.pytorch.org/whl/cu132/torchvision-0.29.2%2Bcu132-py3-none-manylinux_2_28_x86_64.whl";
+      hash = "sha256-n9cGyGAleZ59/sUDUTzZLxAIHzuZ8d1pmU4iAUBrghE=";
+    };
+    aarch64-darwin = {
+      name = "torchvision-0.29.2-py3-none-macosx_14_0_arm64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.2-py3-none-macosx_14_0_arm64.whl";
+      hash = "sha256-1BJJT/AR8kyISjz/0z66HLRaApnU4mweF1ET+dOz68c=";
+    };
+    aarch64-linux = {
+      name = "torchvision-0.29.2-py3-none-linux_aarch64.whl";
+      url = "https://download.pytorch.org/whl/cpu/torchvision-0.29.2%2Bcpu-py3-none-manylinux_2_28_aarch64.whl";
+      hash = "sha256-C+L4WTMBLLSH+ETHSDZlGRZT7oaE2onW0ONP1jw6Cog=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
index 78975139c8bf..095f25b01940 100755
--- a/pkgs/development/python-modules/torchvision/prefetch.sh
+++ b/pkgs/development/python-modules/torchvision/prefetch.sh
@@ -5,26 +5,14 @@ set -eou pipefail
 
 version=$1
 
-linux_cuda_version="cu130"
+linux_cuda_version="cu132"
 linux_bucket="https://download.pytorch.org/whl/${linux_cuda_version}"
 cpu_bucket="https://download.pytorch.org/whl/cpu"
 
 url_and_key_list=(
-  "x86_64-linux-310 $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-cp310-cp310-manylinux_2_28_x86_64.whl torchvision-${version}-cp310-cp310-linux_x86_64.whl"
-  "x86_64-linux-311 $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-cp311-cp311-manylinux_2_28_x86_64.whl torchvision-${version}-cp311-cp311-linux_x86_64.whl"
-  "x86_64-linux-312 $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-cp312-cp312-manylinux_2_28_x86_64.whl torchvision-${version}-cp312-cp312-linux_x86_64.whl"
-  "x86_64-linux-313 $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-cp313-cp313-manylinux_2_28_x86_64.whl torchvision-${version}-cp313-cp313-linux_x86_64.whl"
-  "x86_64-linux-314 $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-cp314-cp314-manylinux_2_28_x86_64.whl torchvision-${version}-cp314-cp314-linux_x86_64.whl"
-  "aarch64-darwin-310 $cpu_bucket/torchvision-${version}-cp310-cp310-macosx_14_0_arm64.whl torchvision-${version}-cp310-cp310-macosx_14_0_arm64.whl"
-  "aarch64-darwin-311 $cpu_bucket/torchvision-${version}-cp311-cp311-macosx_14_0_arm64.whl torchvision-${version}-cp311-cp311-macosx_14_0_arm64.whl"
-  "aarch64-darwin-312 $cpu_bucket/torchvision-${version}-cp312-cp312-macosx_14_0_arm64.whl torchvision-${version}-cp312-cp312-macosx_14_0_arm64.whl"
-  "aarch64-darwin-313 $cpu_bucket/torchvision-${version}-cp313-cp313-macosx_14_0_arm64.whl torchvision-${version}-cp313-cp313-macosx_14_0_arm64.whl"
-  "aarch64-darwin-314 $cpu_bucket/torchvision-${version}-cp314-cp314-macosx_14_0_arm64.whl torchvision-${version}-cp314-cp314-macosx_14_0_arm64.whl"
-  "aarch64-linux-310 $cpu_bucket/torchvision-${version}%2Bcpu-cp310-cp310-manylinux_2_28_aarch64.whl torchvision-${version}-cp310-cp310-linux_aarch64.whl"
-  "aarch64-linux-311 $cpu_bucket/torchvision-${version}%2Bcpu-cp311-cp311-manylinux_2_28_aarch64.whl torchvision-${version}-cp311-cp311-linux_aarch64.whl"
-  "aarch64-linux-312 $cpu_bucket/torchvision-${version}%2Bcpu-cp312-cp312-manylinux_2_28_aarch64.whl torchvision-${version}-cp312-cp312-linux_aarch64.whl"
-  "aarch64-linux-313 $cpu_bucket/torchvision-${version}%2Bcpu-cp313-cp313-manylinux_2_28_aarch64.whl torchvision-${version}-cp313-cp313-linux_aarch64.whl"
-  "aarch64-linux-314 $cpu_bucket/torchvision-${version}%2Bcpu-cp314-cp314-manylinux_2_28_aarch64.whl torchvision-${version}-cp314-cp314-linux_aarch64.whl"
+  "x86_64-linux $linux_bucket/torchvision-${version}%2B${linux_cuda_version}-py3-none-manylinux_2_28_x86_64.whl torchvision-${version}-py3-none-linux_x86_64.whl"
+  "aarch64-darwin $cpu_bucket/torchvision-${version}-py3-none-macosx_14_0_arm64.whl torchvision-${version}-py3-none-macosx_14_0_arm64.whl"
+  "aarch64-linux $cpu_bucket/torchvision-${version}%2Bcpu-py3-none-manylinux_2_28_aarch64.whl torchvision-${version}-py3-none-linux_aarch64.whl"
 )
 
 hashfile="binary-hashes-$version.nix"

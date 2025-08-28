From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 99/99] cuda-modules: update TensorRT update helper
Date: Thu, 28 Aug 2025 00:24:59 +0000
Message-ID: <437723.patch.f71cd02b7585@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/f71cd02b7585bee611b1b57d4cce32d4f6238c66
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../_cuda/manifests/tensorrt/README.md        |   4 +-
 .../_cuda/manifests/tensorrt/helper.bash      | 131 ++++++++++++++++++
 .../_cuda/manifests/tensorrt/helper.sh        | 130 -----------------
 3 files changed, 133 insertions(+), 132 deletions(-)
 create mode 100755 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
 delete mode 100755 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index a87a58ef70a6..4710f1ff0a39 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -8,12 +8,12 @@ Only available from 10.0.0 and onwards, which is when NVIDIA stopped putting the
 
 You can find them at: <https://github.com/NVIDIA/TensorRT?tab=readme-ov-file#optional---if-not-using-tensorrt-container-specify-the-tensorrt-ga-release-build-path>.
 
-Construct entries using the provider `helper.sh` script.
+Construct entries using the provider `helper.bash` script.
 
 As an example:
 
 ```console
-$ ./tensorrt/helper.sh 12.5 10.2.0.19 windows-x86_64
+$ ./tensorrt/helper.bash 12.5 10.2.0.19 windows-x86_64
 main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.Windows.win10.cuda-12.5.zip
 {
   "windows-x86_64": {
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
new file mode 100755
index 000000000000..b6ee9355e976
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
@@ -0,0 +1,131 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p nix jq
+
+# shellcheck shell=bash
+
+set -euo pipefail
+
+mkRedistUrlRelativePath() {
+  local -r cudaMajorMinorVersion=${1:?}
+  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
+  local -r redistSystem=${3:?}
+
+  local -r tensorrtMajorMinorPatchVersion="$(echo "$tensorrtMajorMinorPatchBuildVersion" | cut -d. -f1-3)"
+  local -r tensorrtMinorVersion="$(echo "$tensorrtMajorMinorPatchVersion" | cut -d. -f2)"
+
+  local archiveDir=""
+  local archiveExtension=""
+  local osName=""
+  local platformName=""
+  case "$redistSystem" in
+  linux-aarch64) archiveDir="tars" && archiveExtension="tar.gz" && osName="l4t" && platformName="aarch64-gnu" ;;
+  linux-sbsa)
+    archiveDir="tars" && archiveExtension="tar.gz" && platformName="aarch64-gnu"
+    # 10.0-10.3 use Ubuntu 22.40
+    # 10.4-10.6 use Ubuntu 24.04
+    # 10.7+ use Linux
+    case "$tensorrtMinorVersion" in
+    0 | 1 | 2 | 3) osName="Ubuntu-22.04" ;;
+    4 | 5 | 6) osName="Ubuntu-24.04" ;;
+    *) osName="Linux" ;;
+    esac
+    ;;
+  linux-x86_64) archiveDir="tars" && archiveExtension="tar.gz" && osName="Linux" && platformName="x86_64-gnu" ;;
+  windows-x86_64)
+    archiveExtension="zip" && platformName="win10"
+    # Windows info is different for 10.0.*
+    case "$tensorrtMinorVersion" in
+    0) archiveDir="zips" && osName="Windows10" ;;
+    *) archiveDir="zip" && osName="Windows" ;;
+    esac
+    ;;
+  *)
+    echo "mkRedistUrlRelativePath: Unsupported redistSystem: $redistSystem" >&2
+    exit 1
+    ;;
+  esac
+
+  local -r relativePath="tensorrt/$tensorrtMajorMinorPatchVersion/$archiveDir/TensorRT-${tensorrtMajorMinorPatchBuildVersion}.${osName}.${platformName}.cuda-${cudaMajorMinorVersion}.${archiveExtension}"
+  echo "$relativePath"
+}
+
+getNixStorePath() {
+  local -r relativePath=${1:?}
+  local -r jsonBlob="$(nix store prefetch-file --json "https://developer.nvidia.com/downloads/compute/machine-learning/$relativePath")"
+  if [[ -z $jsonBlob ]]; then
+    echo "getNixStorePath: Failed to fetch jsonBlob for relativePath: $relativePath" >&2
+    exit 1
+  fi
+  local -r storePath="$(echo "$jsonBlob" | jq -cr '.storePath')"
+  echo "$storePath"
+}
+
+printOutput() {
+  local -r cudaMajorMinorVersion=${1:?}
+  local -r redistSystem=${2:?}
+  local -r md5Hash=${3:?}
+  local -r relativePath=${4:?}
+  local -r sha256Hash=${5:?}
+  local -r size=${6:?}
+
+  local -r cudaVariant="cuda$(echo "$cudaMajorMinorVersion" | cut -d. -f1)"
+
+  # Echo everything to stdout using JQ to format the output as JSON
+  jq \
+    --raw-output \
+    --sort-keys \
+    --null-input \
+    --arg redistSystem "$redistSystem" \
+    --arg cudaVariant "$cudaVariant" \
+    --arg md5Hash "$md5Hash" \
+    --arg relativePath "$relativePath" \
+    --arg sha256Hash "$sha256Hash" \
+    --arg size "$size" \
+    '{
+      $redistSystem: {
+        $cudaVariant: {
+          md5: $md5Hash,
+          relative_path: $relativePath,
+          sha256: $sha256Hash,
+          size: $size
+        }
+      }
+    }'
+}
+
+main() {
+  local -r cudaMajorMinorVersion=${1:?}
+  if [[ ! $cudaMajorMinorVersion =~ ^[0-9]+\.[0-9]+$ ]]; then
+    echo "main: Invalid cudaMajorMinorVersion: $cudaMajorMinorVersion" >&2
+    exit 1
+  fi
+
+  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
+  if [[ ! $tensorrtMajorMinorPatchBuildVersion =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+    echo "main: Invalid tensorrtMajorMinorPatchBuildVersion: $tensorrtMajorMinorPatchBuildVersion" >&2
+    exit 1
+  fi
+
+  local -r redistSystem=${3:?}
+  case "$redistSystem" in
+  linux-aarch64) ;;
+  linux-sbsa) ;;
+  linux-x86_64) ;;
+  windows-x86_64) ;;
+  *)
+    echo "main: Unsupported redistSystem: $redistSystem" >&2
+    exit 1
+    ;;
+  esac
+
+  local -r relativePath="$(mkRedistUrlRelativePath "$cudaMajorMinorVersion" "$tensorrtMajorMinorPatchBuildVersion" "$redistSystem")"
+  local -r storePath="$(getNixStorePath "$relativePath")"
+  echo "main: storePath: $storePath" >&2
+  local -r md5Hash="$(nix hash file --type md5 --base16 "$storePath")"
+  local -r sha256Hash="$(nix hash file --type sha256 --base16 "$storePath")"
+  local -r size="$(du -b "$storePath" | cut -f1)"
+
+  printOutput "$cudaMajorMinorVersion" "$redistSystem" "$md5Hash" "$relativePath" "$sha256Hash" "$size"
+}
+
+main "$@"
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh
deleted file mode 100755
index ab7431e7bfba..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh
+++ /dev/null
@@ -1,130 +0,0 @@
-#!/usr/bin/env bash
-
-# Requires nix and jq
-
-set -euo pipefail
-
-mkRedistUrlRelativePath() {
-  local -r cudaMajorMinorVersion=${1:?}
-  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
-  local -r redistSystem=${3:?}
-
-  local -r tensorrtMajorMinorPatchVersion="$(echo "$tensorrtMajorMinorPatchBuildVersion" | cut -d. -f1-3)"
-  local -r tensorrtMinorVersion="$(echo "$tensorrtMajorMinorPatchVersion" | cut -d. -f2)"
-
-  local archiveDir=""
-  local archiveExtension=""
-  local osName=""
-  local platformName=""
-  case "$redistSystem" in
-  linux-aarch64) archiveDir="tars" && archiveExtension="tar.gz" && osName="l4t" && platformName="aarch64-gnu" ;;
-  linux-sbsa)
-    archiveDir="tars" && archiveExtension="tar.gz" && platformName="aarch64-gnu"
-    # 10.0-10.3 use Ubuntu 22.40
-    # 10.4-10.6 use Ubuntu 24.04
-    # 10.7+ use Linux
-    case "$tensorrtMinorVersion" in
-    0 | 1 | 2 | 3) osName="Ubuntu-22.04" ;;
-    4 | 5 | 6) osName="Ubuntu-24.04" ;;
-    *) osName="Linux" ;;
-    esac
-    ;;
-  linux-x86_64) archiveDir="tars" && archiveExtension="tar.gz" && osName="Linux" && platformName="x86_64-gnu" ;;
-  windows-x86_64)
-    archiveExtension="zip" && platformName="win10"
-    # Windows info is different for 10.0.*
-    case "$tensorrtMinorVersion" in
-    0) archiveDir="zips" && osName="Windows10" ;;
-    *) archiveDir="zip" && osName="Windows" ;;
-    esac
-    ;;
-  *)
-    echo "mkRedistUrlRelativePath: Unsupported redistSystem: $redistSystem" >&2
-    exit 1
-    ;;
-  esac
-
-  local -r relativePath="tensorrt/$tensorrtMajorMinorPatchVersion/$archiveDir/TensorRT-${tensorrtMajorMinorPatchBuildVersion}.${osName}.${platformName}.cuda-${cudaMajorMinorVersion}.${archiveExtension}"
-  echo "$relativePath"
-}
-
-getNixStorePath() {
-  local -r relativePath=${1:?}
-  local -r jsonBlob="$(nix store prefetch-file --json "https://developer.nvidia.com/downloads/compute/machine-learning/$relativePath")"
-  if [[ -z $jsonBlob ]]; then
-    echo "getNixStorePath: Failed to fetch jsonBlob for relativePath: $relativePath" >&2
-    exit 1
-  fi
-  local -r storePath="$(echo "$jsonBlob" | jq -cr '.storePath')"
-  echo "$storePath"
-}
-
-printOutput() {
-  local -r cudaMajorMinorVersion=${1:?}
-  local -r redistSystem=${2:?}
-  local -r md5Hash=${3:?}
-  local -r relativePath=${4:?}
-  local -r sha256Hash=${5:?}
-  local -r size=${6:?}
-
-  local -r cudaVariant="cuda$(echo "$cudaMajorMinorVersion" | cut -d. -f1)"
-
-  # Echo everything to stdout using JQ to format the output as JSON
-  jq \
-    --raw-output \
-    --sort-keys \
-    --null-input \
-    --arg redistSystem "$redistSystem" \
-    --arg cudaVariant "$cudaVariant" \
-    --arg md5Hash "$md5Hash" \
-    --arg relativePath "$relativePath" \
-    --arg sha256Hash "$sha256Hash" \
-    --arg size "$size" \
-    '{
-      $redistSystem: {
-        $cudaVariant: {
-          md5: $md5Hash,
-          relative_path: $relativePath,
-          sha256: $sha256Hash,
-          size: $size
-        }
-      }
-    }'
-}
-
-main() {
-  local -r cudaMajorMinorVersion=${1:?}
-  if [[ ! $cudaMajorMinorVersion =~ ^[0-9]+\.[0-9]+$ ]]; then
-    echo "main: Invalid cudaMajorMinorVersion: $cudaMajorMinorVersion" >&2
-    exit 1
-  fi
-
-  local -r tensorrtMajorMinorPatchBuildVersion=${2:?}
-  if [[ ! $tensorrtMajorMinorPatchBuildVersion =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
-    echo "main: Invalid tensorrtMajorMinorPatchBuildVersion: $tensorrtMajorMinorPatchBuildVersion" >&2
-    exit 1
-  fi
-
-  local -r redistSystem=${3:?}
-  case "$redistSystem" in
-  linux-aarch64) ;;
-  linux-sbsa) ;;
-  linux-x86_64) ;;
-  windows-x86_64) ;;
-  *)
-    echo "main: Unsupported redistSystem: $redistSystem" >&2
-    exit 1
-    ;;
-  esac
-
-  local -r relativePath="$(mkRedistUrlRelativePath "$cudaMajorMinorVersion" "$tensorrtMajorMinorPatchBuildVersion" "$redistSystem")"
-  local -r storePath="$(getNixStorePath "$relativePath")"
-  echo "main: storePath: $storePath" >&2
-  local -r md5Hash="$(nix hash file --type md5 --base16 "$storePath")"
-  local -r sha256Hash="$(nix hash file --type sha256 --base16 "$storePath")"
-  local -r size="$(du -b "$storePath" | cut -f1)"
-
-  printOutput "$cudaMajorMinorVersion" "$redistSystem" "$md5Hash" "$relativePath" "$sha256Hash" "$size"
-}
-
-main "$@"

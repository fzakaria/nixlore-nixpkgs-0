From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/99] cudaPackages: remove some packages expressions which aren't ready
Date: Thu, 28 Aug 2025 00:24:18 +0000
Message-ID: <437723.patch.9c5a55ebe15f@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/9c5a55ebe15f497e96bfa18a21e0fdd27e9c8f43
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/README.md       |  4 +-
 .../packages/collectx_bringup.nix             | 48 -------------------
 .../packages/cuda_sandbox_dev.nix             |  6 ---
 .../cuda-modules/packages/cudnn_samples.nix   | 36 --------------
 .../packages/driver_assistant.nix             | 14 ------
 .../cuda-modules/packages/libnvidia_nscq.nix  | 12 -----
 .../cuda-modules/packages/libnvsdm.nix        | 16 -------
 .../development/cuda-modules/packages/mft.nix | 39 ---------------
 .../packages/mft_autocomplete.nix             | 39 ---------------
 .../cuda-modules/packages/mft_oem.nix         | 25 ----------
 .../cuda-modules/packages/nvidia_driver.nix   | 14 ------
 .../cuda-modules/packages/nvlsm.nix           | 30 ------------
 12 files changed, 3 insertions(+), 280 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/packages/collectx_bringup.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/cuda_sandbox_dev.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/cudnn_samples.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/driver_assistant.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/libnvidia_nscq.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/libnvsdm.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/mft.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/mft_autocomplete.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/mft_oem.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/nvidia_driver.nix
 delete mode 100644 pkgs/development/cuda-modules/packages/nvlsm.nix

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 393b6ccfaa5e..a826d48ca2f2 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -38,7 +38,9 @@ not straightforward to include. These packages are:
   - `mft_oem`: unsure of purpose; contains FHS paths.
   - `mft`: unsure of purpose; contains FHS paths.
   - `nvidia_driver`: we don't use the drivers from the CUDA releases; irrelevant.
-  - `nvlsm`: contains FHS paths.
+  - `nvlsm`: contains FHS paths/NVSwitch and NVLINK software
+  - `libnvidia_nscq`: NVSwitch software
+  - `libnvsdm`: NVSwitch software
 - `cublasmp`:
   - `libcublasmp`: `nvshmem` isnt' packaged.
 - `cudnn`:
diff --git a/pkgs/development/cuda-modules/packages/collectx_bringup.nix b/pkgs/development/cuda-modules/packages/collectx_bringup.nix
deleted file mode 100644
index a6df12920f2e..000000000000
--- a/pkgs/development/cuda-modules/packages/collectx_bringup.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  buildRedist,
-  curl,
-  lib,
-  libibmad,
-  libibumad,
-  rdma-core,
-  ucx,
-  zlib,
-}:
-buildRedist (finalAttrs: {
-  redistName = "cuda";
-  pname = "collectx_bringup";
-
-  # TODO: Has python packages, bin, etc, lib, share, and collectx directory,
-  # which has its own bin and lib directories.
-  outputs = [ "out" ];
-
-  postUnpack = lib.optionalString (finalAttrs.src ? name) ''
-    nixLog "moving collectx_bringup to the top level of source root"
-    mv --verbose --no-clobber \
-      "$PWD/${finalAttrs.src.name}/opt/nvidia/collectx_bringup"/* \
-      "$PWD/${finalAttrs.src.name}/"
-    rm --dir --verbose --recursive "$PWD/${finalAttrs.src.name}/opt"
-  '';
-
-  buildInputs = [
-    curl
-    libibmad
-    libibumad
-    rdma-core
-    ucx
-    zlib
-  ];
-
-  brokenAssertions = [
-    # NOTE: Neither of these are available in Nixpkgs, from what I can tell by way of
-    # nix-community/nix-index-database.
-    {
-      message = "libssl.so.1.1 is available";
-      assertion = false;
-    }
-    {
-      message = "libcrypto.so.1.1 is available";
-      assertion = false;
-    }
-  ];
-})
diff --git a/pkgs/development/cuda-modules/packages/cuda_sandbox_dev.nix b/pkgs/development/cuda-modules/packages/cuda_sandbox_dev.nix
deleted file mode 100644
index 53ff67a909b1..000000000000
--- a/pkgs/development/cuda-modules/packages/cuda_sandbox_dev.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "cuda_sandbox_dev";
-  outputs = [ "out" ];
-}
diff --git a/pkgs/development/cuda-modules/packages/cudnn_samples.nix b/pkgs/development/cuda-modules/packages/cudnn_samples.nix
deleted file mode 100644
index ff4e743c0eb6..000000000000
--- a/pkgs/development/cuda-modules/packages/cudnn_samples.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  buildRedist,
-  cmake,
-  cuda_cudart,
-  cuda_nvcc,
-  cudnn,
-  lib,
-}:
-buildRedist (finalAttrs: {
-  redistName = "cudnn";
-  pname = "cudnn_samples";
-
-  outputs = [ "out" ];
-
-  allowFHSReferences = true;
-
-  # Sources are nested in a directory with the same name as the package
-  setSourceRoot = "sourceRoot=$(echo */src/cudnn_samples_v${lib.versions.major finalAttrs.version}/)";
-
-  nativeBuildInputs = [
-    cmake
-    cuda_nvcc
-  ];
-
-  buildInputs = [
-    cuda_cudart
-    cudnn
-  ];
-
-  brokenAssertions = [
-    {
-      message = "FreeImage is required as a subdirectory and @connorbaker has not yet patched the build to find it";
-      assertion = false;
-    }
-  ];
-})
diff --git a/pkgs/development/cuda-modules/packages/driver_assistant.nix b/pkgs/development/cuda-modules/packages/driver_assistant.nix
deleted file mode 100644
index 3224416e7a6f..000000000000
--- a/pkgs/development/cuda-modules/packages/driver_assistant.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "driver_assistant";
-
-  outputs = [ "out" ];
-
-  platformAssertions = [
-    {
-      message = "Package is not supported; use drivers from linuxPackages";
-      assertion = false;
-    }
-  ];
-}
diff --git a/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix b/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix
deleted file mode 100644
index 3aa47e0818ab..000000000000
--- a/pkgs/development/cuda-modules/packages/libnvidia_nscq.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "libnvidia_nscq";
-
-  outputs = [
-    "out"
-    "lib"
-  ];
-
-  allowFHSReferences = true;
-}
diff --git a/pkgs/development/cuda-modules/packages/libnvsdm.nix b/pkgs/development/cuda-modules/packages/libnvsdm.nix
deleted file mode 100644
index f48ecdbc26af..000000000000
--- a/pkgs/development/cuda-modules/packages/libnvsdm.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "libnvsdm";
-
-  # TODO(@connorbaker): Not sure this is the correct set of outputs.
-  outputs = [ "out" ];
-
-  allowFHSReferences = true;
-
-  meta = {
-    description = "NVSwitch Device Monitoring API";
-    homepage = "https://github.com/NVIDIA/nvsdm";
-    changelog = "https://github.com/NVIDIA/nvsdm/releases";
-  };
-}
diff --git a/pkgs/development/cuda-modules/packages/mft.nix b/pkgs/development/cuda-modules/packages/mft.nix
deleted file mode 100644
index 7c7c7c9dd361..000000000000
--- a/pkgs/development/cuda-modules/packages/mft.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildRedist,
-  lib,
-  rdma-core,
-  zlib,
-}:
-buildRedist (finalAttrs: {
-  redistName = "cuda";
-  pname = "mft";
-
-  # TODO: includes bin, etc, include, lib, and share directories.
-  outputs = [ "out" ];
-
-  postUnpack = lib.optionalString (finalAttrs.src != null) ''
-    nixLog "moving items in usr to the top level of source root"
-    mv --verbose --no-clobber \
-      "$PWD/${finalAttrs.src.name}/usr"/* \
-      "$PWD/${finalAttrs.src.name}/"
-    rm --dir --verbose --recursive "$PWD/${finalAttrs.src.name}/usr"
-  '';
-
-  buildInputs = [
-    rdma-core
-    zlib
-  ];
-
-  brokenAssertions = [
-    {
-      # There are a *bunch* of these references and I don't know how to patch them all.
-      message = "contains no references to FHS paths";
-      assertion = false;
-    }
-  ];
-
-  meta = {
-    description = "NVIDIA firmware management tools";
-    homepage = "https://network.nvidia.com/products/adapter-software/firmware-tools/";
-  };
-})
diff --git a/pkgs/development/cuda-modules/packages/mft_autocomplete.nix b/pkgs/development/cuda-modules/packages/mft_autocomplete.nix
deleted file mode 100644
index 35cbabc87759..000000000000
--- a/pkgs/development/cuda-modules/packages/mft_autocomplete.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildRedist,
-  lib,
-  python3,
-}:
-buildRedist {
-  redistName = "cuda";
-  pname = "mft_autocomplete";
-
-  # TODO: includes bin, etc, include, lib, and share directories.
-  outputs = [ "out" ];
-
-  postPatch = ''
-    nixLog "patching python path in $PWD/etc/bash_completion.d/mft/mft_base_autocomplete"
-    substituteInPlace "$PWD/etc/bash_completion.d/mft/mft_base_autocomplete" \
-      --replace-fail \
-        "PYTHON_EXEC='/usr/bin/env python3'" \
-        "PYTHON_EXEC='${lib.getExe python3}'" \
-      --replace-fail \
-        "PYTHON_EXEC='/usr/bin/env python2'" \
-        "PYTHON_EXEC='${lib.getExe python3}'"
-
-    nixLog "patching python shebang path in $PWD/etc/bash_completion.d/mft/mft_help_to_completion.py"
-    substituteInPlace "$PWD/etc/bash_completion.d/mft/mft_help_to_completion.py" \
-      --replace-fail \
-        '#!/usr/bin/python' \
-        '#!${lib.getExe python3}'
-  '';
-
-  brokenAssertions = [
-    {
-      # The mft_base_autocomplete file needs heavier patching to remove FHS references and ensure it uses Nixpkgs' python.
-      # In particular, it does something like
-      # PYTHON_EXEC=`find /usr/bin /bin/ /usr/local/bin -iname 'python*' 2>&1 | grep -e='*python[0-9,.]*' | sort -d | head -n 1`
-      message = "contains no references to FHS paths";
-      assertion = false;
-    }
-  ];
-}
diff --git a/pkgs/development/cuda-modules/packages/mft_oem.nix b/pkgs/development/cuda-modules/packages/mft_oem.nix
deleted file mode 100644
index 3eb7c56b42b5..000000000000
--- a/pkgs/development/cuda-modules/packages/mft_oem.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ buildRedist, libxcrypt-legacy }:
-buildRedist (finalAttrs: {
-  redistName = "cuda";
-  pname = "mft_oem";
-
-  outputs = [ "out" ];
-
-  postUnpack = ''
-    nixLog "moving items in usr to the top level of source root"
-    mv --verbose --no-clobber \
-      "$PWD/${finalAttrs.src.name}/usr"/* \
-      "$PWD/${finalAttrs.src.name}/"
-    rm --dir --verbose --recursive "$PWD/${finalAttrs.src.name}/usr"
-  '';
-
-  buildInputs = [ libxcrypt-legacy ];
-
-  brokenAssertions = [
-    {
-      # Contains problems similar to mft_autocomplete.
-      message = "contains no references to FHS paths";
-      assertion = false;
-    }
-  ];
-})
diff --git a/pkgs/development/cuda-modules/packages/nvidia_driver.nix b/pkgs/development/cuda-modules/packages/nvidia_driver.nix
deleted file mode 100644
index c21a59e7402b..000000000000
--- a/pkgs/development/cuda-modules/packages/nvidia_driver.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ buildRedist }:
-buildRedist {
-  redistName = "cuda";
-  pname = "nvidia_driver";
-
-  outputs = [ "out" ];
-
-  brokenAssertions = [
-    {
-      message = "use drivers from linuxPackages";
-      assertion = false;
-    }
-  ];
-}
diff --git a/pkgs/development/cuda-modules/packages/nvlsm.nix b/pkgs/development/cuda-modules/packages/nvlsm.nix
deleted file mode 100644
index 7ab82cf1c1fa..000000000000
--- a/pkgs/development/cuda-modules/packages/nvlsm.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ buildRedist, lib }:
-buildRedist (finalAttrs: {
-  redistName = "cuda";
-  pname = "nvlsm";
-
-  # TODO: includes bin, lib, and share directories.
-  outputs = [ "out" ];
-
-  postUnpack = lib.optionalString (finalAttrs.src != null) ''
-    nixLog "moving sbin to bin"
-    mv --verbose --no-clobber \
-      "$PWD/${finalAttrs.src.name}/sbin" \
-      "$PWD/${finalAttrs.src.name}/bin"
-  '';
-
-  brokenAssertions = [
-    {
-      # The binary files match FHS paths and the configuration files need to be patched.
-      message = "contains no references to FHS paths";
-      assertion = false;
-    }
-  ];
-
-  meta = {
-    description = "NVLink Subnet Manager";
-    longDescription = ''
-      A service that originates from NVIDIA InfiniBand switches and has the necessary modifications to effectively manage NVSwitches.
-    '';
-  };
-})

From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nvdriver: init at 0.2.0
Date: Wed, 02 Dec 2026 14:36:36 +0000
Message-ID: <596640.patch.abe5dbfdf874@nixpkgs.nixlore.dev>
In-Reply-To: <596640@nixpkgs.nixlore.dev>
References: <596640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596640/commits/abe5dbfdf87439b18755255b90f9f78361c526e5
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp: DeepSeek V4.1 Flash 1017
---
 pkgs/os-specific/linux/nvdriver/default.nix  | 101 +++++++++++++++++++
 pkgs/os-specific/linux/nvdriver/firmware.nix |  91 +++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |   2 +
 3 files changed, 194 insertions(+)
 create mode 100644 pkgs/os-specific/linux/nvdriver/default.nix
 create mode 100644 pkgs/os-specific/linux/nvdriver/firmware.nix

diff --git a/pkgs/os-specific/linux/nvdriver/default.nix b/pkgs/os-specific/linux/nvdriver/default.nix
new file mode 100644
index 000000000000..59e66f3aadef
--- /dev/null
+++ b/pkgs/os-specific/linux/nvdriver/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitHub,
+  callPackage,
+  kernel,
+  kernelModuleMakeFlags,
+  python3,
+  kmod,
+  pkgsCross,
+  nvidiaPackages,
+}:
+
+let
+  hostStdenv = kernel.stdenv;
+  referenceVersion = "580.178.04";
+
+  rustcCross =
+    (
+      if hostStdenv.hostPlatform.isAarch64 then pkgsCross.aarch64-embedded else pkgsCross.x86_64-embedded
+    ).buildPackages.rustc;
+in
+hostStdenv.mkDerivation (
+  finalAttrs:
+  let
+    firmware = callPackage ./firmware.nix {
+      inherit (finalAttrs) src version;
+    };
+  in
+  {
+    pname = "nvdriver";
+    version = "0.2.0";
+
+    src = fetchFromGitHub {
+      owner = "QuixiAI";
+      repo = "nvdriver";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-u10SPPlk+Qe8WtzVtwsh1e4eM+vq/rvOFfp0iD/Cc4o=";
+    };
+
+    nativeBuildInputs = [
+      rustcCross
+    ]
+    ++ kernel.moduleBuildDependencies
+    ++ [
+      python3
+      kmod
+    ];
+
+    makeFlags = kernelModuleMakeFlags ++ [
+      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
+      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    ];
+
+    buildFlags = [ "modules" ];
+    installTargets = [ "modules_install" ];
+    installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+
+    enableParallelBuilding = true;
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    allowedReferences = [ ];
+
+    passthru = {
+      inherit referenceVersion;
+
+      inherit firmware;
+
+      # The 580.178.04 userspace set the driver speaks. Its kernel modules are
+      # replaced by this package, so hardware.nvidia.package can use it directly.
+      driver =
+        (nvidiaPackages.mkDriver {
+          version = referenceVersion;
+          sha256_64bit = "sha256-WXWobuRb/8tib1GuM9EWmxCBhqLqR61lHnLxP6S21vk=";
+          sha256_aarch64 = "sha256-71nsXSSFDhLW91UOwffPhNtTqEzpxj6zulXvXtDE8Ek=";
+          settingsSha256 = "sha256-KcrGHoR+ZMdsFyI4myU8/eVls2f8GkNSX/j2JnZndyM=";
+          persistencedSha256 = "sha256-3Omj160wtWdKAZDzWt/m/cbUTQ9DMJ1rSxMrnIrKXiw=";
+          openSha256 = lib.fakeHash;
+        }).override
+          {
+            firmware = false;
+          }
+        // {
+          mod = finalAttrs.finalPackage;
+          open = finalAttrs.finalPackage;
+          inherit firmware;
+        };
+    };
+
+    meta = {
+      description = "Clean-room Rust Linux kernel driver for NVIDIA GPUs";
+      homepage = "https://github.com/QuixiAI/nvdriver";
+      license = lib.licenses.mit;
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      maintainers = with lib.maintainers; [ ccicnce113424 ];
+    };
+  }
+)
diff --git a/pkgs/os-specific/linux/nvdriver/firmware.nix b/pkgs/os-specific/linux/nvdriver/firmware.nix
new file mode 100644
index 000000000000..4249cb35abba
--- /dev/null
+++ b/pkgs/os-specific/linux/nvdriver/firmware.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  runCommand,
+  fetchurl,
+  python3,
+  zstd,
+  src,
+  version,
+}:
+
+let
+  # The pre-GSP packs are extracted from this build's proprietary kernel object.
+  referenceVersion = "580.178.04";
+  # 580 is the reference ABI, 620 the driver's default GSP ABI.
+  gspVersions = [
+    "580.178.04"
+    "620.70.06"
+  ];
+  installers = {
+    "580.178.04" = fetchurl {
+      url = "https://download.nvidia.com/XFree86/Linux-x86_64/580.178.04/NVIDIA-Linux-x86_64-580.178.04-no-compat32.run";
+      hash = "sha256-GDPIxcU0gd+rRt9ELD3ibsXUw1CE4D2UrZN0bSmJl1A=";
+    };
+    "620.70.06" = fetchurl {
+      url = "https://download.nvidia.com/XFree86/Linux-x86_64/620.70.06/NVIDIA-Linux-x86_64-620.70.06-no-compat32.run";
+      hash = "sha256-IIlNiYuDYi44Xc+5NNvWVkcfCeOIIncM9Mn+pBEpkPM=";
+    };
+  };
+in
+runCommand "nvdriver-firmware-${version}"
+  {
+    nativeBuildInputs = [
+      python3
+      zstd
+    ];
+
+    meta = {
+      description = "NVIDIA firmware assets for nvdriver";
+      homepage = "https://github.com/QuixiAI/nvdriver";
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
+      platforms = lib.platforms.all;
+      maintainers = with lib.maintainers; [ ccicnce113424 ];
+    };
+  }
+  ''
+    ${lib.concatStrings (
+      lib.mapAttrsToList (nvidiaVersion: installer: ''
+        mkdir -p nvidia-${nvidiaVersion}
+        skip=$(sed -n 's/^skip=//p' ${installer})
+        tail -n +"$skip" ${installer} \
+          | zstd -dc \
+          | tar -x -C nvidia-${nvidiaVersion} \
+              kernel/nvidia/nv-kernel.o_binary \
+              firmware/gsp_tu10x.bin \
+              firmware/gsp_ga10x.bin \
+              LICENSE
+      '') installers
+    )}
+
+    python3 ${src}/tools/extract_gv100_firmware.py \
+      --rm-object nvidia-${referenceVersion}/kernel/nvidia/nv-kernel.o_binary \
+      --family all \
+      --out packs/nvidia-rs/${referenceVersion}/gv100.fw \
+      --manifest packs/gv100-firmware-pack.json
+
+    install -d "$out/lib/firmware/nvidia-rs/${referenceVersion}"
+    install -m644 packs/nvidia-rs/${referenceVersion}/*.fw \
+      "$out/lib/firmware/nvidia-rs/${referenceVersion}/"
+
+    ${lib.concatStrings (
+      map (nvidiaVersion: ''
+        install -d "$out/lib/firmware/nvidia/${nvidiaVersion}"
+        install -m644 \
+          nvidia-${nvidiaVersion}/firmware/gsp_tu10x.bin \
+          nvidia-${nvidiaVersion}/firmware/gsp_ga10x.bin \
+          "$out/lib/firmware/nvidia/${nvidiaVersion}/"
+      '') gspVersions
+    )}
+
+    install -d "$out/share/licenses/nvdriver-firmware"
+    ${lib.concatStrings (
+      map (nvidiaVersion: ''
+        install -m644 nvidia-${nvidiaVersion}/LICENSE \
+          "$out/share/licenses/nvdriver-firmware/LICENSE-${nvidiaVersion}"
+      '') gspVersions
+    )}
+
+    install -d "$out/share/nvdriver"
+    install -m644 packs/gv100-firmware-pack.json "$out/share/nvdriver/"
+  ''
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 181565da1034..0a7461cfd6d5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -401,6 +401,8 @@ in
         nvidia_x11_stable_open = nvidiaPackages.stable.open;
         nvidia_x11_vulkan_beta_open = nvidiaPackages.vulkan_beta.open;
 
+        nvdriver = callPackage ../os-specific/linux/nvdriver { };
+
         nxp-pn5xx = callPackage ../os-specific/linux/nxp-pn5xx { };
 
         openrazer = callPackage ../os-specific/linux/openrazer/driver.nix { };

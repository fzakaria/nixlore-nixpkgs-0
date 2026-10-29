From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.gpu-unlock: init at 2.0.0-unstable-2026-10-28
Date: Thu, 29 Oct 2026 20:24:13 +0000
Message-ID: <580663.patch.745cee7c811a@nixpkgs.nixlore.dev>
In-Reply-To: <580663@nixpkgs.nixlore.dev>
References: <580663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580663/commits/745cee7c811a11977fe8733987cbecb69c4733d3
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the kernel module and pinned NVIDIA firmware separately. Document
NixOS initrd ordering, GPU selection, verification, and removal in the CUDA
guide.

Validated builds with Linux 6.18.59 and 7.3, plus an initrd built from the
documented configuration, including firmware and service dependencies.

Assisted-by: OpenAI Codex (GPT-6-Astra max)
---
 doc/languages-frameworks/cuda.section.md      | 69 +++++++++++++++++++
 doc/redirects.json                            |  3 +
 pkgs/os-specific/linux/gpu-unlock/default.nix | 60 ++++++++++++++++
 .../os-specific/linux/gpu-unlock/firmware.nix | 63 +++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 5 files changed, 197 insertions(+)
 create mode 100644 pkgs/os-specific/linux/gpu-unlock/default.nix
 create mode 100644 pkgs/os-specific/linux/gpu-unlock/firmware.nix

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 3b2d77ff192b..36a8ba5d6926 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -165,6 +165,75 @@ To illustrate: support for Blackwell (e.g., `sm_100`) was added in CUDA 12.8. As
 
 The `pkgsForCudaArch` attribute set makes it possible to access packages built for a specific architecture without needing to manually call `pkgs.extend` and supply a new `config`. As an example, `pkgsForCudaArch.sm_89.python3Packages.torch` provides PyTorch built for Ada Lovelace GPUs.
 
+### Unlocking GeForce tensor core throughput {#cuda-gpu-unlock}
+
+[gpu-unlock](https://github.com/Zagitta/gpu-unlock) removes the tensor core
+throughput cap for FP16, BF16 and TF32 operations with FP32 accumulation on
+supported GeForce GPUs. Upstream considers Ampere (RTX 30) support stable and
+Turing (RTX 20) and Ada (RTX 40) support experimental; Blackwell (RTX 50) is
+unsupported. Check the upstream supported GPU list for your exact model.
+This does not improve gaming or ordinary FP32 CUDA performance.
+
+The kernel module is available as `config.boot.kernelPackages.gpu-unlock`, with
+its firmware in the package's `firmware` attribute. The firmware is unfree; allow
+`gpu-unlock-firmware` in your `nixpkgs.config.allowUnfreePredicate`, or enable
+`nixpkgs.config.allowUnfree`. The pinned firmware version is independent of your
+installed NVIDIA driver version.
+
+Add the following to a NixOS configuration that already enables the NVIDIA driver:
+
+```nix
+{ config, ... }:
+{
+  boot.extraModulePackages = [ config.boot.kernelPackages.gpu-unlock ];
+  hardware.firmware = [ config.boot.kernelPackages.gpu-unlock.firmware ];
+  boot.initrd.availableKernelModules = [ "gpu_unlock" ];
+  boot.kernelParams = [ "gpu_unlock.targets=all" ];
+
+  boot.initrd.systemd.services.gpu-unlock = {
+    description = "Unlock NVIDIA GPU tensor core throughput";
+    wantedBy = [ "sysinit.target" ];
+    before = [
+      "sysinit.target"
+      "systemd-modules-load.service"
+      "systemd-udevd.service"
+      "systemd-udev-trigger.service"
+    ];
+    unitConfig.DefaultDependencies = false;
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
+      ExecStart = "/bin/modprobe gpu_unlock";
+    };
+  };
+}
+```
+
+The initrd service must finish before udev or the normal module loader can load
+NVIDIA or another GPU driver. Merely adding `gpu_unlock` to
+`boot.initrd.kernelModules` does not ensure this ordering. The module's firmware
+declarations cause NixOS to include the required assets in the initrd.
+
+To select individual GPUs, replace `all` with full PCI addresses from `lspci -D`,
+for example `gpu_unlock.targets=0000:01:00.0,0000:02:00.0`. Already bound or
+powered-down cards are skipped. Loading the module after the NVIDIA driver has
+bound the card is too late.
+
+Apply the configuration with `sudo nixos-rebuild boot`, then reboot. Check
+`journalctl -k -b --grep=gpu_unlock` for an `unlocked` message for each selected
+GPU. `journalctl -b -u gpu-unlock.service` shows initrd service failures; a
+successful service exit alone does not mean a GPU was unlocked.
+
+The unlock is lost when a GPU loses power. Upstream attempts to reapply it after
+suspend to RAM before NVIDIA resumes the GPU; hibernation is not covered.
+Laptop runtime power management can also reset the unlock. See upstream's
+power-management guidance and check the kernel log after resume.
+
+To disable unlocking, remove `gpu_unlock.targets=...` from `boot.kernelParams`,
+rebuild the boot configuration, and reboot. For a single boot, remove the
+parameter in the bootloader editor. To uninstall, also remove the module,
+firmware, and initrd service settings above, rebuild, and reboot.
+
 ### Running Docker or Podman containers with CUDA support {#cuda-docker-podman}
 
 It is possible to run Docker or Podman containers with CUDA support. The recommended mechanism to perform this task is to use the [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/index.html).
diff --git a/doc/redirects.json b/doc/redirects.json
index 817904ebb262..0f88cdc5182c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -47,6 +47,9 @@
   "cuda-extending-cuda-package-sets": [
     "index.html#cuda-extending-cuda-package-sets"
   ],
+  "cuda-gpu-unlock": [
+    "index.html#cuda-gpu-unlock"
+  ],
   "cuda-modifying-cuda-package-sets": [
     "index.html#cuda-modifying-cuda-package-sets",
     "index.html#cuda-configuring-cuda-package-sets"
diff --git a/pkgs/os-specific/linux/gpu-unlock/default.nix b/pkgs/os-specific/linux/gpu-unlock/default.nix
new file mode 100644
index 000000000000..9b9687bcdb04
--- /dev/null
+++ b/pkgs/os-specific/linux/gpu-unlock/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-unlock";
+  version = "2.0.0-unstable-2026-10-28";
+
+  src = fetchFromGitHub {
+    owner = "Zagitta";
+    repo = "gpu-unlock";
+    rev = "7eb51bccae0a0b7e599e084d971170e9a1e82d0c";
+    hash = "sha256-1KD/J1S1uyI5GGoTwQ1cU/sXeEKlG54exSvi6U+j73M=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  hardeningDisable = [ "pic" ];
+  enableParallelBuilding = true;
+
+  setSourceRoot = ''
+    export sourceRoot=$(pwd)/${finalAttrs.src.name}
+  '';
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(sourceRoot)/kernel/gpu_unlock"
+  ];
+
+  buildFlags = [ "modules" ];
+  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+  installTargets = [ "modules_install" ];
+
+  postInstall = ''
+    install -Dm644 -t "$out/share/licenses/gpu-unlock" licenses/*.txt
+  '';
+
+  # modules_install already strips, signs and compresses the module.
+  dontStrip = true;
+  dontPatchELF = true;
+
+  passthru.firmware = callPackage ./firmware.nix {
+    inherit (finalAttrs) src version;
+  };
+
+  meta = {
+    description = "Kernel module to unlock tensor core throughput on supported NVIDIA GeForce GPUs";
+    homepage = "https://github.com/Zagitta/gpu-unlock";
+    license = lib.licenses.gpl2Only;
+    teams = [ lib.teams.cuda ];
+    maintainers = lib.teams.cuda.members;
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/os-specific/linux/gpu-unlock/firmware.nix b/pkgs/os-specific/linux/gpu-unlock/firmware.nix
new file mode 100644
index 000000000000..d3cc1432e9a3
--- /dev/null
+++ b/pkgs/os-specific/linux/gpu-unlock/firmware.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  python3,
+  zstd,
+  src,
+  version,
+}:
+
+let
+  # These assets are tied to gpu-unlock's loader, not the installed NVIDIA driver.
+  nvidiaVersion = "610.43.03";
+  nvidiaSource = fetchurl {
+    url = "https://download.nvidia.com/XFree86/NVIDIA-kernel-module-source/NVIDIA-kernel-module-source-${nvidiaVersion}.tar.xz";
+    hash = "sha256-fhGJI8eiPtw2EU1jJzpG4+BOmvmGlaQiA+esLf6fwdw=";
+  };
+  nvidiaInstaller = fetchurl {
+    url = "https://download.nvidia.com/XFree86/Linux-x86_64/${nvidiaVersion}/NVIDIA-Linux-x86_64-${nvidiaVersion}-no-compat32.run";
+    hash = "sha256-4IRFHbcwpt8p09dPZVdJxNI248lF99lLUgXoQxj+L5A=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "gpu-unlock-firmware";
+  inherit src version;
+
+  nativeBuildInputs = [
+    python3
+    zstd
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    tar -xf ${nvidiaSource}
+    python3 firmware/extract_gsp.py ${nvidiaInstaller} assets
+    python3 firmware/extract_boot_assets.py NVIDIA-kernel-module-source-${nvidiaVersion} assets
+    runHook postBuild
+  '';
+
+  makeFlags = [
+    "ASSETS=assets"
+    "FWDIR=$(out)/lib/firmware/gpu-unlock/${nvidiaVersion}"
+    "LICENSEDIR=$(out)/share/licenses"
+    "PKG=gpu-unlock-firmware"
+  ];
+  installTargets = [
+    "install-firmware"
+    "install-licenses"
+  ];
+
+  # Preserve the NVIDIA firmware byte-for-byte.
+  dontFixup = true;
+
+  meta = {
+    description = "NVIDIA firmware assets for gpu-unlock";
+    homepage = "https://github.com/Zagitta/gpu-unlock";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
+    teams = [ lib.teams.cuda ];
+    maintainers = lib.teams.cuda.members;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..b875144364c1 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -314,6 +314,8 @@ in
 
         gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
 
+        gpu-unlock = callPackage ../os-specific/linux/gpu-unlock { };
+
         gtp5g = callPackage ../os-specific/linux/gtp5g { };
 
         hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };

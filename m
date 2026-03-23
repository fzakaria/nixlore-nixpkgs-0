From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Mon, 23 Mar 2026 15:46:11 +0000
Message-ID: <502687.patch.c413d8a44d2d@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687/commits/c413d8a44d2dba91060e3688e9fee84ae60ee20d
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New option virtualisation.hypervGuest.gpuPartition.enable that builds
and loads the dxgkrnl kernel module for Hyper-V GPU paravirtualization.

Sets /dev/dxg to root:video 0660 via udev. Requires
virtualisation.hypervGuest.enable = true.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../virtualisation/hyperv-guest-gpu.nix       | 61 +++++++++++++++++++
 pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix    | 53 ++++++++++++++++
 4 files changed, 117 insertions(+)
 create mode 100644 nixos/modules/virtualisation/hyperv-guest-gpu.nix
 create mode 100644 pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 862b3e88ae86..fe83127acd69 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -63,6 +63,8 @@
 
 - [Corteza](https://cortezaproject.org/), a low-code platform. Available as [services.corteza](#opt-services.corteza.enable).
 
+- [dxgkrnl](https://github.com/microsoft/WSL2-Linux-Kernel/tree/linux-msft-wsl-6.6.y/drivers/hv/dxgkrnl), Microsoft's Hyper-V GPU paravirtualization (GPU-PV) kernel module, enabling GPU compute (e.g., CUDA) in Hyper-V guests. Available as [virtualisation.hypervGuest.dxgkrnl](#opt-virtualisation.hypervGuest.dxgkrnl.enable).
+
 - [crowdsec](https://www.crowdsec.net/), a free, open-source and collaborative IPS. Available as [services.crowdsec](#opt-services.crowdsec.enable).
 
 - [crowdsec-firewall-bouncer](https://www.crowdsec.net/), the CrowdSec Remediation Component for fetching new and old decisions from a CrowdSec API and adding them to a blocklist used by supported firewalls. Available as [services.crowdsec-firewall-bouncer](#opt-services.crowdsec-firewall-bouncer.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7ed613ef87f0..c73a80b0b7b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1988,6 +1988,7 @@
   ./virtualisation/docker.nix
   ./virtualisation/ecs-agent.nix
   ./virtualisation/hyperv-guest.nix
+  ./virtualisation/hyperv-guest-gpu.nix
   ./virtualisation/incus-agent.nix
   ./virtualisation/incus.nix
   ./virtualisation/kvmgt.nix
diff --git a/nixos/modules/virtualisation/hyperv-guest-gpu.nix b/nixos/modules/virtualisation/hyperv-guest-gpu.nix
new file mode 100644
index 000000000000..0afac9c10cef
--- /dev/null
+++ b/nixos/modules/virtualisation/hyperv-guest-gpu.nix
@@ -0,0 +1,61 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.virtualisation.hypervGuest.dxgkrnl;
+  wslGpuLib = pkgs.callPackage ../../../pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix { };
+in
+{
+  options = {
+    virtualisation.hypervGuest.dxgkrnl = {
+      enable = lib.mkEnableOption ''
+        Hyper-V GPU paravirtualization (GPU-PV).
+
+        This builds and loads the dxgkrnl kernel module, which exposes
+        {file}`/dev/dxg` for GPU access from a Hyper-V guest via the VMBus.
+        It also installs the WSL GPU libraries (`libdxcore.so`,
+        `libd3d12.so`, `libd3d12core.so`) and adds them to the dynamic
+        linker search path.
+
+        The host VM must have a GPU partition adapter attached
+        (`Add-VMGpuPartitionAdapter` in PowerShell). Vendor-specific
+        driver files (e.g., NVIDIA `.so`/`.bin`) must be copied from
+        the host into {file}`/usr/lib/wsl/lib/` and
+        {file}`/usr/lib/wsl/drivers/<driver-store-name>/`.
+
+        The {file}`/dev/dxg` device is owned by the `video` group.
+        Add users to the `video` group for access:
+        `users.users.<name>.extraGroups = [ "video" ];`
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.virtualisation.hypervGuest.enable;
+        message = "virtualisation.hypervGuest.dxgkrnl requires virtualisation.hypervGuest.enable = true";
+      }
+    ];
+
+    boot = {
+      extraModulePackages = [ config.boot.kernelPackages.dxgkrnl ];
+      kernelModules = [ "dxgkrnl" ];
+    };
+
+    services.udev.extraRules = ''
+      KERNEL=="dxg", MODE="0660", GROUP="video"
+    '';
+
+    # WSL GPU libraries (libdxcore.so, libd3d12.so, libd3d12core.so)
+    environment.sessionVariables.LD_LIBRARY_PATH = [ "${wslGpuLib}/lib" ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    lostmsu
+  ];
+}
diff --git a/pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix b/pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix
new file mode 100644
index 000000000000..20dfe72a2eea
--- /dev/null
+++ b/pkgs/os-specific/linux/dxgkrnl/gpu-lib.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  msitools,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "wsl-gpu-lib";
+  version = "2.6.3";
+
+  src = fetchurl {
+    url = "https://github.com/microsoft/WSL/releases/download/${version}/Microsoft.WSL_${version}.0_x64_ARM64.msixbundle";
+    hash = "sha256-e+etYLgk6bbdiqxhw2woBDaSgc8m+P133ojUPJNoY10=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    msitools
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # MSIX bundle → x64 MSIX → MSI → .so files
+    unzip -o $src "Microsoft.WSL_${version}.0_x64.msix" -d $TMPDIR
+    unzip -o $TMPDIR/Microsoft.WSL_${version}.0_x64.msix wsl.msi -d $TMPDIR
+    mkdir -p $TMPDIR/msi-out
+    msiextract -C $TMPDIR/msi-out $TMPDIR/wsl.msi
+
+    mkdir -p $out/lib
+    cp $TMPDIR/msi-out/PFiles64/WSL/lib/libdxcore.so $out/lib/
+    cp $TMPDIR/msi-out/PFiles64/WSL/lib/libd3d12.so $out/lib/
+    cp $TMPDIR/msi-out/PFiles64/WSL/lib/libd3d12core.so $out/lib/
+
+    # Case-insensitive symlink needed by some applications
+    ln -s libd3d12core.so $out/lib/libD3D12Core.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "DirectX GPU libraries for WSL/Hyper-V GPU paravirtualization";
+    homepage = "https://github.com/microsoft/WSL";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ lostmsu ];
+    platforms = [ "x86_64-linux" ];
+  };
+}

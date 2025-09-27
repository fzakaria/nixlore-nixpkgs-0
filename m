From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Sat, 27 Sep 2025 08:31:28 +0000
Message-ID: <430883.c3341401432@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3341401432
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this, but curiously only on my laptop (Framework 13 AI 300 Series). My desktop system (AMD Ryzen 7 5800X3D; AMD Radeon 7800XT) does _not_ experience this, despite sharing the same NixOS system configuration, save for the host-specific hardware modules _(`hardware-configuration.nix` & [`nixos-hardware`](https://github.com/NixOS/nixos-hardware) modules)_. I have _never_ seen this manifest on my desktop system in over a year across multiple NixOS releases. They both use Ext4 with LVM in the same format, resembling:
```
NAME                  FSTYPE      FSVER    LABEL        UUID                                   FSAVAIL FSUSE% MOUNTPOINTS
zram0                 swap        1        zram0        6d6c317d-6e07-462d-86bb-ea3d31c2fa3c                  [SWAP]
nvme0n1
├─nvme0n1p1           vfat        FAT32    FAT32_EFI    0FD1-4172                               946.6M     7% /boot
└─nvme0n1p2           LVM2_member LVM2 001              F7QtQ7-1JRO-Mgop-myQf-dBel-1NVt-2ztVsq
  ├─vg_system-lv_swap swap        1        lv_swap      61917e13-e81e-4d08-bc12-429975e80c77                  [SWAP]
  └─vg_system-lv_root ext4        1.0      lv_ext4_root 246d656d-0fd1-4172-b0d8-cc102d629c55      1.5T     4% /nix/store
                                                                                                              /
```
### [`nixos-hardware`](https://github.com/NixOS/nixos-hardware) Modules Used

This is the only real difference between both systems configuration-wise. The `hardware-configuration.nix` differing modules have just this diff; so nothing of note:
```patch
--- hosts/desktop/hardware-configuration.nix 2025-06-18 09:19:22.083605296 -0400
+++ hosts/laptop/hardware-configuration.nix 2025-06-18 09:19:22.083803421 -0400
@@ -17,9 +17,8 @@
   boot.initrd.availableKernelModules = [
     "nvme"
     "xhci_pci"
-    "ahci"
+    "thunderbolt"
     "usb_storage"
-    "usbhid"
     "sd_mod"
   ];
   boot.initrd.kernelModules = [ "dm-snapshot" ];
@@ -27,12 +26,12 @@
   boot.extraModulePackages = [ ];

   fileSystems."/" = {
-    device = "/dev/disk/by-label/a6a623e9-e73c-41f6-a6e0-4b5fe610e68c";
+    device = "/dev/disk/by-uuid/246d656d-0fd1-4172-b0d8-cc102d629c55";
     fsType = "ext4";
   };

   fileSystems."/boot" = {
-    device = "/dev/disk/by-uuid/E73C-41F6";
+    device = "/dev/disk/by-uuid/0FD1-4172";
     fsType = "vfat";
     options = [
       "fmask=0077"
@@ -40,21 +39,16 @@
     ];
   };

-  fileSystems."/mnt/lv_game" = {
-    device = "/dev/disk/by-uuid/106a37d2-fe05-4f79-83a1-34619b26c13c";
-    fsType = "ext4";
-  };
-
-  swapDevices = [ { device = "/dev/disk/by-uuid/0054fc55-e748-4210-81d9-1f8289fd13e5"; } ];
+  swapDevices = [
+    { device = "/dev/disk/by-uuid/61917e13-e81e-4d08-bc12-429975e80c77"; }
+  ];

   # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
   # (the default) this is the recommended approach. When using systemd-networkd it's
   # still possible to use this option, but it's recommended to use it in conjunction
   # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
   networking.useDHCP = lib.mkDefault true;
-  # networking.interfaces.enp5s0.useDHCP = lib.mkDefault true;
-  # networking.interfaces.enp6s0.useDHCP = lib.mkDefault true;
-  # networking.interfaces.wlp7s0.useDHCP = lib.mkDefault true;
+  # networking.interfaces.wlp192s0.useDHCP = lib.mkDefault true;

   nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
   hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
```
#### Desktop System

- [`common-cpu-amd`](https://github.com/NixOS/nixos-hardware/blob/master/common/cpu/amd/default.nix)
- [`common-cpu-amd-pstate`](https://github.com/NixOS/nixos-hardware/blob/master/common/cpu/amd/pstate.nix)
- [`common-cpu-amd-zenpower`](https://github.com/NixOS/nixos-hardware/blob/master/common/cpu/amd/zenpower.nix)
- [`common-gpu-amd`](https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/amd/default.nix)

#### Framework 13 Laptop System

- [`framework-amd-ai-300-series`](https://github.com/NixOS/nixos-hardware/blob/master/framework/13-inch/amd-ai-300-series/default.nix)

### Observations

- This issue _doesn't_ manifest always. It only shows in about 6 of 10 boots I'd say. _Possibly this is the case for you as well, @JohnRTitor, since you mention it "works" now?_
- This issue also presented on my old laptop (Lenovo Slim 7i Pro X). The same drive was transferred to the Framework unit.

The _"solution"_ did seem to help in my case as well:
```nix
{
  imports = [
    { systemd.services.systemd-vconsole-setup.after = [ "local-fs.target" ]; }
  ];
}
```
As discussed above, something here seems _very_ wrong. Considering the store is meant to be mounted in stage 1, and this service is in stage 2, the presented issue _should_ not even be possible. I haven't a clue as to what could be the reason here. The fact that everything will occasionally succeed is indicative of _something_, even if I don't know what precisely.

So unless I have a bad drive, I don't know what else to do. I've just lived with this issue since it isn't major for my case besides just obscuring the Plymouth loading screen with an ugly error message. I don't have much to add, but figured I'd throw my hat in here as well.

Here are what the error journal logs look like in my case when it happens:
```
sep 27 03:15:45 glados systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
sep 27 03:15:47 glados systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
sep 27 03:15:48 glados systemd[1]: sysroot-run-credentials-systemd\x2dvconsole\x2dsetup.service.mount: Deactivated successfully.
sep 27 03:15:49 glados systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
sep 27 03:15:50 glados systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
sep 27 03:15:50 glados systemd-vconsole-setup[795]: popen: /nix/store/xd9m9jkvrs8pbxvmkzkwviql33rd090j-gzip-1.14/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/la-latin1.map.gz: No such file or directory
sep 27 03:15:50 glados systemd-vconsole-setup[795]: popen: /nix/store/xd9m9jkvrs8pbxvmkzkwviql33rd090j-gzip-1.14/bin/gzip -d -c /nix/store/636smd4k2wgrhdzh3k806jmvliv5wl0n-kbd-2.7.1/share/keymaps/i386/qwerty/la-latin1.map.gz: No such file or directory
sep 27 03:15:50 glados systemd-vconsole-setup[795]: loadkeys: Unable to open file: la-latin1: No such file or directory
sep 27 03:15:50 glados systemd-vconsole-setup[791]: /nix/store/636smd4k2wgrhdzh3k806jmvliv5wl0n-kbd-2.7.1/bin/loadkeys failed with exit status 1.
sep 27 03:15:50 glados systemd[1]: systemd-vconsole-setup.service: Main process exited, code=exited, status=1/FAILURE
sep 27 03:15:50 glados systemd[1]: systemd-vconsole-setup.service: Failed with result 'exit-code'.
sep 27 03:15:50 glados systemd[1]: systemd-vconsole-setup.service: Consumed 12ms CPU time, 5.5M memory peak, 5.4M read from disk.
```

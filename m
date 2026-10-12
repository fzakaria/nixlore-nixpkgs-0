From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/61] treewide: Remove explicit systemd stage 1 enablement
Date: Mon, 12 Oct 2026 01:05:19 +0000
Message-ID: <573038.patch.ff4e60d244cb@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/ff4e60d244cbe36b45960758f69846d126e276a1
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/image-based-appliance.nix           | 1 -
 nixos/modules/system/boot/plymouth-tpm2-totp.md            | 5 +----
 nixos/modules/virtualisation/vz-vm.nix                     | 2 --
 nixos/tests/activation/etc-overlay-immutable.nix           | 1 -
 nixos/tests/activation/etc-overlay-mutable.nix             | 3 ---
 nixos/tests/activation/nixos-init.nix                      | 1 -
 nixos/tests/appliance-repart-image-verity-store.nix        | 5 +----
 nixos/tests/filesystems-overlayfs.nix                      | 2 --
 nixos/tests/ifstate/initrd-partial-broken-config.nix       | 1 -
 nixos/tests/ifstate/initrd-wireguard.nix                   | 1 -
 nixos/tests/ifstate/initrd.nix                             | 1 -
 nixos/tests/initrd-secrets-changing.nix                    | 1 -
 nixos/tests/initrd-secrets.nix                             | 1 -
 nixos/tests/luks-suspend.nix                               | 1 -
 nixos/tests/lvm2/systemd-stage-1.nix                       | 5 +----
 nixos/tests/nix-store-veritysetup.nix                      | 5 +----
 nixos/tests/non-default-filesystems.nix                    | 1 -
 nixos/tests/swap-file-btrfs.nix                            | 1 -
 nixos/tests/swap-partition.nix                             | 1 -
 nixos/tests/swap-random-encryption.nix                     | 1 -
 nixos/tests/systemd-initrd-bridge.nix                      | 1 -
 nixos/tests/systemd-initrd-btrfs-raid.nix                  | 5 +----
 nixos/tests/systemd-initrd-credentials.nix                 | 2 --
 nixos/tests/systemd-initrd-luks-fido2.nix                  | 2 --
 nixos/tests/systemd-initrd-luks-keyfile.nix                | 5 +----
 nixos/tests/systemd-initrd-luks-password.nix               | 5 +----
 nixos/tests/systemd-initrd-luks-tpm2.nix                   | 5 +----
 nixos/tests/systemd-initrd-luks-unl0kr.nix                 | 1 -
 nixos/tests/systemd-initrd-modprobe.nix                    | 3 +--
 nixos/tests/systemd-initrd-networkd-ssh.nix                | 1 -
 nixos/tests/systemd-initrd-networkd.nix                    | 1 -
 nixos/tests/systemd-initrd-non-nixos.nix                   | 2 --
 nixos/tests/systemd-initrd-simple.nix                      | 3 +--
 nixos/tests/systemd-initrd-swraid.nix                      | 5 +----
 nixos/tests/systemd-initrd-terminfo.nix                    | 5 +----
 nixos/tests/systemd-initrd-vconsole.nix                    | 7 ++-----
 nixos/tests/systemd-initrd-vlan.nix                        | 1 -
 nixos/tests/systemd-machinectl.nix                         | 1 -
 nixos/tests/systemd-pstore.nix                             | 1 -
 nixos/tests/systemd-repart.nix                             | 7 -------
 nixos/tests/systemd-resolved.nix                           | 1 -
 nixos/tests/systemd-sysusers-mutable.nix                   | 1 -
 .../systemd-sysusers-password-option-override-ordering.nix | 1 -
 nixos/tests/tzpfms.nix                                     | 1 -
 nixos/tests/userborn-immutable-etc.nix                     | 1 -
 nixos/tests/userborn-mutable-etc.nix                       | 1 -
 nixos/tests/userborn-static.nix                            | 1 -
 nixos/tests/userborn-subids-immutable-etc.nix              | 1 -
 48 files changed, 14 insertions(+), 97 deletions(-)

diff --git a/nixos/modules/profiles/image-based-appliance.nix b/nixos/modules/profiles/image-based-appliance.nix
index 67e173dd9366..18e5b64bd8a4 100644
--- a/nixos/modules/profiles/image-based-appliance.nix
+++ b/nixos/modules/profiles/image-based-appliance.nix
@@ -21,6 +21,5 @@
 
   # The system avoids interpreters as much as possible to reduce its attack
   # surface.
-  boot.initrd.systemd.enable = lib.mkDefault true;
   networking.useNetworkd = lib.mkDefault true;
 }
diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.md b/nixos/modules/system/boot/plymouth-tpm2-totp.md
index aecec001ca63..aed84d795ad4 100644
--- a/nixos/modules/system/boot/plymouth-tpm2-totp.md
+++ b/nixos/modules/system/boot/plymouth-tpm2-totp.md
@@ -8,11 +8,8 @@
 
 ```nix
 {
-  boot.plymouth.tpm2-totp.enable = true;
-
-  # Plymouth and systemd initrd/stage-1 are required:
   boot.plymouth.enable = true;
-  boot.initrd.systemd.enable = true;
+  boot.plymouth.tpm2-totp.enable = true;
 }
 ```
 
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index c6fdc6e3a697..77f6d9a3d919 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -236,8 +236,6 @@ in
       # Inbound connections go via vsock; loaded in the initrd so `systemd-ssh-generator` finds `/dev/vsock`.
       boot.initrd.kernelModules = [ "vmw_vsock_virtio_transport" ];
 
-      boot.initrd.systemd.enable = lib.mkDefault true;
-
       system.requiredKernelConfig = with config.lib.kernelConfig; [
         (isEnabled "VIRTIO_BLK")
         (isEnabled "VIRTIO_PCI")
diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
index febac2e016f2..f9739d0ae537 100644
--- a/nixos/tests/activation/etc-overlay-immutable.nix
+++ b/nixos/tests/activation/etc-overlay-immutable.nix
@@ -42,7 +42,6 @@
       # Prerequisites
       systemd.sysusers.enable = true;
       users.mutableUsers = false;
-      boot.initrd.systemd.enable = true;
       time.timeZone = "Utc";
 
       # The standard resolvconf service tries to write to /etc and crashes,
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index 3bfe85db8fdd..d2673bb6264d 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -39,9 +39,6 @@
         };
       };
 
-      # Prerequisites
-      boot.initrd.systemd.enable = true;
-
       specialisation.new-generation.configuration = {
         environment.etc."newgen".text = "newgen";
         # Regression test for https://github.com/NixOS/nixpkgs/issues/505475:
diff --git a/nixos/tests/activation/nixos-init.nix b/nixos/tests/activation/nixos-init.nix
index 2b3ee5c5ec55..30f125231ac8 100644
--- a/nixos/tests/activation/nixos-init.nix
+++ b/nixos/tests/activation/nixos-init.nix
@@ -8,7 +8,6 @@
   nodes.machine =
     { modulesPath, ... }:
     {
-      boot.initrd.systemd.enable = true;
       system.etc.overlay.enable = true;
       services.userborn.enable = true;
       boot.postBootCommands = lib.mkForce "";
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index 46c4c10bfcf1..50bb5327442a 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -55,10 +55,7 @@
         useEFIBoot = true;
       };
 
-      boot = {
-        loader.grub.enable = false;
-        initrd.systemd.enable = true;
-      };
+      boot.loader.grub.enable = false;
 
       system.image.id = "nixos-appliance";
 
diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
index f79f45187be9..8696a0520d75 100644
--- a/nixos/tests/filesystems-overlayfs.nix
+++ b/nixos/tests/filesystems-overlayfs.nix
@@ -27,8 +27,6 @@ in
   nodes.machine =
     { config, pkgs, ... }:
     {
-      boot.initrd.systemd.enable = true;
-
       virtualisation.fileSystems = {
         "/initrd-overlay" = {
           overlay = {
diff --git a/nixos/tests/ifstate/initrd-partial-broken-config.nix b/nixos/tests/ifstate/initrd-partial-broken-config.nix
index fe6396857d8a..5af153566fc3 100644
--- a/nixos/tests/ifstate/initrd-partial-broken-config.nix
+++ b/nixos/tests/ifstate/initrd-partial-broken-config.nix
@@ -51,7 +51,6 @@ in
           };
 
           systemd = {
-            enable = true;
             network.enable = false;
             services.boot-blocker = {
               before = [ "initrd.target" ];
diff --git a/nixos/tests/ifstate/initrd-wireguard.nix b/nixos/tests/ifstate/initrd-wireguard.nix
index 781d7505f87c..c7c50dad80c5 100644
--- a/nixos/tests/ifstate/initrd-wireguard.nix
+++ b/nixos/tests/ifstate/initrd-wireguard.nix
@@ -81,7 +81,6 @@ in
           };
 
           systemd = {
-            enable = true;
             network.enable = false;
             services.boot-blocker = {
               before = [ "initrd.target" ];
diff --git a/nixos/tests/ifstate/initrd.nix b/nixos/tests/ifstate/initrd.nix
index f21ca566f728..0f7305fc5155 100644
--- a/nixos/tests/ifstate/initrd.nix
+++ b/nixos/tests/ifstate/initrd.nix
@@ -37,7 +37,6 @@ in
         };
 
         systemd = {
-          enable = true;
           network.enable = false;
           services.boot-blocker = {
             before = [ "initrd.target" ];
diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
index 1ff8a9aabdcb..695ab03a11ef 100644
--- a/nixos/tests/initrd-secrets-changing.nix
+++ b/nixos/tests/initrd-secrets-changing.nix
@@ -27,7 +27,6 @@ testing.makeTest {
         "/run/test" = secret1InStore;
       };
       boot.initrd.systemd = {
-        enable = true;
         tmpfiles.settings."00-copy-secret" = {
           "/sysroot/secret-from-initramfs".C.argument = "/test";
         };
diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index ce0a54dac6c0..353739d2ff12 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -28,7 +28,6 @@ let
             "/run/test" = secretInStore;
           };
           boot.initrd.systemd = {
-            enable = true;
             tmpfiles.settings."00-copy-secret" = {
               "/sysroot/secret-from-initramfs".C.argument = "/test";
             };
diff --git a/nixos/tests/luks-suspend.nix b/nixos/tests/luks-suspend.nix
index d1aa4862a85e..ff1bf17d8447 100644
--- a/nixos/tests/luks-suspend.nix
+++ b/nixos/tests/luks-suspend.nix
@@ -57,7 +57,6 @@ in
       { pkgs, lib, ... }:
       {
         imports = [ commonMachine ];
-        boot.initrd.systemd.enable = true;
 
         # The test framework's qemu-vm module force-clears
         # boot.initrd.luks.devices via mkVMOverride (priority 10) when
diff --git a/nixos/tests/lvm2/systemd-stage-1.nix b/nixos/tests/lvm2/systemd-stage-1.nix
index c6aed70675e2..66785da03ba7 100644
--- a/nixos/tests/lvm2/systemd-stage-1.nix
+++ b/nixos/tests/lvm2/systemd-stage-1.nix
@@ -95,10 +95,7 @@ in
 
       environment.systemPackages = with pkgs; [ xfsprogs ];
       boot = {
-        initrd.systemd = {
-          enable = true;
-          emergencyAccess = true;
-        };
+        initrd.systemd.emergencyAccess = true;
         initrd.services.lvm.enable = true;
         kernelPackages = lib.mkIf (kernelPackages != null) kernelPackages;
       };
diff --git a/nixos/tests/nix-store-veritysetup.nix b/nixos/tests/nix-store-veritysetup.nix
index 031e1260e947..084b68c58616 100644
--- a/nixos/tests/nix-store-veritysetup.nix
+++ b/nixos/tests/nix-store-veritysetup.nix
@@ -41,10 +41,7 @@
       };
 
       boot.initrd = {
-        systemd = {
-          enable = true;
-          dmVerity.enable = true;
-        };
+        systemd.dmVerity.enable = true;
         nix-store-veritysetup.enable = true;
       };
 
diff --git a/nixos/tests/non-default-filesystems.nix b/nixos/tests/non-default-filesystems.nix
index c00d44755457..207fb678293b 100644
--- a/nixos/tests/non-default-filesystems.nix
+++ b/nixos/tests/non-default-filesystems.nix
@@ -67,7 +67,6 @@ with pkgs.lib;
           boot.initrd.supportedFilesystems = [ "btrfs" ];
 
           boot.initrd.systemd = {
-            enable = true;
             repart = {
               enable = true;
               device = disk;
diff --git a/nixos/tests/swap-file-btrfs.nix b/nixos/tests/swap-file-btrfs.nix
index 620639ae893f..177b6a8ffa96 100644
--- a/nixos/tests/swap-file-btrfs.nix
+++ b/nixos/tests/swap-file-btrfs.nix
@@ -11,7 +11,6 @@
 
       virtualisation.rootDevice = "/dev/vda";
 
-      boot.initrd.systemd.enable = true;
       virtualisation.fileSystems = {
         "/" = {
           device = config.virtualisation.rootDevice;
diff --git a/nixos/tests/swap-partition.nix b/nixos/tests/swap-partition.nix
index fa370be079c8..e2e6443f06d9 100644
--- a/nixos/tests/swap-partition.nix
+++ b/nixos/tests/swap-partition.nix
@@ -10,7 +10,6 @@
       virtualisation.rootDevice = "/dev/vda1";
 
       boot.initrd.systemd = {
-        enable = true;
         repart = {
           enable = true;
           device = "/dev/vda";
diff --git a/nixos/tests/swap-random-encryption.nix b/nixos/tests/swap-random-encryption.nix
index f977104d8dff..f1014461ff80 100644
--- a/nixos/tests/swap-random-encryption.nix
+++ b/nixos/tests/swap-random-encryption.nix
@@ -12,7 +12,6 @@
       virtualisation.rootDevice = "/dev/vda1";
 
       boot.initrd.systemd = {
-        enable = true;
         repart = {
           enable = true;
           device = "/dev/vda";
diff --git a/nixos/tests/systemd-initrd-bridge.nix b/nixos/tests/systemd-initrd-bridge.nix
index 7548787bc18c..37487838bc2b 100644
--- a/nixos/tests/systemd-initrd-bridge.nix
+++ b/nixos/tests/systemd-initrd-bridge.nix
@@ -15,7 +15,6 @@
     bridge =
       { config, lib, ... }:
       {
-        boot.initrd.systemd.enable = true;
         boot.initrd.network.enable = true;
         boot.initrd.systemd.services.boot-blocker = {
           before = [ "initrd.target" ];
diff --git a/nixos/tests/systemd-initrd-btrfs-raid.nix b/nixos/tests/systemd-initrd-btrfs-raid.nix
index 05caa522b0d7..17948b77815c 100644
--- a/nixos/tests/systemd-initrd-btrfs-raid.nix
+++ b/nixos/tests/systemd-initrd-btrfs-raid.nix
@@ -20,10 +20,7 @@
       boot.loader.efi.canTouchEfiVariables = true;
 
       environment.systemPackages = with pkgs; [ btrfs-progs ];
-      boot.initrd.systemd = {
-        enable = true;
-        emergencyAccess = true;
-      };
+      boot.initrd.systemd.emergencyAccess = true;
 
       specialisation.boot-btrfs-raid.configuration = {
         fileSystems = lib.mkVMOverride {
diff --git a/nixos/tests/systemd-initrd-credentials.nix b/nixos/tests/systemd-initrd-credentials.nix
index 7904ddc58476..3b356c021c59 100644
--- a/nixos/tests/systemd-initrd-credentials.nix
+++ b/nixos/tests/systemd-initrd-credentials.nix
@@ -16,8 +16,6 @@
     ];
 
     boot.kernelParams = [ "systemd.set_credential=cred-cmdline:secret-cmdline" ];
-
-    boot.initrd.systemd.enable = true;
   };
 
   testScript = ''
diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
index 3c191dcbf509..e4cba75705f9 100644
--- a/nixos/tests/systemd-initrd-luks-fido2.nix
+++ b/nixos/tests/systemd-initrd-luks-fido2.nix
@@ -26,8 +26,6 @@
 
       boot.loader.systemd-boot.enable = true;
 
-      boot.initrd.systemd.enable = true;
-
       environment.systemPackages = with pkgs; [ cryptsetup ];
 
       specialisation.boot-luks.configuration = {
diff --git a/nixos/tests/systemd-initrd-luks-keyfile.nix b/nixos/tests/systemd-initrd-luks-keyfile.nix
index b12e504a107a..85218fd60c86 100644
--- a/nixos/tests/systemd-initrd-luks-keyfile.nix
+++ b/nixos/tests/systemd-initrd-luks-keyfile.nix
@@ -25,10 +25,7 @@ in
       boot.loader.systemd-boot.enable = true;
 
       environment.systemPackages = with pkgs; [ cryptsetup ];
-      boot.initrd.systemd = {
-        enable = true;
-        emergencyAccess = true;
-      };
+      boot.initrd.systemd.emergencyAccess = true;
 
       specialisation.boot-luks.configuration = {
         boot.initrd.luks.devices = lib.mkVMOverride {
diff --git a/nixos/tests/systemd-initrd-luks-password.nix b/nixos/tests/systemd-initrd-luks-password.nix
index 8eeb9b178fa1..ff4d7e6c9abf 100644
--- a/nixos/tests/systemd-initrd-luks-password.nix
+++ b/nixos/tests/systemd-initrd-luks-password.nix
@@ -19,10 +19,7 @@
       boot.loader.systemd-boot.enable = true;
 
       environment.systemPackages = with pkgs; [ cryptsetup ];
-      boot.initrd.systemd = {
-        enable = true;
-        emergencyAccess = true;
-      };
+      boot.initrd.systemd.emergencyAccess = true;
 
       specialisation.boot-luks.configuration = {
         boot.initrd.luks.devices = lib.mkVMOverride {
diff --git a/nixos/tests/systemd-initrd-luks-tpm2.nix b/nixos/tests/systemd-initrd-luks-tpm2.nix
index 8628fc2b8a01..3d1661564547 100644
--- a/nixos/tests/systemd-initrd-luks-tpm2.nix
+++ b/nixos/tests/systemd-initrd-luks-tpm2.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "systemd-initrd-luks-tpm2";
 
@@ -20,9 +20,6 @@
       boot.initrd.availableKernelModules = [ "tpm_tis" ];
 
       environment.systemPackages = with pkgs; [ cryptsetup ];
-      boot.initrd.systemd = {
-        enable = true;
-      };
 
       specialisation.boot-luks.configuration = {
         boot.initrd.luks.devices = lib.mkVMOverride {
diff --git a/nixos/tests/systemd-initrd-luks-unl0kr.nix b/nixos/tests/systemd-initrd-luks-unl0kr.nix
index 4686fa0c5b02..0d9d6e21b04d 100644
--- a/nixos/tests/systemd-initrd-luks-unl0kr.nix
+++ b/nixos/tests/systemd-initrd-luks-unl0kr.nix
@@ -49,7 +49,6 @@ in
         ++ debugPackages;
       boot.initrd = {
         systemd = {
-          enable = true;
           emergencyAccess = true;
 
           storePaths = debugPackages;
diff --git a/nixos/tests/systemd-initrd-modprobe.nix b/nixos/tests/systemd-initrd-modprobe.nix
index 894de6e29ffd..ae6a1300a8ea 100644
--- a/nixos/tests/systemd-initrd-modprobe.nix
+++ b/nixos/tests/systemd-initrd-modprobe.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ ... }:
 {
   name = "systemd-initrd-modprobe";
 
@@ -6,7 +6,6 @@
     { pkgs, ... }:
     {
       testing.initrdBackdoor = true;
-      boot.initrd.systemd.enable = true;
       boot.initrd.kernelModules = [ "tcp_hybla" ]; # Load module in initrd.
       boot.extraModprobeConfig = ''
         options tcp_hybla rtt0=42
diff --git a/nixos/tests/systemd-initrd-networkd-ssh.nix b/nixos/tests/systemd-initrd-networkd-ssh.nix
index bf59c925875c..53854ef1ce61 100644
--- a/nixos/tests/systemd-initrd-networkd-ssh.nix
+++ b/nixos/tests/systemd-initrd-networkd-ssh.nix
@@ -8,7 +8,6 @@
       { config, pkgs, ... }:
       {
         testing.initrdBackdoor = true;
-        boot.initrd.systemd.enable = true;
         boot.initrd.systemd.contents."/etc/msg".text = "foo";
         boot.initrd.network = {
           enable = true;
diff --git a/nixos/tests/systemd-initrd-networkd.nix b/nixos/tests/systemd-initrd-networkd.nix
index ddc5966725db..475cee228e35 100644
--- a/nixos/tests/systemd-initrd-networkd.nix
+++ b/nixos/tests/systemd-initrd-networkd.nix
@@ -5,7 +5,6 @@ let
     { pkgs, ... }:
     {
       boot.initrd.systemd = {
-        enable = true;
         network.wait-online.timeout = 10;
         network.wait-online.anyInterface = true;
         targets.network-online.requiredBy = [ "initrd.target" ];
diff --git a/nixos/tests/systemd-initrd-non-nixos.nix b/nixos/tests/systemd-initrd-non-nixos.nix
index 0f564af6504a..e3495c4884e3 100644
--- a/nixos/tests/systemd-initrd-non-nixos.nix
+++ b/nixos/tests/systemd-initrd-non-nixos.nix
@@ -12,8 +12,6 @@ let
   '';
 
   common = {
-    boot.initrd.systemd.enable = true;
-
     virtualisation = {
       # tmpfs root, like real non-NixOS closure init= microvm consumers.
       diskImage = null;
diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
index b02616e1b772..cadbd03f9aec 100644
--- a/nixos/tests/systemd-initrd-simple.nix
+++ b/nixos/tests/systemd-initrd-simple.nix
@@ -1,10 +1,9 @@
-{ pkgs, ... }:
+{ ... }:
 {
   name = "systemd-initrd-simple";
 
   nodes.machine = {
     testing.initrdBackdoor = true;
-    boot.initrd.systemd.enable = true;
     virtualisation.fileSystems."/".autoResize = true;
   };
 
diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index 01fc9141997e..1778927a9cad 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -28,10 +28,7 @@
         MAILADDR test@example.com
       '';
       boot.initrd = {
-        systemd = {
-          enable = true;
-          emergencyAccess = true;
-        };
+        systemd.emergencyAccess = true;
         kernelModules = [ "raid0" ];
       };
 
diff --git a/nixos/tests/systemd-initrd-terminfo.nix b/nixos/tests/systemd-initrd-terminfo.nix
index 24870eaf428a..af6998001d60 100644
--- a/nixos/tests/systemd-initrd-terminfo.nix
+++ b/nixos/tests/systemd-initrd-terminfo.nix
@@ -7,10 +7,7 @@
   nodes.machine =
     { config, ... }:
     {
-      boot.initrd.systemd = {
-        enable = true;
-        extraBin.script = "${config.boot.initrd.systemd.package.util-linux}/bin/script";
-      };
+      boot.initrd.systemd.extraBin.script = "${config.boot.initrd.systemd.package.util-linux}/bin/script";
       testing.initrdBackdoor = true;
     };
 
diff --git a/nixos/tests/systemd-initrd-vconsole.nix b/nixos/tests/systemd-initrd-vconsole.nix
index 556679cdbb15..50cd439bb611 100644
--- a/nixos/tests/systemd-initrd-vconsole.nix
+++ b/nixos/tests/systemd-initrd-vconsole.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "systemd-initrd-vconsole";
 
@@ -12,10 +12,7 @@
         "systemd.log_level=warning"
       ];
 
-      boot.initrd.systemd = {
-        enable = true;
-        emergencyAccess = true;
-      };
+      boot.initrd.systemd.emergencyAccess = true;
 
       console = {
         earlySetup = true;
diff --git a/nixos/tests/systemd-initrd-vlan.nix b/nixos/tests/systemd-initrd-vlan.nix
index dd1b9ec8b6bf..63779138b641 100644
--- a/nixos/tests/systemd-initrd-vlan.nix
+++ b/nixos/tests/systemd-initrd-vlan.nix
@@ -33,7 +33,6 @@
     {
       # Node that will use initrd networking.
       server = network "1" // {
-        boot.initrd.systemd.enable = true;
         boot.initrd.network.enable = true;
         boot.initrd.systemd.services.boot-blocker = {
           before = [ "initrd.target" ];
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 8a525a036977..89ff5dab3277 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -76,7 +76,6 @@ let
   profile-guest-vmspawn = {
     imports = [ ../modules/profiles/qemu-guest.nix ];
 
-    boot.initrd.systemd.enable = true;
     # root is defined by systemd-vmspawn
     boot.initrd.systemd.root = null;
 
diff --git a/nixos/tests/systemd-pstore.nix b/nixos/tests/systemd-pstore.nix
index 7b9fc2f5142a..72adb42b8032 100644
--- a/nixos/tests/systemd-pstore.nix
+++ b/nixos/tests/systemd-pstore.nix
@@ -3,7 +3,6 @@
 
   nodes.machine = {
     virtualisation.useEFIBoot = true;
-    boot.initrd.systemd.enable = true;
     testing.initrdBackdoor = true;
   };
 
diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index ebc487a8c1bc..63d8177dc637 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -92,8 +92,6 @@ in
       {
         imports = [ common ];
 
-        boot.initrd.systemd.enable = true;
-
         boot.initrd.systemd.repart.enable = true;
         systemd.repart.partitions = {
           "10-root" = {
@@ -128,8 +126,6 @@ in
       {
         imports = [ common ];
 
-        boot.initrd.systemd.enable = true;
-
         boot.initrd.availableKernelModules = [ "dm_crypt" ];
         boot.initrd.luks.devices = lib.mkVMOverride {
           created-crypt = {
@@ -249,8 +245,6 @@ in
           copyChannel = false;
         };
 
-        boot.initrd.systemd.enable = true;
-
         boot.initrd.systemd.repart.enable = true;
         boot.initrd.systemd.repart.device = "/dev/vda";
         systemd.repart.partitions = {
@@ -301,7 +295,6 @@ in
 
           initrd = {
             systemd = {
-              enable = true;
               # avoids reaching cryptsetup.target before recreation of the
               # "state" volume completed, during the factory reset and tries to
               # ensure that devices are retriggered before trying to work with them.
diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index 15243097c07f..a4d2e2512eb8 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -98,7 +98,6 @@
 
       testing.initrdBackdoor = true;
       boot.initrd = {
-        systemd.enable = true;
         systemd.initrdBin = [ pkgs.iputils ];
         network.enable = true;
         services.resolved.enable = true;
diff --git a/nixos/tests/systemd-sysusers-mutable.nix b/nixos/tests/systemd-sysusers-mutable.nix
index b0526d524584..6fa96b890390 100644
--- a/nixos/tests/systemd-sysusers-mutable.nix
+++ b/nixos/tests/systemd-sysusers-mutable.nix
@@ -20,7 +20,6 @@ in
 
       # Prerequisites
       system.etc.overlay.enable = true;
-      boot.initrd.systemd.enable = true;
       boot.kernelPackages = pkgs.linuxPackages_latest;
 
       # Override the empty root password set by the test instrumentation
diff --git a/nixos/tests/systemd-sysusers-password-option-override-ordering.nix b/nixos/tests/systemd-sysusers-password-option-override-ordering.nix
index 4622459e77df..d9b7648a1a7f 100644
--- a/nixos/tests/systemd-sysusers-password-option-override-ordering.nix
+++ b/nixos/tests/systemd-sysusers-password-option-override-ordering.nix
@@ -18,7 +18,6 @@ in
   nodes.machine = {
     systemd.sysusers.enable = true;
     system.etc.overlay.enable = true;
-    boot.initrd.systemd.enable = true;
 
     users.mutableUsers = true;
 
diff --git a/nixos/tests/tzpfms.nix b/nixos/tests/tzpfms.nix
index 8bd9131140ec..4148a87ece1b 100644
--- a/nixos/tests/tzpfms.nix
+++ b/nixos/tests/tzpfms.nix
@@ -17,7 +17,6 @@
       ];
 
       boot = {
-        initrd.systemd.enable = true;
         loader = {
           systemd-boot.enable = true;
           timeout = 0;
diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
index dc34537b9b51..4e9f8eac25b5 100644
--- a/nixos/tests/userborn-immutable-etc.nix
+++ b/nixos/tests/userborn-immutable-etc.nix
@@ -5,7 +5,6 @@ let
 
   common = {
     services.userborn.enable = true;
-    boot.initrd.systemd.enable = true;
     networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;
diff --git a/nixos/tests/userborn-mutable-etc.nix b/nixos/tests/userborn-mutable-etc.nix
index 020c29a048b9..e9d23a8bb232 100644
--- a/nixos/tests/userborn-mutable-etc.nix
+++ b/nixos/tests/userborn-mutable-etc.nix
@@ -5,7 +5,6 @@ let
 
   common = {
     services.userborn.enable = true;
-    boot.initrd.systemd.enable = true;
     system.etc.overlay = {
       enable = true;
       mutable = true;
diff --git a/nixos/tests/userborn-static.nix b/nixos/tests/userborn-static.nix
index e1d5cf259a7d..88fad7bf31bb 100644
--- a/nixos/tests/userborn-static.nix
+++ b/nixos/tests/userborn-static.nix
@@ -8,7 +8,6 @@ let
       enable = true;
       static = true;
     };
-    boot.initrd.systemd.enable = true;
     networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;
diff --git a/nixos/tests/userborn-subids-immutable-etc.nix b/nixos/tests/userborn-subids-immutable-etc.nix
index 9706271d21e8..b459f4029f21 100644
--- a/nixos/tests/userborn-subids-immutable-etc.nix
+++ b/nixos/tests/userborn-subids-immutable-etc.nix
@@ -6,7 +6,6 @@
 let
   common = {
     services.userborn.enable = true;
-    boot.initrd.systemd.enable = true;
     networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;

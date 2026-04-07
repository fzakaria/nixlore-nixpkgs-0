From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] nixos/profiles/minimal/bootable: init
Date: Tue, 07 Apr 2026 21:44:00 +0000
Message-ID: <507740.patch.b0a808231b92@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/b0a808231b927170510e1cafc3b4665cc682f14b
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a minimal module profile for lib.nixos.evalModules that produces
a bootable NixOS system with 53 modules (vs ~1680 in module-list.nix).

Includes: kernel, systemd initrd, systemd stage 2, PAM, udev, getty,
and UKI boot support. No networking stack — users add networkd,
NetworkManager, or whatever they need in their own config.

The test (nixos/tests/minimal-bootable.nix) builds a UKI + GPT disk
image (via systemd-repart) and boots it in QEMU with OVMF, verifying
the system reaches a login prompt and systemd reports 'running'.
Since the minimal toplevel has no test-driver backdoor agent, the
test uses OCR on the VGA console to drive the login and poweroff.
---
 nixos/modules/profiles/minimal/bootable.nix | 107 +++++++++++++
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/minimal-bootable.nix            | 166 ++++++++++++++++++++
 3 files changed, 274 insertions(+)
 create mode 100644 nixos/modules/profiles/minimal/bootable.nix
 create mode 100644 nixos/tests/minimal-bootable.nix

diff --git a/nixos/modules/profiles/minimal/bootable.nix b/nixos/modules/profiles/minimal/bootable.nix
new file mode 100644
index 000000000000..7bab7f62f658
--- /dev/null
+++ b/nixos/modules/profiles/minimal/bootable.nix
@@ -0,0 +1,107 @@
+/*
+  A minimal set of NixOS modules that produces a bootable system.
+
+  This is meant to be used with `lib.nixos.evalModules` (the minimal
+  entrypoint that loads zero modules by default). It includes only what
+  is needed for: kernel, systemd initrd, systemd stage 2, a login
+  getty, and basic networking via systemd-networkd.
+
+  Notably absent: nix daemon, bootloader (use UKI or external), X11,
+  NetworkManager, firewall, containers, and ~1500 other modules from
+  the full `module-list.nix`.
+
+  Usage:
+
+    let
+      nixosLib = import (nixpkgs + "/nixos/lib") {
+        lib = import (nixpkgs + "/lib");
+        featureFlags.minimalModules = {};
+      };
+    in
+    nixosLib.evalModules {
+      modules = [
+        (nixpkgs + "/nixos/modules/profiles/minimal/bootable.nix")
+        {
+          nixpkgs.hostPlatform = "x86_64-linux";
+          fileSystems."/".device = "/dev/disk/by-label/nixos";
+          fileSystems."/".fsType = "ext4";
+        }
+      ];
+    }
+
+  See also: nixos/tests/minimal-bootable.nix
+*/
+{ lib, modulesPath, ... }:
+{
+
+  imports = [
+    # Module system plumbing
+    (modulesPath + "/misc/nixpkgs.nix")
+    (modulesPath + "/misc/assertions.nix")
+    (modulesPath + "/misc/lib.nix")
+    (modulesPath + "/misc/ids.nix")
+    (modulesPath + "/misc/extra-arguments.nix")
+    (modulesPath + "/misc/meta.nix")
+    (modulesPath + "/misc/version.nix")
+    (modulesPath + "/misc/passthru.nix")
+
+    # Activation & toplevel
+    (modulesPath + "/system/activation/nixos-init.nix")
+    (modulesPath + "/system/activation/pre-switch-check.nix")
+    (modulesPath + "/system/activation/top-level.nix")
+    (modulesPath + "/system/activation/activation-script.nix")
+    (modulesPath + "/system/activation/activatable-system.nix")
+    (modulesPath + "/system/activation/bootspec.nix")
+    (modulesPath + "/system/activation/specialisation.nix")
+
+    # Boot chain (kernel → systemd initrd → stage 2 → systemd)
+    (modulesPath + "/system/boot/kernel.nix")
+    (modulesPath + "/system/boot/modprobe.nix")
+    (modulesPath + "/system/boot/stage-1.nix")
+    (modulesPath + "/system/boot/stage-2.nix")
+    (modulesPath + "/system/boot/systemd.nix")
+    (modulesPath + "/system/boot/systemd/tmpfiles.nix")
+    (modulesPath + "/system/boot/systemd/journald.nix")
+    (modulesPath + "/system/boot/systemd/logind.nix")
+    (modulesPath + "/system/boot/systemd/user.nix")
+    (modulesPath + "/system/boot/systemd/initrd.nix")
+    (modulesPath + "/system/boot/systemd/sysusers.nix")
+
+    # UKI + EFI (no bootloader)
+    (modulesPath + "/system/boot/uki.nix")
+    (modulesPath + "/system/boot/loader/loader.nix")
+    (modulesPath + "/system/boot/loader/efi.nix")
+
+    # /etc, environment, programs
+    (modulesPath + "/system/etc/etc-activation.nix")
+    (modulesPath + "/config/shells-environment.nix")
+    (modulesPath + "/config/system-environment.nix")
+    (modulesPath + "/config/system-path.nix")
+    (modulesPath + "/config/locale.nix")
+    (modulesPath + "/config/i18n.nix")
+    (modulesPath + "/config/console.nix")
+    (modulesPath + "/config/terminfo.nix")
+    (modulesPath + "/config/sysctl.nix")
+    (modulesPath + "/config/nsswitch.nix")
+    (modulesPath + "/programs/environment.nix")
+    (modulesPath + "/programs/bash/bash.nix")
+    (modulesPath + "/programs/shadow.nix")
+
+    # Users & security
+    (modulesPath + "/config/users-groups.nix")
+    (modulesPath + "/security/pam.nix")
+    (modulesPath + "/security/wrappers/default.nix")
+
+    # Hardware & filesystems
+    (modulesPath + "/services/hardware/udev.nix")
+    (modulesPath + "/tasks/filesystems.nix")
+    (modulesPath + "/tasks/filesystems/ext.nix")
+    (modulesPath + "/tasks/filesystems/vfat.nix")
+
+    # Services
+    (modulesPath + "/services/ttys/getty.nix")
+    (modulesPath + "/services/system/userborn.nix")
+    (modulesPath + "/services/system/nscd.nix")
+    (modulesPath + "/services/system/dbus.nix")
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3dc717dbd2d2..8d4bd2875fc4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1030,6 +1030,7 @@ in
   minecraft-server = runTest ./minecraft-server.nix;
   minidlna = runTest ./minidlna.nix;
   miniflux = runTest ./miniflux.nix;
+  minimal-bootable = runTest ./minimal-bootable.nix;
   minio = runTest ./minio.nix;
   miracle-wm = runTest ./miracle-wm.nix;
   miriway = runTest ./miriway.nix;
diff --git a/nixos/tests/minimal-bootable.nix b/nixos/tests/minimal-bootable.nix
new file mode 100644
index 000000000000..0b93ad4f30c6
--- /dev/null
+++ b/nixos/tests/minimal-bootable.nix
@@ -0,0 +1,166 @@
+# Boot test for the minimal/bootable.nix profile.
+#
+# Builds a UKI + disk image (ESP + ext4 root via systemd-repart) from
+# the minimal profile, then boots the image in QEMU with OVMF and
+# verifies the system reaches a login prompt.
+#
+# The profile's toplevel has no test-driver backdoor agent, so the
+# test uses OCR on the VGA console (wait_for_text / send_chars)
+# instead of machine.succeed().
+{
+  pkgs,
+  lib,
+  ...
+}:
+let
+  nixosLib = import (pkgs.path + "/nixos/lib/default.nix") {
+    featureFlags.minimalModules = { };
+  };
+
+  nixos = nixosLib.evalModules {
+    modules = [
+      ../modules/profiles/minimal/bootable.nix
+      ../modules/image/repart.nix
+      # repart.nix imports repart-verity-store.nix which sets
+      # boot.initrd.systemd.dmVerity.enable, so we need dm-verity.nix
+      # for the option declaration (not actually used).
+      ../modules/system/boot/systemd/dm-verity.nix
+      {
+        nixpkgs.pkgs = pkgs;
+
+        boot.initrd.systemd.enable = true;
+        boot.loader.efi.canTouchEfiVariables = false;
+
+        # Kernel modules needed to mount the root FS
+        boot.initrd.availableKernelModules = [
+          "ext4"
+          "sd_mod"
+          "ahci"
+          "virtio_blk"
+          "virtio_pci"
+        ];
+
+        # Emit to serial and VGA so OCR works and logs are captured
+        boot.kernelParams = [
+          "console=ttyS0,115200"
+          "console=tty0"
+        ];
+
+        # Passwordless root for the OCR login step
+        users.users.root.initialHashedPassword = "";
+
+        # Image metadata (used by UKI filename and os-release)
+        system.image.id = "minimal-nixos";
+        system.image.version = "1";
+
+        fileSystems."/" = {
+          device = "/dev/disk/by-label/nixos";
+          fsType = "ext4";
+        };
+        fileSystems."/boot" = {
+          device = "/dev/disk/by-label/ESP";
+          fsType = "vfat";
+        };
+
+        # GPT disk image: ESP partition containing the UKI, plus ext4 root.
+        image.repart = {
+          sectorSize = 512; # OVMF doesn't support 4096-byte sectors
+          partitions = {
+            "10-esp" = {
+              contents = {
+                "/EFI/BOOT/BOOTX64.EFI".source =
+                  "${nixos.config.system.build.uki}/${nixos.config.system.boot.loader.ukiFile}";
+              };
+              repartConfig = {
+                Type = "esp";
+                Format = "vfat";
+                SizeMinBytes = "64M";
+              };
+            };
+            "20-root" = {
+              storePaths = [ nixos.config.system.build.toplevel ];
+              repartConfig = {
+                Type = "root";
+                Format = "ext4";
+                Label = "nixos";
+                Minimize = "guess";
+              };
+            };
+          };
+        };
+
+        system.stateVersion = "26.05";
+      }
+    ];
+  };
+
+  image = nixos.config.system.build.image;
+  diskImage = "${image}/${nixos.config.image.fileName}";
+in
+{
+  name = "minimal-bootable";
+
+  enableOCR = true;
+
+  nodes.machine = {
+    # The test runner itself is a full NixOS system — we override
+    # its disk image with our pre-built minimal one via
+    # NIX_DISK_IMAGE in the test script.
+    virtualisation.directBoot.enable = false;
+    virtualisation.mountHostNixStore = false;
+    virtualisation.useEFIBoot = true;
+    virtualisation.fileSystems = lib.mkForce {
+      "/" = {
+        device = "/dev/disk/by-label/nixos";
+        fsType = "ext4";
+      };
+    };
+    boot.loader.grub.enable = false;
+  };
+
+  testScript = ''
+    import os
+    import subprocess
+    import tempfile
+
+    # Copy the read-only image to a writable qcow2 overlay.
+    tmp_disk_image = tempfile.NamedTemporaryFile()
+    subprocess.run(
+        [
+            "${pkgs.qemu_kvm}/bin/qemu-img",
+            "create",
+            "-f",
+            "qcow2",
+            "-b",
+            "${diskImage}",
+            "-F",
+            "raw",
+            tmp_disk_image.name,
+        ],
+        check=True,
+    )
+    os.environ["NIX_DISK_IMAGE"] = tmp_disk_image.name
+
+    machine.start()
+
+    # Wait for the login prompt on the VGA console.
+    machine.wait_for_text("login:", timeout=120)
+
+    # Log in as root with the empty password and verify the shell
+    # is reachable via OCR.
+    machine.send_chars("root\n")
+    machine.wait_for_text("root@nixos", timeout=30)
+
+    # systemctl is-system-running --wait blocks until boot is
+    # complete and reports running/degraded/…; the OCR needs a
+    # single word to match.
+    machine.send_chars("systemctl is-system-running --wait\n")
+    machine.wait_for_text("running", timeout=60)
+
+    machine.send_chars("hostname\n")
+    machine.wait_for_text("nixos", timeout=10)
+
+    machine.send_chars("poweroff\n")
+    machine.wait_for_console_text("Power down", timeout=30)
+  '';
+}

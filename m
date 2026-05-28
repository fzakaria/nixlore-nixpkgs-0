From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/systemd-initrd-luks-password-to-keyfile: init
Date: Thu, 28 May 2026 06:13:46 +0000
Message-ID: <525118.patch.4c7755bf0391@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118/commits/4c7755bf03915e4857a7a79b454db78593ac6ad8
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 ...ystemd-initrd-luks-password-to-keyfile.nix | 82 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  1 +
 3 files changed, 84 insertions(+)
 create mode 100644 nixos/tests/systemd-initrd-luks-password-to-keyfile.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 799c3d5d9791..37877d788db2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1608,6 +1608,7 @@ in
   systemd-initrd-luks-fido2 = runTest ./systemd-initrd-luks-fido2.nix;
   systemd-initrd-luks-keyfile = runTest ./systemd-initrd-luks-keyfile.nix;
   systemd-initrd-luks-password = runTest ./systemd-initrd-luks-password.nix;
+  systemd-initrd-luks-password-to-keyfile = runTest ./systemd-initrd-luks-password-to-keyfile.nix;
   systemd-initrd-luks-tpm2 = runTest ./systemd-initrd-luks-tpm2.nix;
   systemd-initrd-luks-unl0kr = runTest ./systemd-initrd-luks-unl0kr.nix;
   systemd-initrd-modprobe = runTest ./systemd-initrd-modprobe.nix;
diff --git a/nixos/tests/systemd-initrd-luks-password-to-keyfile.nix b/nixos/tests/systemd-initrd-luks-password-to-keyfile.nix
new file mode 100644
index 000000000000..e17c27f8a0ff
--- /dev/null
+++ b/nixos/tests/systemd-initrd-luks-password-to-keyfile.nix
@@ -0,0 +1,82 @@
+{ lib, ... }:
+{
+  name = "systemd-initrd-luks-password-to-keyfile";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Use systemd-boot
+      virtualisation = {
+        emptyDiskImages = [
+          512
+          512
+          512
+        ];
+        useBootLoader = true;
+        # Booting off the encrypted disk requires an available init script
+        mountHostNixStore = true;
+        useEFIBoot = true;
+      };
+      boot.loader.systemd-boot.enable = true;
+
+      environment.systemPackages = [ pkgs.cryptsetup ];
+      boot.initrd.systemd = {
+        enable = true;
+        emergencyAccess = true;
+      };
+
+      specialisation.boot-luks.configuration = {
+        boot.initrd.luks.devices = lib.mkVMOverride {
+          cryptkey.device = "/dev/vdb";
+          cryptroot = {
+            device = "/dev/vdc";
+            keyFile = "/dev/mapper/cryptkey";
+            keyFileSize = 1024;
+          };
+          cryptroot2 = {
+            device = "/dev/vdd";
+            keyFile = "/dev/mapper/cryptkey";
+            keyFileSize = 1024;
+          };
+        };
+        virtualisation.rootDevice = "/dev/mapper/cryptroot";
+        # test mounting device unlocked in initrd after switching root
+        virtualisation.fileSystems."/cryptroot2" = {
+          device = "/dev/mapper/cryptroot2";
+          fsType = "auto";
+        };
+      };
+    };
+
+  testScript = /* python */ ''
+    # Create encrypted volume
+    machine.wait_for_unit("multi-user.target")
+
+    machine.succeed("echo -n supersecret | cryptsetup luksFormat -q --iter-time=1 /dev/vdb -")
+    machine.succeed("echo -n supersecret | cryptsetup luksOpen   -q               /dev/vdb cryptkey")
+    machine.succeed("dd if=/dev/urandom of=/dev/mapper/cryptkey bs=1024 count=1")
+
+    machine.succeed("cryptsetup luksFormat -q --keyfile-size 1024 /dev/vdc /dev/mapper/cryptkey")
+    machine.succeed("cryptsetup luksFormat -q --keyfile-size 1024 /dev/vdd /dev/mapper/cryptkey")
+
+    machine.succeed("cryptsetup luksOpen -q --keyfile-size 1024 --key-file /dev/mapper/cryptkey /dev/vdc cryptroot")
+    machine.succeed("cryptsetup luksOpen -q --keyfile-size 1024 --key-file /dev/mapper/cryptkey /dev/vdd cryptroot2")
+
+    machine.succeed("mkfs.ext4 /dev/mapper/cryptroot")
+    machine.succeed("mkfs.ext4 /dev/mapper/cryptroot2")
+
+    # Boot from the encrypted disk
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("sync")
+    machine.crash()
+
+    # Boot and decrypt the disk
+    machine.start()
+    machine.wait_for_console_text("Please enter passphrase for disk cryptkey")
+    machine.send_console("supersecret\n")
+    machine.wait_for_unit("multi-user.target")
+
+    assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount"), "/dev/mapper/cryptroot do not appear in mountpoints list"
+    assert "/dev/mapper/cryptroot2 on /cryptroot2 type ext4" in machine.succeed("mount")
+  '';
+}
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e589188a6099..fabd99e15c52 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -753,6 +753,7 @@ stdenv.mkDerivation (finalAttrs: {
             systemd-initrd-luks-keyfile
             systemd-initrd-luks-empty-passphrase
             systemd-initrd-luks-password
+            systemd-initrd-luks-password-to-keyfile
             systemd-initrd-luks-tpm2
             systemd-initrd-modprobe
             systemd-initrd-shutdown

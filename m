From: "Niko Klanecek" <niko@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/ec2-image: boot test VM with OVMF firmware
Date: Tue, 14 Apr 2026 16:56:25 +0000
Message-ID: <510022.patch.129f6e0c4873@nixpkgs.nixlore.dev>
In-Reply-To: <510022@nixpkgs.nixlore.dev>
References: <510022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510022/commits/129f6e0c487319418f29a980092b995e0daada28
X-GitHub-Login: nkk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EC2 image is now UEFI-only, so the test VM needs UEFI firmware.

- Attach OVMF pflash drives (firmware + writable vars)
- Use qemuCommon.qemuSerialDevice for the console kernel parameter
- Add -machine virt -cpu cortex-a72 on aarch64 (no default machine
  type, and -cpu max crashes OVMF under TCG)
---
 nixos/tests/ec2-image.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b54b153bd52e..137de8eab2f6 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -13,6 +13,10 @@ let
   inherit (lib) mkAfter mkForce;
   pkgs = config.node.pkgs;
 
+  qemuCommon = import ../lib/qemu-common.nix {
+    inherit lib;
+    inherit (pkgs) stdenv;
+  };
   imdsServer = import ./common/imds-server.nix { inherit pkgs; };
 
   # Build an EC2 image configuration
@@ -31,10 +35,12 @@ let
           # the configuration in virtualisation/amazon-image.nix.
           systemd.services."serial-getty@ttyS0".enable = mkForce false;
 
-          # Make /dev/console point to serial console for proper capture
-          # test-instrumentation.nix adds console=tty0, so we need to add console=ttyS0 AFTER it
-          # The last console= parameter takes precedence for /dev/console
-          boot.kernelParams = mkAfter [ "console=ttyS0" ];
+          # Make /dev/console point to the correct serial device for capture.
+          # test-instrumentation.nix adds console=tty0, so we append the
+          # architecture-appropriate serial device AFTER it (last console=
+          # parameter takes precedence for /dev/console). On x86_64 this is
+          # ttyS0 (16550A), on aarch64 it is ttyAMA0 (PL011).
+          boot.kernelParams = mkAfter [ "console=${qemuCommon.qemuSerialDevice}" ];
 
           # Configure VLAN networking to match test framework setup
           networking.interfaces.eth0 = {
@@ -180,8 +186,17 @@ in
             + f" -netdev 'user,id=ec2meta,net=169.0.0.0/8,guestfwd=tcp:169.254.169.254:80-cmd:${lib.getExe imdsServer} {metadata_dir}'"
         )
 
+        # UEFI firmware: writable copy of vars (OVMF needs to write NVRAM)
+        import shutil
+        efi_vars = os.path.join(image_dir, "efivars.fd")
+        shutil.copy2("${pkgs.OVMF.variables}", efi_vars)
+        os.chmod(efi_vars, 0o644)
+
         start_command = (
             "qemu-kvm -m 1024"
+            + "${if pkgs.stdenv.hostPlatform.isAarch64 then " -machine virt -cpu cortex-a72" else ""}"
+            + " -drive if=pflash,format=raw,unit=0,readonly=on,file=${pkgs.OVMF.firmware}"
+            + f" -drive if=pflash,format=raw,unit=1,file={efi_vars}"
             + f" -drive file={disk_image},if=virtio,werror=report"
             + vlan_net
             + metadata_net

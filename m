From: "Hussain Miyaziwala" <hussain_miya@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix OP-TEE Test - Adjust kernel + ram offsets, include kernel module
Date: Thu, 09 Jul 2026 17:39:14 +0000
Message-ID: <540068.patch.ee56d6698346@nixpkgs.nixlore.dev>
In-Reply-To: <540068@nixpkgs.nixlore.dev>
References: <540068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540068/commits/ee56d6698346eb93cb000421627aa1ee2e5999d2
X-GitHub-Login: Hussainity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/optee.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
index 2d7c80bda78c..08377a84a188 100644
--- a/nixos/tests/optee.nix
+++ b/nixos/tests/optee.nix
@@ -4,7 +4,6 @@
 
   meta = {
     maintainers = with lib.maintainers; [ jmbaur ];
-    broken = pkgs.stdenv.hostPlatform.isAarch64;
   };
 
   nodes.machine =
@@ -17,7 +16,8 @@
       uboot = ubootQemuAarch64.overrideAttrs (old: {
         postPatch = (old.postPatch or "") + ''
           substituteInPlace board/emulation/qemu-arm/qemu-arm.env \
-            --replace-fail "ramdisk_addr_r=0x44000000" "ramdisk_addr_r=0x46000000"
+            --replace-fail "kernel_addr_r=0x40400000" "kernel_addr_r=0x50000000" \
+            --replace-fail "ramdisk_addr_r=0x44000000" "ramdisk_addr_r=0x58000000"
         '';
       });
 
@@ -53,6 +53,7 @@
 
       # VM boots up via qfw
       boot.loader.grub.enable = false;
+      boot.kernelModules = [ "optee" ];
 
       services.tee-supplicant = {
         enable = true;

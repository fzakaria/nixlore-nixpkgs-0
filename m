From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/61] nixos/fs/ext: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:26 +0000
Message-ID: <573038.patch.dd3b0ed75c66@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/dd3b0ed75c66ef74b17f6eda667962023d69e7c7
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/ext.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/ext.nix b/nixos/modules/tasks/filesystems/ext.nix
index 883df9e5b379..06a697a2df46 100644
--- a/nixos/modules/tasks/filesystems/ext.nix
+++ b/nixos/modules/tasks/filesystems/ext.nix
@@ -17,25 +17,16 @@ in
 {
   config = {
 
-    system.fsPackages = lib.mkIf (config.boot.initrd.systemd.enable -> (inInitrd || inSystem)) [
+    system.fsPackages = lib.mkIf (inInitrd || inSystem) [
       pkgs.e2fsprogs
     ];
 
     # As of kernel 4.3, there is no separate ext3 driver (they're also handled by ext4.ko)
-    boot.initrd.availableKernelModules = lib.mkIf (config.boot.initrd.systemd.enable -> inInitrd) [
+    boot.initrd.availableKernelModules = lib.mkIf inInitrd [
       "ext2"
       "ext4"
     ];
 
-    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-      # Copy e2fsck and friends.
-      copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/e2fsck
-      copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/tune2fs
-      ln -sv e2fsck $out/bin/fsck.ext2
-      ln -sv e2fsck $out/bin/fsck.ext3
-      ln -sv e2fsck $out/bin/fsck.ext4
-    '';
-
     boot.initrd.systemd.initrdBin = lib.mkIf inInitrd [ pkgs.e2fsprogs ];
 
   };

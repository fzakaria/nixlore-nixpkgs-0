From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems/ext: Enable by default with systemd initrd
Date: Wed, 10 Sep 2025 06:12:55 +0000
Message-ID: <441682.patch.d713faed3a15@nixpkgs.nixlore.dev>
In-Reply-To: <441682@nixpkgs.nixlore.dev>
References: <441682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441682/commits/d713faed3a15477042f0c15d510760bae58994ff
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS has traditionally enabled the `ext` family of file systems by
default. Originally, when switching to systemd initrd, we wanted to
transition to making this explicit so that initrds could be made
without `ext`. The problem is that anyone with `fsType = "auto";` for
an `ext` file system in initrd will fail to boot, which is not really
an acceptable regression as we switch to systemd initrd by default.

At the time, we didn't have the ability to set
`boot.initrd.supportedFilesystems.ext4 = false;` like we do now. With
the new attr-style `supportedFilesystems`, anyone who wants to get
`ext` out of their initrd can explicitly disable it.

In hindsight, this is probably what #225352 was really about.
---
 nixos/modules/tasks/filesystems/ext.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/ext.nix b/nixos/modules/tasks/filesystems/ext.nix
index 883df9e5b379..cabc6b7c144b 100644
--- a/nixos/modules/tasks/filesystems/ext.nix
+++ b/nixos/modules/tasks/filesystems/ext.nix
@@ -17,17 +17,20 @@ in
 {
   config = {
 
-    system.fsPackages = lib.mkIf (config.boot.initrd.systemd.enable -> (inInitrd || inSystem)) [
+    boot.supportedFilesystems.ext4 = lib.mkDefault true;
+    boot.initrd.supportedFilesystems.ext4 = lib.mkDefault true;
+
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
+    boot.initrd.extraUtilsCommands = lib.mkIf ((!config.boot.initrd.systemd.enable) && inInitrd) ''
       # Copy e2fsck and friends.
       copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/e2fsck
       copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/tune2fs
@@ -36,7 +39,9 @@ in
       ln -sv e2fsck $out/bin/fsck.ext4
     '';
 
-    boot.initrd.systemd.initrdBin = lib.mkIf inInitrd [ pkgs.e2fsprogs ];
+    boot.initrd.systemd.initrdBin = lib.mkIf (config.boot.initrd.systemd.enable && inInitrd) [
+      pkgs.e2fsprogs
+    ];
 
   };
 }

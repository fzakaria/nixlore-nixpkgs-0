From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] nixos/iso-image: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:22 +0000
Message-ID: <573038.patch.daff91b9ed7a@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/daff91b9ed7ab996efa2c24f30177810a25a4c9d
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 31 ++------------------
 1 file changed, 3 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index e73fa287c45b..bee44b39319e 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -791,11 +791,7 @@ in
     # root device specified on the kernel command line, created by the
     # stage 1 init script.
     "/iso" = lib.mkImageMediaOverride {
-      device =
-        if config.boot.initrd.systemd.enable then
-          "/dev/disk/by-label/${config.isoImage.volumeID}"
-        else
-          "/dev/root";
+      device = "/dev/disk/by-label/${config.isoImage.volumeID}";
       fsType = "iso9660";
       neededForBoot = true;
       noCheck = true;
@@ -805,7 +801,7 @@ in
     # image) to make this a live CD.
     "/nix/.ro-store" = lib.mkImageMediaOverride {
       fsType = "squashfs";
-      device = "${lib.optionalString config.boot.initrd.systemd.enable "/sysroot"}/iso/nix-store.squashfs";
+      device = "/sysroot/iso/nix-store.squashfs";
       options = [
         "loop"
       ]
@@ -878,19 +874,6 @@ in
     ++ lib.optional (config.isoImage.makeBiosBootable) pkgs.syslinux;
     system.extraDependencies = [ grubPkgs.grub2_efi ];
 
-    # In stage 1 of the boot, mount the CD as the root FS by label so
-    # that we don't need to know its device.  We pass the label of the
-    # root filesystem on the kernel command line, rather than in
-    # `fileSystems' below.  This allows CD-to-USB converters such as
-    # UNetbootin to rewrite the kernel command line to pass the label or
-    # UUID of the USB stick.  It would be nicer to write
-    # `root=/dev/disk/by-label/...' here, but UNetbootin doesn't
-    # recognise that.
-    boot.kernelParams = lib.optionals (!config.boot.initrd.systemd.enable) [
-      "boot.shell_on_fail"
-      "root=LABEL=${config.isoImage.volumeID}"
-    ];
-
     fileSystems = config.lib.isoFileSystems;
 
     boot.initrd.availableKernelModules = [
@@ -905,7 +888,7 @@ in
       "overlay"
     ];
 
-    boot.initrd.systemd = lib.mkIf config.boot.initrd.systemd.enable {
+    boot.initrd.systemd = {
       emergencyAccess = true;
 
       # Most of util-linux is not included by default.
@@ -1005,14 +988,6 @@ in
           target = "/EFI/BOOT/efi-background.png";
         }
       ]
-      ++ lib.optionals (config.isoImage.makeEfiBootable && !config.boot.initrd.systemd.enable) [
-        # http://www.supergrubdisk.org/wiki/Loopback.cfg
-        # This feature will be removed, and thus is not supported by systemd initrd
-        {
-          source = (pkgs.writeTextDir "grub/loopback.cfg" "source /EFI/BOOT/grub.cfg") + "/grub";
-          target = "/boot/grub";
-        }
-      ]
       ++ lib.optionals (config.boot.loader.grub.memtest86.enable && config.isoImage.makeBiosBootable) [
         {
           source = pkgs.memtest86plus.efi;

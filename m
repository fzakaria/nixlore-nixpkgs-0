From: "Sam Mosleh" <sam.mosleh.d@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: append a real GPT ESP so UEFI-only USB boot works
Date: Tue, 10 Nov 2026 17:47:07 +0000
Message-ID: <586283.patch.36096fc462ad@nixpkgs.nixlore.dev>
In-Reply-To: <586283@nixpkgs.nixlore.dev>
References: <586283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586283/commits/36096fc462ad0f7f7e2edaef7a7857ba58ad98c2
X-GitHub-Login: sam-mosleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/lib/make-iso9660-image.nix                  |  3 ++-
 nixos/lib/make-iso9660-image.sh                   | 15 ++++++++++++---
 nixos/modules/installer/cd-dvd/iso-image.nix      |  5 ++++-
 4 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b0fad0cc06da..f5e312e3aaec 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -557,6 +557,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- NixOS installation ISOs now append the EFI system partition and record it in a valid GPT. The previous image only marked that file with an overlapping hybrid table, which UEFI firmware that requires a real ESP partition skips, so the stick never showed up on those machines. BIOS boot still uses the isohybrid MBR. The image grows by the ESP plus a second copy of the ISO directory tree.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
index 8a9d89e5dacc..685177f4e0c5 100644
--- a/nixos/lib/make-iso9660-image.nix
+++ b/nixos/lib/make-iso9660-image.nix
@@ -47,7 +47,8 @@
   # The path (in the ISO file system) of the boot image.
   bootImage ? "",
 
-  # The path (in the ISO file system) of the efi boot image.
+  # The ESP image file to append as its own GPT partition. This is the
+  # file on disk, not a path inside the ISO. Required when efiBootable is set.
   efiBootImage ? "",
 
   # The path (outside the ISO file system) of the isohybrid-mbr image.
diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index 5881195e461f..bd355c247be5 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -43,14 +43,23 @@ if test -n "$bootable"; then
 fi
 
 if test -n "$usbBootable"; then
-    usbBootFlags="-isohybrid-mbr ${isohybridMbrImage}"
+    usbBootFlags="-isohybrid-mbr ${isohybridMbrImage} --mbr-force-bootable"
 fi
 
 if test -n "$efiBootable"; then
+    # -isohybrid-gpt-basdat marks the El Torito image in an overlapping,
+    # invalid GPT. Firmware that requires a real ESP partition ignores it.
+    # Append the ESP after the ISO and record it as EFI System (0xef maps
+    # to the ESP type GUID). -partition_offset 16 keeps that GPT valid and
+    # leaves the ISO mountable from the start of the image and from the
+    # first partition. El Torito points at the appended partition, so
+    # optical boot and USB boot share one ESP.
     efiBootFlags="-eltorito-alt-boot
-                  -e $efiBootImage
+                  -e --interval:appended_partition_2:all::
                   -no-emul-boot
-                  -isohybrid-gpt-basdat"
+                  -append_partition 2 0xef $efiBootImage
+                  -appended_part_as_gpt
+                  -partition_offset 16"
 fi
 
 touch pathlist
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index bee44b39319e..668b6aa07fff 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -653,6 +653,9 @@ in
       type = lib.types.bool;
       description = ''
         Whether the ISO image should be an EFI-bootable volume.
+        The EFI system partition is appended to the image and recorded in a
+        GPT. UEFI firmware that rejects an overlapping hybrid partition table
+        can boot the result from a USB stick.
       '';
     };
 
@@ -1026,7 +1029,7 @@ in
       }
       // lib.optionalAttrs config.isoImage.makeEfiBootable {
         efiBootable = true;
-        efiBootImage = "boot/efi.img";
+        efiBootImage = efiImg;
       }
     );
 

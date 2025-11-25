From: "Louis Opter" <louis@andyl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib: fix parted invocations in `make-disk-image.nix`
Date: Tue, 25 Nov 2025 01:34:32 +0000
Message-ID: <464766.patch.f433ace9c279@nixpkgs.nixlore.dev>
In-Reply-To: <464766@nixpkgs.nixlore.dev>
References: <464766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464766/commits/f433ace9c279a655c20fd41b48ae6cf47ff0a029
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compute where the boot partition ends rather than using the partition's
size as GNU parted's `end` parameter for the `mkpart` command only works
with absolute values.

This fixes obscure build failures when you e.g. forget to put an unit on
the `bootSize` argument. Now the build will fail a little later and will
tell you that you ran out of disk space which is less confusing.
---
 nixos/lib/make-disk-image.nix | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..f398ca74c4cd 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -287,11 +287,13 @@ let
           print
       '';
       "legacy+boot" = ''
+        bootStartMiB=1MiB
+        bootEndMiB=$(getBootEndMiB $bootStartMiB)
         parted --script $diskImage -- \
           mklabel msdos \
-          mkpart primary fat32 1MiB $bootSizeMiB \
+          mkpart primary fat32 $bootStartMiB $bootEndMiB \
           set 1 boot on \
-          mkpart primary ext4 $bootSizeMiB 100% \
+          mkpart primary ext4 $bootEndMiB 100% \
           print
       '';
       "legacy+gpt" = ''
@@ -312,12 +314,14 @@ let
         ''}
       '';
       efi = ''
+        bootStartMiB=8MiB
+        bootEndMiB=$(getBootEndMiB $bootStartMiB)
         parted --script $diskImage -- \
           mklabel gpt \
-          mkpart ESP fat32 8MiB $bootSizeMiB \
+          mkpart ESP fat32 $bootStartMiB $bootEndMiB \
           set 1 boot on \
           align-check optimal 1 \
-          mkpart primary ext4 $bootSizeMiB 100% \
+          mkpart primary ext4 $bootEndMiB 100% \
           align-check optimal 2 \
           print
         ${lib.optionalString deterministic ''
@@ -329,15 +333,17 @@ let
         ''}
       '';
       efixbootldr = ''
+        bootStartMiB=100MiB
+        bootEndMiB=$(getBootEndMiB $bootStartMiB)
         parted --script $diskImage -- \
           mklabel gpt \
-          mkpart ESP fat32 8MiB 100MiB \
+          mkpart ESP fat32 8MiB $bootStartMiB \
           set 1 boot on \
           align-check optimal 1 \
-          mkpart BOOT fat32 100MiB $bootSizeMiB \
+          mkpart BOOT fat32 $bootStartMiB $bootEndMiB \
           set 2 bls_boot on \
           align-check optimal 2 \
-          mkpart ROOT ext4 $bootSizeMiB 100% \
+          mkpart ROOT ext4 $bootEndMiB 100% \
           align-check optimal 3 \
           print
         ${lib.optionalString deterministic ''
@@ -350,14 +356,16 @@ let
         ''}
       '';
       hybrid = ''
+        bootStartMiB=8MiB
+        bootEndMiB=$(getBootEndMiB $bootStartMiB)
         parted --script $diskImage -- \
           mklabel gpt \
-          mkpart ESP fat32 8MiB $bootSizeMiB \
+          mkpart ESP fat32 $bootStartMiB $bootEndMiB \
           set 1 boot on \
           align-check optimal 1 \
           mkpart no-fs 0 1024KiB \
           set 2 bios_grub on \
-          mkpart primary ext4 $bootSizeMiB 100% \
+          mkpart primary ext4 $bootEndMiB 100% \
           align-check optimal 3 \
           print
         ${lib.optionalString deterministic ''
@@ -528,7 +536,10 @@ let
     diskImage=nixos.raw
 
     bootSize=$(round_to_nearest $(numfmt --from=iec '${bootSize}') $mebibyte)
-    bootSizeMiB=$(( bootSize / 1024 / 1024 ))MiB
+    getBootEndMiB() {
+      local bootStart="$(numfmt --from=auto "''${1%B}")"
+      printf "%dMiB" $(((bootStart + bootSize) / 1024 / 1024))
+    }
 
     ${
       if diskSize == "auto" then

From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Tue, 22 Sep 2026 21:44:43 +0000
Message-ID: <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013/commits/e57f7f9d829e86c46d55b903909e65be10c8d9d0
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default ratio will quite often not be appropriate for a system
with a Nix store. This is especially noticeable on small disks.
---
 .../manual/installation/installing.chapter.md | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index efaf887997f0..c3134b2d5229 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -287,32 +287,42 @@ Once complete, you can follow with
 
 Use the following commands:
 
--   For initialising Ext4 partitions: `mkfs.ext4`. It is recommended
-    that you assign a unique symbolic label to the file system using the
-    option `-L label`, since this makes the file system configuration
-    independent from device changes. For example:
+-   For creating an ext4 partition:
 
     ```ShellSession
-    # mkfs.ext4 -L nixos /dev/sda1
+    # mkfs.ext4 -L nixos -i 8192 /dev/sda1
     ```
 
--   For creating swap partitions: `mkswap`. Again it's recommended to
-    assign a label to the swap partition: `-L label`. For example:
+    This creates an ext4 partition at `/dev/sda1`, adds the label "nixos"
+    and `-i` configures our recommended bytes-per-inode ratio.
+
+    ::: {.note}
+    Nix stores contain a large amount of small files which may exhaust the
+    default ext4 inode allocation.
+    The recommended lower bytes-per-inode ratio costs roughly 1.6% of usable
+    space but doubles the number of inodes, allowing the partition to store
+    twice as many files.
+    :::
+
+-   For creating swap partitions:
 
     ```ShellSession
     # mkswap -L swap /dev/sda2
     ```
 
--   **UEFI systems**
+    Again `-L` is used to add the "swap" Label to the partition.
+
+-   **UEFI systems**:
 
-    For creating boot partitions: `mkfs.fat`. Again it's recommended
-    to assign a label to the boot partition: `-n label`. For
-    example:
+    For creating boot partitions:
 
     ```ShellSession
     # mkfs.fat -F 32 -n boot /dev/sda3
     ```
 
+    The `-F 32` flag selects the FAT32 filesystem and `-n` assigns the "boot"
+    label to the partition.
+
 -   For creating LVM volumes, the LVM commands, e.g., `pvcreate`,
     `vgcreate`, and `lvcreate`.
 
@@ -539,7 +549,7 @@ corresponding configuration Nix expression.
 With a partitioned disk.
 
 ```ShellSession
-# mkfs.ext4 -L nixos /dev/sda1
+# mkfs.ext4 -L nixos -i 8192 /dev/sda1
 # mkswap -L swap /dev/sda2
 # swapon /dev/sda2
 # mkfs.fat -F 32 -n boot /dev/sda3        # (for UEFI systems only)

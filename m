From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/installer: use ext4 consistently everywhere
Date: Tue, 10 Nov 2026 09:43:55 +0000
Message-ID: <586022.patch.337c77aa66f0@nixpkgs.nixlore.dev>
In-Reply-To: <586022@nixpkgs.nixlore.dev>
References: <586022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586022/commits/337c77aa66f03bd3ba9bc32db9c08fe6d6c4258b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 92 +++++++++++++++++++--------------------
 1 file changed, 46 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 39dabce8fd19..d7e97371bcd5 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -851,7 +851,7 @@ let
       createPartitions = ''
         installer.succeed(
             "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-            + " mkpart primary ext2 1M 100MB"  # /boot
+            + " mkpart primary ext4 1M 100MB"  # /boot
             + " mkpart primary linux-swap 100M 1024M"
             + " mkpart primary 1024M -1s",  # LUKS
             "udevadm settle",
@@ -860,9 +860,9 @@ let
             "modprobe dm_mod dm_crypt",
             "echo -n supersecret | cryptsetup luksFormat ${luksFormatOpts} -q /dev/vda3 -",
             "echo -n supersecret | cryptsetup luksOpen --key-file - /dev/vda3 cryptroot",
-            "mkfs.ext3 -L nixos /dev/mapper/cryptroot",
+            "mkfs.ext4 -L nixos /dev/mapper/cryptroot",
             "mount LABEL=nixos /mnt",
-            "mkfs.ext3 -L boot /dev/vda1",
+            "mkfs.ext4 -L boot /dev/vda1",
             "mkdir -p /mnt/boot",
             "mount LABEL=boot /mnt/boot",
         )
@@ -880,11 +880,11 @@ let
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
           + " mkpart primary linux-swap 1M 1024M"
-          + " mkpart primary ext2 1024M -1s",
+          + " mkpart primary ext4 1024M -1s",
           "udevadm settle",
           "mkswap /dev/vda1 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda2",
+          "mkfs.ext4 -L nixos /dev/vda2",
           "mount LABEL=nixos /mnt",
       )
     '';
@@ -912,11 +912,11 @@ let
           + " mkpart ESP fat32 1M 100MiB"  # /boot
           + " set 1 boot on"
           + " mkpart primary linux-swap 100MiB 1024MiB"
-          + " mkpart primary ext2 1024MiB -1MiB",  # /
+          + " mkpart primary ext4 1024MiB -1MiB",  # /
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda3",
+          "mkfs.ext4 -L nixos /dev/vda3",
           "mount LABEL=nixos /mnt",
           "mkfs.vfat -n BOOT /dev/vda1",
           "mkdir -p /mnt/boot",
@@ -974,7 +974,7 @@ let
       createPartitions = ''
         installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"
+          + " mkpart primary ext4 1M 100MB"
           + " mkpart primary linux-swap 100M 1024M"
           + " mkpart primary 1024M -1s",
           "udevadm settle",
@@ -984,7 +984,7 @@ let
           "echo -n password | mkfs.bcachefs -L root --encrypted /dev/vda3",
           "echo -n password | bcachefs unlock /dev/vda3",
           "echo -n password | mount -t bcachefs /dev/vda3 /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "udevadm settle")
@@ -1016,7 +1016,7 @@ let
       createPartitions = ''
         installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"
+          + " mkpart primary ext4 1M 100MB"
           + " mkpart primary linux-swap 100M 1024M"
           + " mkpart primary 1024M -1s",
           "udevadm settle",
@@ -1025,9 +1025,9 @@ let
           "modprobe dm_mod dm_crypt",
           "echo -n password | cryptsetup luksFormat -q /dev/vda3 -",
           "echo -n password | cryptsetup luksOpen --key-file - /dev/vda3 crypt-root",
-          "mkfs.ext3 -L nixos /dev/mapper/crypt-root",
+          "mkfs.ext4 -L nixos /dev/mapper/crypt-root",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "udevadm settle")
@@ -1056,7 +1056,7 @@ let
       createPartitions = ''
         installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"
+          + " mkpart primary ext4 1M 100MB"
           + " mkpart primary linux-swap 100M 1024M"
           + " mkpart primary 1024M -1s",
           "udevadm settle",
@@ -1065,9 +1065,9 @@ let
           "modprobe dm_mod dm_crypt",
           "echo -n password | cryptsetup luksFormat -q /dev/vda3 -",
           "echo -n password | cryptsetup luksOpen --key-file - /dev/vda3 crypt-root",
-          "mkfs.ext3 -L nixos /dev/mapper/crypt-root",
+          "mkfs.ext4 -L nixos /dev/mapper/crypt-root",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "udevadm settle")
@@ -1097,7 +1097,7 @@ let
         createPartitions = ''
           installer.succeed(
             "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-            + " mkpart primary ext2 1M 100MB"
+            + " mkpart primary ext4 1M 100MB"
             + " mkpart primary linux-swap 100M 1024M"
             + " mkpart primary 1024M -1s",
             "udevadm settle",
@@ -1115,7 +1115,7 @@ let
         ''
         + ''
           "mount -t zfs rpool/root /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "udevadm settle")
@@ -1185,7 +1185,7 @@ let
       createPartitions = ''
         installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"          # /boot
+          + " mkpart primary ext4 1M 100MB"          # /boot
           + " mkpart primary linux-swap 100M 1024M"  # swap
           + " mkpart primary 1024M -1s",             # /
           "udevadm settle",
@@ -1194,7 +1194,7 @@ let
           "echo password | mkfs.bcachefs -L root --encrypted /dev/vda3",
           "echo password | bcachefs unlock -k session /dev/vda3",
           "echo password | mount -t bcachefs /dev/vda3 /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount /dev/vda1 /mnt/boot",
         )
@@ -1233,11 +1233,11 @@ in
           + " mkpart ESP fat32 1M 170MiB"  # /boot
           + " set 1 boot on"
           + " mkpart primary linux-swap 170MiB 1024MiB"
-          + " mkpart primary ext2 1024MiB -1MiB",  # /
+          + " mkpart primary ext4 1024MiB -1MiB",  # /
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda3",
+          "mkfs.ext4 -L nixos /dev/vda3",
           "mount LABEL=nixos /mnt",
           "mkfs.vfat -n BOOT /dev/vda1",
           "mkdir -p /mnt/boot",
@@ -1259,15 +1259,15 @@ in
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"  # /boot
+          + " mkpart primary ext4 1M 100MB"  # /boot
           + " mkpart primary linux-swap 100MB 1024M"
-          + " mkpart primary ext2 1024M -1s",  # /
+          + " mkpart primary ext4 1024M -1s",  # /
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda3",
+          "mkfs.ext4 -L nixos /dev/vda3",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
       )
@@ -1279,13 +1279,13 @@ in
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"  # /boot
+          + " mkpart primary ext4 1M 100MB"  # /boot
           + " mkpart primary linux-swap 100MB 1024M"
-          + " mkpart primary ext2 1024M -1s",  # /
+          + " mkpart primary ext4 1024M -1s",  # /
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda3",
+          "mkfs.ext4 -L nixos /dev/vda3",
           "mount LABEL=nixos /mnt",
           "mkfs.vfat -n BOOT /dev/vda1",
           "mkdir -p /mnt/boot",
@@ -1312,9 +1312,9 @@ in
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 256MB"   # /boot
+          + " mkpart primary ext4 1M 256MB"   # /boot
           + " mkpart primary linux-swap 256MB 1280M"
-          + " mkpart primary ext2 1280M -1s", # /
+          + " mkpart primary ext4 1280M -1s", # /
           "udevadm settle",
 
           "mkswap /dev/vda2 -L swap",
@@ -1453,23 +1453,23 @@ in
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"  # /boot
+          + " mkpart primary ext4 1M 100MB"  # /boot
           + " mkpart primary linux-swap 100M 1024M"
           + " mkpart primary 1024M 1280M"  # LUKS with keyfile
           + " mkpart primary 1280M -1s",
           "udevadm settle",
           "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/vda4",
+          "mkfs.ext4 -L nixos /dev/vda4",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir -p /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "modprobe dm_mod dm_crypt",
           "echo -n supersecret > /mnt/keyfile",
           "cryptsetup luksFormat -q /dev/vda3 --key-file /mnt/keyfile",
           "cryptsetup luksOpen --key-file /mnt/keyfile /dev/vda3 crypt",
-          "mkfs.ext3 -L test /dev/mapper/crypt",
+          "mkfs.ext4 -L test /dev/mapper/crypt",
           "cryptsetup luksClose crypt",
           "mkdir -p /mnt/test",
       )
@@ -1477,7 +1477,7 @@ in
     extraConfig = ''
       fileSystems."/test" = {
         device = "/dev/disk/by-label/test";
-        fsType = "ext3";
+        fsType = "ext4";
         encrypted.enable = true;
         encrypted.blkDev = "/dev/vda3";
         encrypted.label = "crypt";
@@ -1494,7 +1494,7 @@ in
           "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
           + " mkpart ESP fat32 1M 100MiB"  # /boot/efi
           + " set 1 boot on"
-          + " mkpart primary ext2 1024MiB -1MiB",  # LUKS
+          + " mkpart primary ext4 1024MiB -1MiB",  # LUKS
           "udevadm settle",
           "modprobe dm_mod dm_crypt",
           "dd if=/dev/random of=luks.key bs=256 count=1",
@@ -1586,7 +1586,7 @@ in
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda --"
           + " mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"  # /boot
+          + " mkpart primary ext4 1M 100MB"  # /boot
           + " mkpart extended 100M -1s"
           + " mkpart logical 102M 3102M"  # md0 (root), first device
           + " mkpart logical 3103M 6103M"  # md0 (root), second device
@@ -1604,9 +1604,9 @@ in
           "udevadm settle",
           "mkswap -f /dev/md1 -L swap",
           "swapon -L swap",
-          "mkfs.ext3 -L nixos /dev/md0",
+          "mkfs.ext4 -L nixos /dev/md0",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "udevadm settle",
@@ -1622,7 +1622,7 @@ in
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda --"
           + " mklabel msdos"
-          + " mkpart primary ext2 1M 100MB"  # /boot
+          + " mkpart primary ext4 1M 100MB"  # /boot
           + " mkpart primary 100MB 512MB  "  # swap
           + " mkpart primary 512MB 1024MB"  # Cache (typically SSD)
           + " mkpart primary 1024MB -1s ",  # Backing device (typically HDD)
@@ -1630,9 +1630,9 @@ in
           "udevadm settle",
           "make-bcache -B /dev/vda4 -C /dev/vda3",
           "udevadm settle",
-          "mkfs.ext3 -L nixos /dev/bcache0",
+          "mkfs.ext4 -L nixos /dev/bcache0",
           "mount LABEL=nixos /mnt",
-          "mkfs.ext3 -L boot /dev/vda1",
+          "mkfs.ext4 -L boot /dev/vda1",
           "mkdir /mnt/boot",
           "mount LABEL=boot /mnt/boot",
           "mkswap -f /dev/vda2 -L swap",
@@ -1650,7 +1650,7 @@ in
     createPartitions = ''
       installer.succeed(
         "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-        + " mkpart primary ext2 1M 100MB"          # /boot
+        + " mkpart primary ext4 1M 100MB"          # /boot
         + " mkpart primary linux-swap 100M 1024M"  # swap
         + " mkpart primary 1024M -1s",             # /
         "udevadm settle",
@@ -1658,7 +1658,7 @@ in
         "swapon -L swap",
         "mkfs.bcachefs -L root /dev/vda3",
         "mount -t bcachefs /dev/vda3 /mnt",
-        "mkfs.ext3 -L boot /dev/vda1",
+        "mkfs.ext4 -L boot /dev/vda1",
         "mkdir -p /mnt/boot",
         "mount /dev/vda1 /mnt/boot",
       )
@@ -1688,7 +1688,7 @@ in
     createPartitions = ''
       installer.succeed(
         "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-        + " mkpart primary ext2 1M 100MB"          # /boot
+        + " mkpart primary ext4 1M 100MB"          # /boot
         + " mkpart primary linux-swap 100M 1024M"  # swap
         + " mkpart primary 1024M 4096M"            # /
         + " mkpart primary 4096M -1s",             # /
@@ -1697,7 +1697,7 @@ in
         "swapon -L swap",
         "mkfs.bcachefs -L root --metadata_replicas 2 --foreground_target ssd --promote_target ssd --background_target hdd --label ssd /dev/vda3 --label hdd /dev/vda4",
         "mount -t bcachefs /dev/vda3:/dev/vda4 /mnt",
-        "mkfs.ext3 -L boot /dev/vda1",
+        "mkfs.ext4 -L boot /dev/vda1",
         "mkdir -p /mnt/boot",
         "mount /dev/vda1 /mnt/boot",
       )

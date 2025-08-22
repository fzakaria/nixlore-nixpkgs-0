From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] nixos/tests/swap: Use systemd stage 1
Date: Fri, 22 Aug 2025 05:45:31 +0000
Message-ID: <435781.patch.1288734d0986@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/1288734d0986dd2f63f172ffd9f0969650b15315
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/swap-partition.nix         | 47 ++++++++++++------------
 nixos/tests/swap-random-encryption.nix | 49 ++++++++++++++------------
 2 files changed, 51 insertions(+), 45 deletions(-)

diff --git a/nixos/tests/swap-partition.nix b/nixos/tests/swap-partition.nix
index d6310be61202..fa370be079c8 100644
--- a/nixos/tests/swap-partition.nix
+++ b/nixos/tests/swap-partition.nix
@@ -1,33 +1,35 @@
-{ lib, pkgs, ... }:
+{ ... }:
 {
   name = "swap-partition";
 
   nodes.machine =
-    {
-      config,
-      pkgs,
-      lib,
-      ...
-    }:
+    { config, ... }:
     {
       virtualisation.useDefaultFilesystems = false;
 
       virtualisation.rootDevice = "/dev/vda1";
 
-      boot.initrd.postDeviceCommands = ''
-        if ! test -b /dev/vda1; then
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mklabel msdos
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mkpart primary 1MiB -250MiB
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mkpart primary -250MiB 100%
-          sync
-        fi
-
-        FSTYPE=$(blkid -o value -s TYPE /dev/vda1 || true)
-        if test -z "$FSTYPE"; then
-          ${pkgs.e2fsprogs}/bin/mke2fs -t ext4 -L root /dev/vda1
-          ${pkgs.util-linux}/bin/mkswap --label swap /dev/vda2
-        fi
-      '';
+      boot.initrd.systemd = {
+        enable = true;
+        repart = {
+          enable = true;
+          device = "/dev/vda";
+          empty = "allow";
+        };
+      };
+      systemd.repart.partitions = {
+        "00-root" = {
+          Type = "linux-generic";
+          Format = "ext4";
+          Label = "root";
+        };
+        "10-swap" = {
+          Type = "linux-generic";
+          Label = "swap";
+          SizeMinBytes = "250M";
+          SizeMaxBytes = "250M";
+        };
+      };
 
       virtualisation.fileSystems = {
         "/" = {
@@ -38,7 +40,8 @@
 
       swapDevices = [
         {
-          device = "/dev/disk/by-label/swap";
+          device = "/dev/disk/by-partlabel/swap";
+          options = [ "x-systemd.makefs" ];
         }
       ];
     };
diff --git a/nixos/tests/swap-random-encryption.nix b/nixos/tests/swap-random-encryption.nix
index 80601e89d108..f977104d8dff 100644
--- a/nixos/tests/swap-random-encryption.nix
+++ b/nixos/tests/swap-random-encryption.nix
@@ -1,14 +1,9 @@
-{ lib, pkgs, ... }:
+{ ... }:
 {
   name = "swap-random-encryption";
 
   nodes.machine =
-    {
-      config,
-      pkgs,
-      lib,
-      ...
-    }:
+    { pkgs, ... }:
     {
       environment.systemPackages = [ pkgs.cryptsetup ];
 
@@ -16,19 +11,27 @@
 
       virtualisation.rootDevice = "/dev/vda1";
 
-      boot.initrd.postDeviceCommands = ''
-        if ! test -b /dev/vda1; then
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mklabel msdos
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mkpart primary 1MiB -250MiB
-          ${pkgs.parted}/bin/parted --script /dev/vda -- mkpart primary -250MiB 100%
-          sync
-        fi
-
-        FSTYPE=$(blkid -o value -s TYPE /dev/vda1 || true)
-        if test -z "$FSTYPE"; then
-          ${pkgs.e2fsprogs}/bin/mke2fs -t ext4 -L root /dev/vda1
-        fi
-      '';
+      boot.initrd.systemd = {
+        enable = true;
+        repart = {
+          enable = true;
+          device = "/dev/vda";
+          empty = "allow";
+        };
+      };
+      systemd.repart.partitions = {
+        "00-root" = {
+          Type = "linux-generic";
+          Format = "ext4";
+          Label = "root";
+        };
+        "10-swap" = {
+          Type = "linux-generic";
+          Label = "swap";
+          SizeMinBytes = "250M";
+          SizeMaxBytes = "250M";
+        };
+      };
 
       virtualisation.fileSystems = {
         "/" = {
@@ -39,7 +42,7 @@
 
       swapDevices = [
         {
-          device = "/dev/vda2";
+          device = "/dev/disk/by-partlabel/swap";
 
           randomEncryption = {
             enable = true;
@@ -60,7 +63,7 @@
 
     with subtest("Swap device has 4k sector size"):
       import json
-      result = json.loads(machine.succeed("lsblk -Jo PHY-SEC,LOG-SEC /dev/mapper/dev-vda2"))
+      result = json.loads(machine.succeed("lsblk -Jo PHY-SEC,LOG-SEC /dev/mapper/dev-disk-by\\x2dpartlabel-swap"))
       block_devices = result["blockdevices"]
       if len(block_devices) != 1:
         raise Exception ("lsblk output did not report exactly one block device")
@@ -72,7 +75,7 @@
     with subtest("Swap encrypt has assigned cipher and keysize"):
       import re
 
-      results = machine.succeed("cryptsetup status dev-vda2").splitlines()
+      results = machine.succeed("cryptsetup status dev-disk-by\\x2dpartlabel-swap").splitlines()
 
       cipher_pattern = re.compile(r"\s*cipher:\s+aes-xts-plain64\s*")
       if not any(cipher_pattern.fullmatch(line) for line in results):

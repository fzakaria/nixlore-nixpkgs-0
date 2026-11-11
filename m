From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/make-multi-disk-zfs-image: start udev before creating pools
Date: Wed, 11 Nov 2026 14:10:32 +0000
Message-ID: <586737.patch.e2f30d5d8513@nixpkgs.nixlore.dev>
In-Reply-To: <586737@nixpkgs.nixlore.dev>
References: <586737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586737/commits/e2f30d5d8513aca56b1a703c044157e6acc5e19f
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS now links libudev and waits for new disk partitions to be
initialized by udev. Start udev with the storage rules in the
image-building VM so whole-disk pool creation can complete.

Refresh the boot partition after formatting so mount sees the new
filesystem in the udev database.

Fixes #578121.

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/lib/make-multi-disk-zfs-image.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index 86256673f5f9..033d75fc9edd 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -305,6 +305,13 @@ let
             export PATH=${tools}:$PATH
             set -x
 
+            # zpool waits for udev to initialize newly created partitions.
+            mkdir -p /etc/udev/rules.d
+            ln -s ${pkgs.systemdMinimal}/lib/udev/rules.d/60-persistent-storage.rules /etc/udev/rules.d
+            ${pkgs.systemdMinimal}/bin/systemd-notify --fork -- \
+              ${pkgs.systemdMinimal}/lib/systemd/systemd-udevd
+            ${pkgs.systemdMinimal}/bin/udevadm trigger --settle /dev/vdb
+
             cp -sv /dev/vda /dev/sda
             cp -sv /dev/vda /dev/xvda
 
@@ -331,6 +338,7 @@ let
 
             mkdir -p /mnt/boot
             mkfs.vfat -n ESP /dev/vda2
+            ${pkgs.systemdMinimal}/bin/udevadm trigger --settle /dev/vda2
             mount /dev/vda2 /mnt/boot
 
             mount

From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: improve forceImportRoot docs
Date: Wed, 18 Nov 2026 23:27:45 +0000
Message-ID: <590151.patch.f3cc4daf80e7@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151/commits/f3cc4daf80e7b4817be7dc5a01b0f7818688414a
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on:
https://github.com/NixOS/nixpkgs/pull/495581#pullrequestreview-5963341796
---
 nixos/modules/tasks/filesystems/zfs.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 9355bdfc8340..503606bb232a 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -359,13 +359,24 @@ in
         description = ''
           Forcibly import the ZFS root pool(s) during early boot.
 
-          It is highly recommended to keep this option disabled as it bypasses ZFS
-          safeguard that protect your pools.
+          ZFS has a feature to protect users from accidentally mounting the same file system
+          on multiple machines simultaneously (which leads to pool corruption).
+          This option disables that by passing `-f` to `zpool import` on boot, see
+          https://openzfs.github.io/openzfs-docs/Basic%20Concepts/Operations/Boot%20Process.html#hostid-and-importing-on-the-wrong-machine
+
+          You should only need a force import if the pool was last imported
+          by another system (e.g. a live ISO, or plugged into a different computer)
+          without being `zpool export`ed from it.
+
+          Thus it is recommended to keep this option disabled, keeping the protection.
 
-          If NixOS fails to boot because it cannot import the root pool, you should boot
+          If NixOS fails to boot because the root pool cannot be imported
+          (with this option disabled), you should boot
           with the `zfs_force=1` option as a kernel parameter (e.g. by manually
-          editing the kernel params via your bootloader).
-          You should only need to do this after unclean shutdowns.
+          editing the kernel params via your bootloader) to disable
+          the protection just for that boot. Upon success, the pool will record this
+          machine's `hostid` (see {option}`networking.hostId`),
+          so subsequent boots work without `zfs_force=1` again.
         '';
       };
 

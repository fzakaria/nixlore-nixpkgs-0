From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs: add crypto modules only for kernel < 7.0
Date: Sun, 12 Jul 2026 03:57:16 +0000
Message-ID: <540943.patch.51db4787a662@nixpkgs.nixlore.dev>
In-Reply-To: <540943@nixpkgs.nixlore.dev>
References: <540943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540943/commits/51db4787a66289f5c6431a59962d62622d6a8d01
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since kernel 7.0 BTRFS uses the kernel crypto library API, and no longer
depends on the traditional crypto API.
---
 nixos/modules/tasks/filesystems/btrfs.nix | 24 +++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 1cff79f887b6..e3f3fe29e3ae 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -85,16 +85,20 @@ in
 
     (mkIf inInitrd {
       boot.initrd.kernelModules = [ "btrfs" ];
-      boot.initrd.availableKernelModules = [
-        "crc32c"
-      ]
-      ++ optionals (config.boot.kernelPackages.kernel.kernelAtLeast "5.5") [
-        # The canonical names of these modules are not very stable, so use the algorithm names that the btrfs module expects.
-        # See: https://github.com/torvalds/linux/blob/v6.19-rc1/fs/btrfs/super.c#L2705-L2708
-        "xxhash64"
-        "sha256" # Should be baked into our kernel, just to be sure
-        "blake2b-256"
-      ];
+      boot.initrd.availableKernelModules = (
+        mkIf (config.boot.kernelPackages.kernel.kernelOlder "7.0") (
+          [
+            "crc32c"
+          ]
+          ++ optionals (config.boot.kernelPackages.kernel.kernelAtLeast "5.5") [
+            # The canonical names of these modules are not very stable, so use the algorithm names that the btrfs module expects.
+            # See: https://github.com/torvalds/linux/blob/v6.19-rc1/fs/btrfs/super.c#L2705-L2708
+            "xxhash64"
+            "sha256" # Should be baked into our kernel, just to be sure
+            "blake2b-256"
+          ]
+        )
+      );
 
       boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
         copy_bin_and_libs ${pkgs.btrfs-progs}/bin/btrfs

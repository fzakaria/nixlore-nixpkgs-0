From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: fix ZFS tests
Date: Fri, 29 May 2026 15:10:07 +0000
Message-ID: <525613.c4576725593@nixpkgs.nixlore.dev>
In-Reply-To: <525613@nixpkgs.nixlore.dev>
References: <525613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525613#issuecomment-4576725593
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative fix I tried is
```diff
Commit ID: 880ef3e28fd25534a52ee14360bf939103a16d13
Change ID: sqlqrpnupkkyvxwolqzknoponpqsvlyk
Author   : Leona Maroni <dev@leona.is> (2026-05-29 16:02:45)
Committer: Leona Maroni <dev@leona.is> (2026-05-29 17:07:25)

    nixos/tests/installer: fix ZFS tests

    after a2e55e31d6b, `boot.zfs.forceImportRoot` defaults to false.
    This leads to the ZFS installer tests failing as they have differnt
    hostids in install and boot and the filesystem doesn't get exported
    properly.
    This change now exports the ZFS root filesystems after the installer
    stage.

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f1e1788127..21d785cbb3 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -109,6 +109,7 @@
       grubIdentifier,
       postInstallCommands,
       postBootCommands,
+      postInstallUmountCommands,
       extraConfig,
       testSpecialisationConfig,
       testFlakeSwitch,
@@ -246,8 +247,10 @@
 
       ${postInstallCommands}
 
+      installer.succeed("umount -R /mnt")
+      ${postInstallUmountCommands}
+
       with subtest("Shutdown system after installation"):
-          installer.succeed("umount -R /mnt")
           installer.succeed("sync")
           installer.shutdown()
 
@@ -645,6 +648,7 @@
     {
       createPartitions,
       postInstallCommands ? "",
+      postInstallUmountCommands ? "",
       postBootCommands ? "",
       extraConfig ? "",
       extraInstallerConfig ? { },
@@ -834,6 +838,7 @@
           bootLoader
           createPartitions
           postInstallCommands
+          postInstallUmountCommands
           postBootCommands
           grubDevice
           grubIdentifier
@@ -1342,6 +1347,9 @@
       installer.succeed("umount /mnt/boot")
       installer.succeed("zpool export bpool")
     '';
+    postInstallUmountCommands = ''
+      installer.succeed("zpool export rpool")
+    '';
   };
 
   # zfs on / with swap
@@ -1381,6 +1389,9 @@
           "udevadm settle",
       )
     '';
+    postInstallUmountCommands = ''
+      installer.succeed("zpool export rpool")
+    '';
   };
 
   # Create two physical LVM partitions combined into one volume group
```
That one also works, but it seems more complicated and therefore I like it less. But happy if you like that one more.

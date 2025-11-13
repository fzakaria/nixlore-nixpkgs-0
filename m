From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tasks/reiserfs: drop
Date: Thu, 13 Nov 2025 14:19:31 +0000
Message-ID: <461260.patch.9fb5374acb6c@nixpkgs.nixlore.dev>
In-Reply-To: <461260@nixpkgs.nixlore.dev>
References: <461260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461260/commits/9fb5374acb6cd1faa025b76386cdecd1e1732a45
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 -
 nixos/modules/tasks/filesystems/reiserfs.nix | 31 --------------------
 2 files changed, 32 deletions(-)
 delete mode 100644 nixos/modules/tasks/filesystems/reiserfs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953444abe586..660c8d2c1321 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1930,7 +1930,6 @@
   ./tasks/filesystems/nfs.nix
   ./tasks/filesystems/ntfs.nix
   ./tasks/filesystems/overlayfs.nix
-  ./tasks/filesystems/reiserfs.nix
   ./tasks/filesystems/squashfs.nix
   ./tasks/filesystems/sshfs.nix
   ./tasks/filesystems/unionfs-fuse.nix
diff --git a/nixos/modules/tasks/filesystems/reiserfs.nix b/nixos/modules/tasks/filesystems/reiserfs.nix
deleted file mode 100644
index 6302ff735816..000000000000
--- a/nixos/modules/tasks/filesystems/reiserfs.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-
-  inInitrd = config.boot.initrd.supportedFilesystems.reiserfs or false;
-
-in
-
-{
-  config = mkIf (config.boot.supportedFilesystems.reiserfs or false) {
-
-    system.fsPackages = [ pkgs.reiserfsprogs ];
-
-    boot.initrd.kernelModules = mkIf inInitrd [ "reiserfs" ];
-
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.reiserfsprogs}/sbin/reiserfsck
-      ln -s reiserfsck $out/bin/fsck.reiserfs
-    '';
-
-    boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.reiserfsprogs ];
-
-  };
-}

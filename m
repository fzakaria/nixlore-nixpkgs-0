From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/61] nixos/fs/btrfs: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:24 +0000
Message-ID: <573038.patch.0a52a13f6b0e@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/0a52a13f6b0e8f0f57685933e4edd215f3601145
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/btrfs.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index a38457968c58..968ad0dbfeff 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -101,20 +101,6 @@ in
         )
       );
 
-      boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-        copy_bin_and_libs ${pkgs.btrfs-progs}/bin/btrfs
-        ln -sv btrfs $out/bin/btrfsck
-        ln -sv btrfsck $out/bin/fsck.btrfs
-      '';
-
-      boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
-        $out/bin/btrfs --version
-      '';
-
-      boot.initrd.postDeviceCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-        btrfs device scan
-      '';
-
       boot.initrd.systemd.initrdBin = [ pkgs.btrfs-progs ];
     })
 

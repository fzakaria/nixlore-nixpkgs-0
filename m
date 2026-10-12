From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/61] nixos/fs/xfs: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:31 +0000
Message-ID: <573038.patch.4aadfe0cb0cf@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/4aadfe0cb0cfdb37a756cf6788f05c6816583984
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/xfs.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/xfs.nix b/nixos/modules/tasks/filesystems/xfs.nix
index 01a6e4320bf8..d0881d8e3f79 100644
--- a/nixos/modules/tasks/filesystems/xfs.nix
+++ b/nixos/modules/tasks/filesystems/xfs.nix
@@ -28,16 +28,6 @@ in
       "crc32c"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.xfsprogs.bin}/bin/fsck.xfs
-      copy_bin_and_libs ${pkgs.xfsprogs.bin}/bin/xfs_repair
-    '';
-
-    # Trick just to set 'sh' after the extraUtils nuke-refs.
-    boot.initrd.extraUtilsCommandsTest = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      sed -i -e 's,^#!.*,#!'$out/bin/sh, $out/bin/fsck.xfs
-    '';
-
     boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.xfsprogs.bin ];
   };
 }

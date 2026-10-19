From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/fs/f2fs: Drop scripted stage 1
Date: Mon, 19 Oct 2026 04:21:30 +0000
Message-ID: <575840.patch.97dd5292347a@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/97dd5292347a3a9c1b50b983e81851b693cbd874
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/f2fs.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/f2fs.nix b/nixos/modules/tasks/filesystems/f2fs.nix
index 4c38cacefdc8..6a3b49db504c 100644
--- a/nixos/modules/tasks/filesystems/f2fs.nix
+++ b/nixos/modules/tasks/filesystems/f2fs.nix
@@ -20,10 +20,6 @@ in
       "crc32"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.f2fs-tools}/sbin/fsck.f2fs
-    '';
-
     boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.f2fs-tools ];
   };
 }

From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/fs/vfat: Drop scripted stage 1
Date: Mon, 19 Oct 2026 04:21:33 +0000
Message-ID: <575840.patch.799b4cca094c@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/799b4cca094c96f5da59304521f3315dd21edde4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/vfat.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/vfat.nix b/nixos/modules/tasks/filesystems/vfat.nix
index 6ad032b580c8..8fd636b83f37 100644
--- a/nixos/modules/tasks/filesystems/vfat.nix
+++ b/nixos/modules/tasks/filesystems/vfat.nix
@@ -27,11 +27,6 @@ in
       "nls_iso8859-1"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.dosfstools}/sbin/dosfsck
-      ln -sv dosfsck $out/bin/fsck.vfat
-    '';
-
     boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.dosfstools ];
 
   };

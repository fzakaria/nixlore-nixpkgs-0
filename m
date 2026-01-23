From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/jfs: use lib.getBin
Date: Fri, 23 Jan 2026 10:37:47 +0000
Message-ID: <483024.patch.abd697c8309e@nixpkgs.nixlore.dev>
In-Reply-To: <483024@nixpkgs.nixlore.dev>
References: <483024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483024/commits/abd697c8309eed6592555cb709a32833acc3da0f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/jfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/jfs.nix b/nixos/modules/tasks/filesystems/jfs.nix
index dde1506cfecf..f147eaea54b8 100644
--- a/nixos/modules/tasks/filesystems/jfs.nix
+++ b/nixos/modules/tasks/filesystems/jfs.nix
@@ -18,7 +18,7 @@ in
     boot.initrd.kernelModules = mkIf inInitrd [ "jfs" ];
 
     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.jfsutils}/sbin/fsck.jfs
+      copy_bin_and_libs ${lib.getBin pkgs.jfsutils}/sbin/fsck.jfs
     '';
 
     boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.jfsutils ];

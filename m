From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos/fs/cifs: Drop scripted stage 1
Date: Mon, 19 Oct 2026 04:21:28 +0000
Message-ID: <575840.patch.f940c29a2ad6@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/f940c29a2ad65ed482303af55fb6807170c51126
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/cifs.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/cifs.nix b/nixos/modules/tasks/filesystems/cifs.nix
index 48342bcbc86a..b3b85c7bd023 100644
--- a/nixos/modules/tasks/filesystems/cifs.nix
+++ b/nixos/modules/tasks/filesystems/cifs.nix
@@ -29,10 +29,6 @@ in
       "sha256"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${mount_cifs}
-    '';
-
     boot.initrd.systemd.extraBin."mount.cifs" = mkIf inInitrd mount_cifs;
 
   };

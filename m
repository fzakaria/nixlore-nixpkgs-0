From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nfs: ship nfsv3 if nfs fs is needed for boot
Date: Thu, 06 Nov 2025 19:50:10 +0000
Message-ID: <459242.patch.da7a7b94b8e1@nixpkgs.nixlore.dev>
In-Reply-To: <459242@nixpkgs.nixlore.dev>
References: <459242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459242/commits/da7a7b94b8e1429709dca1f1dd94b821037bcd25
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Busybox is used in initial RAM disk and its "mount -t nfs" uses NFSv3.

And shipping only the nfs module is not enough when nfsv3 is built as a
module and not as built-in.
---
 nixos/modules/tasks/filesystems/nfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index 3630b20f9ff3..f67a54aa3028 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -153,7 +153,7 @@ in
 
         system.fsPackages = [ pkgs.nfs-utils ];
 
-        boot.initrd.kernelModules = lib.mkIf inInitrd [ "nfs" ];
+        boot.initrd.availableKernelModules = lib.optional inInitrd "nfsv3";
 
         systemd.packages = [ pkgs.nfs-utils ];
 

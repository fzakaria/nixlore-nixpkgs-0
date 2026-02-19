From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nfs: ship `nfsv3` and `nfsv4` if netboot
Date: Thu, 19 Feb 2026 13:51:18 +0000
Message-ID: <492102.patch.97c764173b4d@nixpkgs.nixlore.dev>
In-Reply-To: <492102@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102/commits/97c764173b4d4e2ec49d6bc9c8f90e73093fa849
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shipping only the `nfs` module is not enough when `nfsv3` and `nfsv4`
are built as modules instead of built-ins.
---
 nixos/modules/tasks/filesystems/nfs.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index d6a3fe29e0b4..1be153eadea5 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -6,7 +6,9 @@
 }:
 let
 
-  inInitrd = config.boot.initrd.supportedFilesystems.nfs or false;
+  nfsInInitrd = config.boot.initrd.supportedFilesystems.nfs or false;
+
+  nfs4InInitrd = config.boot.initrd.supportedFilesystems.nfs4 or false;
 
   nfsStateDir = "/var/lib/nfs";
 
@@ -149,7 +151,8 @@ in
 
         system.fsPackages = [ pkgs.nfs-utils ];
 
-        boot.initrd.kernelModules = lib.mkIf inInitrd [ "nfs" ];
+        boot.initrd.availableKernelModules =
+          lib.optional nfsInInitrd "nfsv3" ++ lib.optional (nfsInInitrd || nfs4InInitrd) "nfsv4";
 
         systemd.packages = [ pkgs.nfs-utils ];
 

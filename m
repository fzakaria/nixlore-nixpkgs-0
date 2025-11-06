From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nfs: ship nfsv4 if nfs4 fs is needed for boot
Date: Thu, 06 Nov 2025 19:50:11 +0000
Message-ID: <459242.patch.b0636309b840@nixpkgs.nixlore.dev>
In-Reply-To: <459242@nixpkgs.nixlore.dev>
References: <459242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459242/commits/b0636309b840e41b6a83adc842b4591fafc2bac0
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/nfs.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index f67a54aa3028..77db2d54a4a1 100644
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
 
@@ -153,7 +155,8 @@ in
 
         system.fsPackages = [ pkgs.nfs-utils ];
 
-        boot.initrd.availableKernelModules = lib.optional inInitrd "nfsv3";
+        boot.initrd.availableKernelModules =
+          lib.optional nfsInInitrd "nfsv3" ++ lib.optional nfs4InInitrd "nfsv4";
 
         systemd.packages = [ pkgs.nfs-utils ];
 

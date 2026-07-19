From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/exfat: support exfat in initrd
Date: Sun, 19 Jul 2026 03:48:04 +0000
Message-ID: <543411.patch.fedde8827529@nixpkgs.nixlore.dev>
In-Reply-To: <543411@nixpkgs.nixlore.dev>
References: <543411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543411/commits/fedde8827529fc723af1c77efd51a7f6ee49a340
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/exfat.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/exfat.nix b/nixos/modules/tasks/filesystems/exfat.nix
index 9b013c8e9b85..633290c33d63 100644
--- a/nixos/modules/tasks/filesystems/exfat.nix
+++ b/nixos/modules/tasks/filesystems/exfat.nix
@@ -4,19 +4,14 @@
   pkgs,
   ...
 }:
-
-with lib;
-
+let
+  inInitrd = config.boot.initrd.supportedFilesystems.exfat or false;
+  inSystem = config.boot.supportedFilesystems.exfat or false;
+in
 {
-  config = mkIf (config.boot.supportedFilesystems.exfat or false) {
-    system.fsPackages =
-      if config.boot.kernelPackages.kernelOlder "5.7" then
-        [
-          pkgs.exfat # FUSE
-        ]
-      else
-        [
-          pkgs.exfatprogs # non-FUSE
-        ];
+  config = {
+    system.fsPackages = lib.mkIf (inInitrd || inSystem) [ pkgs.exfatprogs ];
+
+    boot.initrd.availableKernelModules = lib.mkIf inInitrd [ "exfat" ];
   };
 }

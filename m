From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grow-partition: add support for btrfs fileSystem
Date: Mon, 29 Sep 2025 12:38:38 +0000
Message-ID: <447165.patch.f7004efa7021@nixpkgs.nixlore.dev>
In-Reply-To: <447165@nixpkgs.nixlore.dev>
References: <447165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447165/commits/f7004efa702181cfb2a4a0619d7730e137fe4283
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/grow-partition.nix | 36 ++++++++++++++++----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
index f9db7ccd68bc..16654da38920 100644
--- a/nixos/modules/system/boot/grow-partition.nix
+++ b/nixos/modules/system/boot/grow-partition.nix
@@ -9,23 +9,41 @@
   ...
 }:
 
-with lib;
+let
+  cfg = config.boot.growPartition;
+  rootIsBtrfs = config.fileSystems.${cfg.mountPoint}.fsType or null == "btrfs";
+in
 
 {
   imports = [
-    (mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" ])
+    (lib.mkRenamedOptionModule [ "virtualisation" "growPartition" ] [ "boot" "growPartition" "enable" ])
   ];
 
   options = {
-    boot.growPartition = mkEnableOption "growing the root partition on boot";
+    boot.growPartition = {
+      enable = lib.mkEnableOption "growing the root partition on boot";
+
+      mountPoint = lib.mkOption {
+        default = "/";
+        example = "/nix";
+        type = lib.types.str;
+        description = ''
+          This is the mount point of your rootDevice. Used when building a stateless image.
+        '';
+      };
+    };
   };
 
-  config = mkIf config.boot.growPartition {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = !config.boot.initrd.systemd.repart.enable && !config.systemd.repart.enable;
         message = "systemd-repart already grows the root partition and thus you should not use boot.growPartition";
       }
+      {
+        assertion = lib.hasAttr cfg.mountPoint config.fileSystems;
+        message = "your rootDevice on the mount point ${cfg.mountPoint} does not exists";
+      }
     ];
     systemd.services.growpart = {
       wantedBy = [ "-.mount" ];
@@ -33,6 +51,7 @@ with lib;
       before = [
         "systemd-growfs-root.service"
         "shutdown.target"
+        "mkswap-.service"
       ];
       conflicts = [ "shutdown.target" ];
       unitConfig.DefaultDependencies = false;
@@ -43,9 +62,9 @@ with lib;
         # growpart returns 1 if the partition is already grown
         SuccessExitStatus = "0 1";
       };
-
+      path = with pkgs; [ cloud-utils.guest ] ++ lib.optional rootIsBtrfs btrfs-progs;
       script = ''
-        rootDevice="${config.fileSystems."/".device}"
+        rootDevice="${config.fileSystems.${cfg.mountPoint}.device}"
         rootDevice="$(readlink -f "$rootDevice")"
         parentDevice="$rootDevice"
         while [ "''${parentDevice%[0-9]}" != "''${parentDevice}" ]; do
@@ -55,7 +74,10 @@ with lib;
         if [ "''${parentDevice%[0-9]p}" != "''${parentDevice}" ] && [ -b "''${parentDevice%p}" ]; then
           parentDevice="''${parentDevice%p}"
         fi
-        "${pkgs.cloud-utils.guest}/bin/growpart" "$parentDevice" "$partNum"
+        growpart "$parentDevice" "$partNum"
+      ''
+      + lib.optionalString rootIsBtrfs ''
+        btrfs filesystem resize max ${cfg.mountPoint}
       '';
     };
   };

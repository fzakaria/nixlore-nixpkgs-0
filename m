From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/amazon-image: add ec2.bootMode
Date: Mon, 02 Nov 2026 17:25:22 +0000
Message-ID: <582325.patch.f3d797f21391@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/f3d797f213919bbeb8ce0b43789f89b4b5c34dca
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/virtualisation/amazon-image.nix   | 17 ++++++++++++-----
 nixos/modules/virtualisation/amazon-options.nix | 14 ++++++++++++++
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 2388b03124a0..e9f175c7ea15 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -14,6 +14,8 @@
 let
   inherit (lib) mkDefault mkIf;
   cfg = config.ec2;
+  efiBoot = cfg.bootMode != "legacy-bios";
+  biosBoot = cfg.bootMode != "uefi";
 in
 
 {
@@ -29,7 +31,12 @@ in
 
   config = {
 
-    assertions = [ ];
+    assertions = [
+      {
+        assertion = biosBoot -> pkgs.stdenv.hostPlatform.isx86;
+        message = "ec2.bootMode = \"${cfg.bootMode}\" needs legacy BIOS, which only x86 instances have.";
+      }
+    ];
 
     boot.growPartition = true;
 
@@ -41,7 +48,7 @@ in
       }
     );
 
-    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) (
+    fileSystems."/boot" = mkIf (efiBoot || cfg.zfs.enable) (
       lib.mkDefault {
         # The ZFS image uses a partition labeled ESP whether or not we're
         # booting with EFI.
@@ -85,9 +92,9 @@ in
       "xen_fbfront"
     ];
 
-    boot.loader.grub.device = if cfg.efi then "nodev" else "/dev/xvda";
-    boot.loader.grub.efiSupport = cfg.efi;
-    boot.loader.grub.efiInstallAsRemovable = cfg.efi;
+    boot.loader.grub.device = if biosBoot then "/dev/xvda" else "nodev";
+    boot.loader.grub.efiSupport = efiBoot;
+    boot.loader.grub.efiInstallAsRemovable = efiBoot;
     boot.loader.timeout = 1;
     boot.loader.grub.extraConfig = ''
       serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 1e41c1324ceb..42bbe5a0d5be 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -57,6 +57,20 @@ in
           Whether the EC2 instance is using EFI.
         '';
       };
+      bootMode = lib.mkOption {
+        type = types.enum [
+          "legacy-bios"
+          "uefi"
+          "uefi-preferred"
+        ];
+        default = if config.ec2.efi then "uefi" else "legacy-bios";
+        defaultText = literalExpression ''if config.ec2.efi then "uefi" else "legacy-bios"'';
+        description = ''
+          The boot mode the instance uses on EC2. `uefi-preferred` installs GRUB
+          for both UEFI and legacy BIOS, so the instance boots on every instance
+          type.
+        '';
+      };
       hvm = lib.mkOption {
         description = "Unused legacy option. While support for non-hvm has been dropped, we keep this option around so that NixOps remains compatible with a somewhat recent `nixpkgs` and machines with an old `stateVersion`.";
         internal = true;

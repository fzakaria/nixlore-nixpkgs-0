From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: virtualisation: Add option to allow EFI firmware to be mutabable
Date: Wed, 18 Nov 2026 04:51:56 +0000
Message-ID: <589753.patch.5750374c090f@nixpkgs.nixlore.dev>
In-Reply-To: <589753@nixpkgs.nixlore.dev>
References: <589753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589753/commits/5750374c090fef644fee39759f00313f04125791
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UEFI capsule updates require mutable firmware. To support testing UEFI
capsule updates, add an option (virtualisation.efi.mutableFirmware)
which copies the specified firmware blob to an emphemeral writable file
and exposes the flash as writable.
---
 nixos/modules/virtualisation/qemu-vm.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e62202c57065..4e60706a07d0 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -225,6 +225,12 @@ let
       }
         chmod 0644 "$NIX_EFI_VARS"
       fi
+
+      ${lib.optionalString cfg.efi.mutableFirmware ''
+        NIX_EFI_FIRMWARE=$(readlink -f "''${NIX_EFI_FIRMWARE:-${config.system.name}-efi-fw.fd}")
+        cp ${cfg.efi.firmware} "$NIX_EFI_FIRMWARE"
+        chmod 0644 "$NIX_EFI_FIRMWARE"
+      ''}
     ''}
 
     ${lib.optionalString cfg.tpm.enable ''
@@ -1029,6 +1035,8 @@ in
         defaultText = literalExpression "cfg.useBootLoader";
         description = "Whether to keep EFI variable values from the generated system image";
       };
+
+      mutableFirmware = mkEnableOption "Whether to allow firmware to be mutatable.";
     };
 
     virtualisation.tpm = {
@@ -1345,7 +1353,12 @@ in
         ]
       )
       (mkIf cfg.useEFIBoot [
-        "-drive if=pflash,format=raw,unit=0,readonly=on,file=${cfg.efi.firmware}"
+        "-drive if=pflash,format=raw,unit=0,${
+          if cfg.efi.mutableFirmware then
+            "readonly=off,file=$NIX_EFI_FIRMWARE"
+          else
+            "readonly=on,file=${cfg.efi.firmware}"
+        }"
         "-drive if=pflash,format=raw,unit=1,readonly=off,file=$NIX_EFI_VARS"
       ])
       (mkIf (cfg.bios != null) [

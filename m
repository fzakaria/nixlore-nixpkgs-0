From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Sat, 28 Mar 2026 00:08:56 +0000
Message-ID: <504257.patch.7cb02f76effa@nixpkgs.nixlore.dev>
In-Reply-To: <504257@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257/commits/7cb02f76effa033593bd43df2fc91bc9aa488287
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to manage the UEFI firmware boot menu timeout (the EFI
Timeout variable), distinct from boot.loader.timeout which controls
the OS bootloader menu (e.g. systemd-boot, GRUB).

The activation script reads the current value directly from efivarfs
and only writes when it differs from the configured value, avoiding
unnecessary writes to EFI NVRAM. Uses coreutils (od, printf) and
chattr for direct efivarfs access with no efibootmgr dependency.

Skips gracefully if the EFI Timeout variable doesn't exist (firmware
doesn't support it) or during test/dry-activate actions. Requires
boot.loader.efi.canTouchEfiVariables = true.
---
 nixos/modules/system/boot/loader/efi.nix | 61 +++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index 2725d3678d52..ffb7f31118b5 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -1,4 +1,7 @@
-{ lib, ... }:
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.boot.loader.efi;
+in
 {
   options.boot.loader.efi = {
 
@@ -13,5 +16,61 @@
       type = lib.types.str;
       description = "Where the EFI System Partition is mounted.";
     };
+
+    firmwareTimeout = lib.mkOption {
+      default = null;
+      type = lib.types.nullOr lib.types.ints.u16;
+      description = ''
+        Timeout (in seconds) for the UEFI firmware boot menu (e.g. EDK2).
+        This sets the EFI `Timeout` variable, which controls how
+        long the firmware waits at its own boot device selection menu before
+        booting the default entry.
+
+        This is distinct from {option}`boot.loader.timeout`, which controls the
+        OS bootloader menu timeout (e.g. systemd-boot, GRUB).
+
+        Note: the values `0` and `65535` (`0xFFFF`) are sometimes treated
+        specially by firmware implementations — `0` may skip the menu entirely,
+        and `65535` may wait indefinitely. This behavior is implementation-specific.
+
+        Set to `null` (the default) to leave the firmware timeout unmanaged.
+        Requires {option}`boot.loader.efi.canTouchEfiVariables` to be `true`.
+      '';
+    };
+  };
+
+  config = lib.mkIf (cfg.firmwareTimeout != null) {
+    assertions = [
+      {
+        assertion = cfg.canTouchEfiVariables;
+        message = "boot.loader.efi.firmwareTimeout requires boot.loader.efi.canTouchEfiVariables to be true.";
+      }
+    ];
+
+    system.activationScripts.efi-firmware-timeout = {
+      supportsDryActivation = false;
+      deps = [ "specialfs" ];
+      text = ''
+        efivar="/sys/firmware/efi/efivars/Timeout-8be4df61-93ca-11d2-aa0d-00e098032b8c"
+        if [ "$NIXOS_ACTION" != "test" ]; then
+          if [ ! -f "$efivar" ]; then
+            echo "EFI Timeout variable not found, firmware may not support it; skipping"
+          else
+            desired=${toString cfg.firmwareTimeout}
+            # EFI variable file: 4 bytes attributes + 2 bytes uint16 LE value
+            current=$(${pkgs.coreutils}/bin/od -An -t u2 -j 4 -N 2 "$efivar" | ${pkgs.coreutils}/bin/tr -d ' ')
+            if [ "$current" != "$desired" ]; then
+              echo "setting EFI firmware timeout to ''${desired}s (was: ''${current}s)"
+              lo=$(printf '%02x' $((desired & 0xFF)))
+              hi=$(printf '%02x' $(((desired >> 8) & 0xFF)))
+              # efivarfs marks files immutable to prevent accidental rm; clear it for write
+              ${pkgs.e2fsprogs}/bin/chattr -i "$efivar"
+              # Write: attributes (NV|BS|RT = 0x07) + uint16 LE timeout value
+              printf "\x07\x00\x00\x00\x''${lo}\x''${hi}" > "$efivar"
+            fi
+          fi
+        fi
+      '';
+    };
   };
 }

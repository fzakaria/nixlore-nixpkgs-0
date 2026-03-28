From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/boot: add boot.loader.efi.bootOrder option
Date: Sat, 28 Mar 2026 00:08:57 +0000
Message-ID: <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
In-Reply-To: <504257@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257/commits/a63691bc64990f5b5db68d271f19290453aba0b9
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a declarative option to set the EFI firmware boot order using
human-readable substring patterns (e.g. "Linux Boot Manager", "PXEv4") instead
of raw hex boot entry numbers.

At activation time, the script parses efibootmgr output, resolves each
pattern to its boot entry number via substring match, and sets the boot
order. Each pattern must match exactly one entry (ambiguous matches are
a fatal error). Patterns matching no entries emit a warning and are
skipped (this is to allow non-present devices to still be configured e.g
"USB Disk").
---
 nixos/modules/system/boot/loader/efi.nix | 141 +++++++++++++++++------
 1 file changed, 107 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index ffb7f31118b5..1c80cc483286 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -1,6 +1,13 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.boot.loader.efi;
+  efibootmgr = "${pkgs.efibootmgr}/bin/efibootmgr";
+  bootOrderFile = pkgs.writeText "efi-boot-order" (lib.concatStringsSep "\n" cfg.bootOrder);
 in
 {
   options.boot.loader.efi = {
@@ -31,46 +38,112 @@ in
 
         Note: the values `0` and `65535` (`0xFFFF`) are sometimes treated
         specially by firmware implementations — `0` may skip the menu entirely,
-        and `65535` may wait indefinitely. This behavior is implementation-specific.
+        and `65535` may wait indefinitely. This behavior is implementation specific.
 
         Set to `null` (the default) to leave the firmware timeout unmanaged.
         Requires {option}`boot.loader.efi.canTouchEfiVariables` to be `true`.
       '';
     };
-  };
 
-  config = lib.mkIf (cfg.firmwareTimeout != null) {
-    assertions = [
-      {
-        assertion = cfg.canTouchEfiVariables;
-        message = "boot.loader.efi.firmwareTimeout requires boot.loader.efi.canTouchEfiVariables to be true.";
-      }
-    ];
-
-    system.activationScripts.efi-firmware-timeout = {
-      supportsDryActivation = false;
-      deps = [ "specialfs" ];
-      text = ''
-        efivar="/sys/firmware/efi/efivars/Timeout-8be4df61-93ca-11d2-aa0d-00e098032b8c"
-        if [ "$NIXOS_ACTION" != "test" ]; then
-          if [ ! -f "$efivar" ]; then
-            echo "EFI Timeout variable not found, firmware may not support it; skipping"
-          else
-            desired=${toString cfg.firmwareTimeout}
-            # EFI variable file: 4 bytes attributes + 2 bytes uint16 LE value
-            current=$(${pkgs.coreutils}/bin/od -An -t u2 -j 4 -N 2 "$efivar" | ${pkgs.coreutils}/bin/tr -d ' ')
-            if [ "$current" != "$desired" ]; then
-              echo "setting EFI firmware timeout to ''${desired}s (was: ''${current}s)"
-              lo=$(printf '%02x' $((desired & 0xFF)))
-              hi=$(printf '%02x' $(((desired >> 8) & 0xFF)))
-              # efivarfs marks files immutable to prevent accidental rm; clear it for write
-              ${pkgs.e2fsprogs}/bin/chattr -i "$efivar"
-              # Write: attributes (NV|BS|RT = 0x07) + uint16 LE timeout value
-              printf "\x07\x00\x00\x00\x''${lo}\x''${hi}" > "$efivar"
-            fi
-          fi
-        fi
+    bootOrder = lib.mkOption {
+      default = null;
+      type = lib.types.nullOr (lib.types.listOf lib.types.str);
+      description = ''
+        Ordered list of patterns to set as the firmware boot order.
+        Each pattern is matched as a substring against EFI boot entry labels
+        shown by {command}`efibootmgr`. If a pattern matches no entries, a
+        warning is emitted and the pattern is skipped. If a pattern matches
+        more than one entry, the activation script will fail.
+
+        This allows using short, portable patterns like `"Samsung SSD"` or
+        `"PXEv4"` instead of full labels that contain device-specific details
+        such as serial numbers or MAC addresses.
+
+        Boot entries not matched by any pattern will be removed from the boot
+        order but not deleted from NVRAM. Set to `null` (the default) to leave
+        the boot order unmanaged.
+
+        Requires {option}`boot.loader.efi.canTouchEfiVariables` to be `true`.
       '';
     };
   };
+
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.firmwareTimeout != null) {
+      assertions = [
+        {
+          assertion = cfg.canTouchEfiVariables;
+          message = "boot.loader.efi.firmwareTimeout requires boot.loader.efi.canTouchEfiVariables to be true.";
+        }
+      ];
+
+      system.activationScripts.efi-firmware-timeout = {
+        supportsDryActivation = false;
+        deps = [ "specialfs" ];
+        text = ''
+          if [ "$NIXOS_ACTION" != "test" ]; then
+            ${efibootmgr} -t "${toString cfg.firmwareTimeout}"
+          fi
+        '';
+      };
+    })
+
+    (lib.mkIf (cfg.bootOrder != null) {
+      assertions = [
+        {
+          assertion = cfg.canTouchEfiVariables;
+          message = "boot.loader.efi.bootOrder requires boot.loader.efi.canTouchEfiVariables to be true.";
+        }
+      ];
+
+      system.activationScripts.efi-boot-order = {
+        supportsDryActivation = false;
+        deps = [ "specialfs" ];
+        text = ''
+          if [ "$NIXOS_ACTION" != "test" ]; then
+            # Parse efibootmgr output into parallel arrays
+            boot_labels=()
+            boot_nums=()
+            while IFS= read -r line; do
+              if [[ "$line" =~ ^Boot([0-9A-Fa-f]{4})\*?[[:space:]]+(.*) ]]; then
+                boot_nums+=("''${BASH_REMATCH[1]}")
+                boot_labels+=("''${BASH_REMATCH[2]}")
+              fi
+            done < <(${efibootmgr})
+
+            order=""
+            while IFS= read -r pattern; do
+              matched_num=""
+              match_count=0
+              for i in "''${!boot_labels[@]}"; do
+                if [[ "''${boot_labels[$i]}" == *"$pattern"* ]]; then
+                  matched_num="''${boot_nums[$i]}"
+                  (( match_count++ ))
+                fi
+              done
+
+              if (( match_count == 0 )); then
+                echo "efi-boot-order: warning: pattern '$pattern' matched no EFI boot entries, skipping" >&2
+                continue
+              fi
+              if (( match_count > 1 )); then
+                echo "efi-boot-order: pattern '$pattern' matched $match_count entries (must match exactly 1):" >&2
+                for i in "''${!boot_labels[@]}"; do
+                  if [[ "''${boot_labels[$i]}" == *"$pattern"* ]]; then
+                    echo "efi-boot-order:   Boot''${boot_nums[$i]} ''${boot_labels[$i]}" >&2
+                  fi
+                done
+                exit 1
+              fi
+
+              if [ -n "$order" ]; then order="$order,"; fi
+              order="$order$matched_num"
+            done < ${bootOrderFile}
+
+            ${efibootmgr} --bootorder "$order"
+          fi
+        '';
+      };
+    })
+  ];
 }

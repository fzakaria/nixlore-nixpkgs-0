From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/autoUpgrade: rework reboot-trigger handling
Date: Fri, 02 Jan 2026 20:31:56 +0000
Message-ID: <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
In-Reply-To: <476361@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361/commits/f94a3a92bf528e817a3c25fc46918521269e5135
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turn rebootTriggers into an attrset of named strings written to
$out/reboot-triggers as JSON, mirroring the switch-inhibitors design
from #477800. The nixos-upgrade service compares the booted and
newly-built trigger sets key-by-key with jq and decides between
switching live or scheduling a reboot.

When operation = "switch" and allowReboot = true, the service runs
switch-to-configuration check and switches live only when no trigger
changed; otherwise it schedules a reboot. When operation = "boot" the
service never switches live but skips the reboot when the built
toplevel is identical to the booted one, avoiding daily no-op reboots.
---
 nixos/modules/tasks/auto-upgrade.nix | 132 ++++++++++++++++-----------
 1 file changed, 77 insertions(+), 55 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index f0cbaa47c464..0a9071c11575 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -115,23 +115,19 @@ in
       };
 
       rebootTriggers = lib.mkOption {
-        type = lib.types.listOf lib.types.pathInStore;
-        default = [ ];
+        type = lib.types.attrsOf lib.types.str;
+        default = { };
         description = ''
-          List of derivations that will cause an auto-reboot when changed when
+          Attribute set of strings that will cause an auto-reboot when changed when
           {option}`system.autoUpgrade.allowReboot` is set to true.
         '';
         defaultText = lib.literalExpression ''
-          [
-            config.system.build.initialRamdisk
-            config.system.build.kernel
-            config.hardware.firmware
-            (pkgs.writeTextFile {
-              name = "kernel-params";
-              text = lib.concatStringsSep " " config.boot.kernelParams;
-            })
-          ]
-          ++ config.system.switch.inhibitors
+          {
+            kernel = "''${config.system.build.kernel}";
+            firmware = "''${config.hardware.firmware}";
+            kernel-params = lib.concatStringsSep "," config.boot.kernelParams;
+          }
+          // config.system.switch.inhibitors
         '';
       };
 
@@ -228,23 +224,16 @@ in
           ln -s ${config.system.build.rebootTriggers} $out/reboot-triggers
         '';
 
-        build.rebootTriggers = pkgs.writeTextFile {
-          name = "reboot-triggers";
-          text = lib.concatMapStringsSep "\n" (drv: drv.outPath) config.system.autoUpgrade.rebootTriggers;
-        };
+        build.rebootTriggers = pkgs.writers.writeJSON "reboot-triggers" config.system.autoUpgrade.rebootTriggers;
       };
     }
 
-    (lib.mkIf (!config.boot.isContainer) {
-      system.autoUpgrade.rebootTriggers = [
-        config.system.build.initialRamdisk
-        config.system.build.kernel
-        config.hardware.firmware
-        (pkgs.writeTextFile {
-          name = "kernel-params";
-          text = lib.concatStringsSep " " config.boot.kernelParams;
-        })
-      ];
+    (lib.mkIf (!config.boot.isContainer && config.boot.kernel.enable) {
+      system.autoUpgrade.rebootTriggers = {
+        kernel = "${config.system.build.kernel}";
+        firmware = "${config.hardware.firmware}";
+        kernel-params = lib.concatStringsSep "," config.boot.kernelParams;
+      };
     })
 
     (lib.mkIf cfg.enable {
@@ -305,6 +294,7 @@ in
         path = with pkgs; [
           coreutils
           gnutar
+          jq
           xz.bin
           gzip
           gitMinimal
@@ -316,7 +306,8 @@ in
 
         script =
           let
-            upgradeFlag = lib.optional (cfg.channel == null && cfg.flake == null) "--upgrade";
+            upgradeFlag = lib.optional (cfg.channel == null && cfg.flake == null && cfg.upgrade) "--upgrade";
+            emptyTriggers = pkgs.writeText "empty-reboot-triggers" "{}";
           in
           if cfg.allowReboot then
             # bash
@@ -364,38 +355,65 @@ in
                 ''
               }
 
-              booted_triggers="$(realpath /run/booted-system)/reboot-triggers"
-              booted_triggers_sha="$(
-                if [ -f "$booted_triggers" ]; then
-                  sha256sum - < "$booted_triggers"
-                else
-                  echo 'none'
-                fi
-              )"
+              # Fall back to an empty set when a generation does not have the
+              # reboot-triggers file.
+              booted_triggers="/run/booted-system/reboot-triggers"
+              if [ ! -f "$booted_triggers" ]; then
+                booted_triggers="${emptyTriggers}"
+              fi
 
-              new_triggers="$(realpath "$new_configuration")/reboot-triggers"
-              new_triggers_sha="$(
-                if [ -f "$new_triggers" ]; then
-                  sha256sum - < "$new_triggers"
-                else
-                  echo 'none'
-                fi
+              new_triggers="$new_configuration/reboot-triggers"
+              if [ ! -f "$new_triggers" ]; then
+                new_triggers="${emptyTriggers}"
+              fi
+
+              diff="$(
+                jq \
+                  --raw-output \
+                  --null-input \
+                  --rawfile current "$booted_triggers" \
+                  --rawfile newgen "$new_triggers" \
+                '
+                  ($current | fromjson) as $old |
+                  ($newgen | fromjson) as $new |
+                  $old |
+                  to_entries |
+                  map(
+                    select(.key | in ($new)) |
+                    select(.value != $new.[.key]) |
+                    [ .key, ":", .value, "->", $new.[.key] ] | join(" ")
+                  ) |
+                  join("\n")
+                ' \
               )"
 
-              ${lib.optionalString (cfg.operation == "switch") # bash
-                ''
-                  echo "Running switch-to-configuration check..."
-                  if "$switch_to_new_configuration" check; then
-                    echo "Checking reboot triggers..."
-                    if [ "$new_triggers_sha" == "$booted_triggers_sha" ]; then
-                      echo "Switching into the new generation..."
-                      # nixos-rebuild boot already set the profile and installed
-                      # the bootloader, so only activate here.
-                      "$switch_to_new_configuration" test
+              ${
+                if cfg.operation == "switch" then
+                  # bash
+                  ''
+                    echo "Running switch-to-configuration check..."
+                    if "$switch_to_new_configuration" check; then
+                      echo "Checking reboot triggers..."
+                      if [ -z "$diff" ]; then
+                        echo "Switching into the new generation..."
+                        # nixos-rebuild boot already set the profile and installed
+                        # the bootloader, so only activate here.
+                        "$switch_to_new_configuration" test
+                        exit 0
+                      fi
+                    fi
+                  ''
+                else
+                  # operation == "boot": never switch live; reboot whenever the
+                  # toplevel changed at all, but skip pointless reboots when the
+                  # built generation is identical to the booted one.
+                  # bash
+                  ''
+                    if [ "$(realpath /run/booted-system)" = "$(realpath "$new_configuration")" ]; then
+                      echo "New generation is identical to the booted one, nothing to do."
                       exit 0
                     fi
-                  fi
-                ''
+                  ''
               }
               ${lib.optionalString (cfg.rebootWindow != null) # bash
                 ''
@@ -405,6 +423,10 @@ in
                   fi
                 ''
               }
+              if [ -n "$diff" ]; then
+                echo "Reboot triggers changed:"
+                echo "$diff"
+              fi
               echo "Scheduling a reboot to activate the new generation"
               systemctl reboot --when="+2min"
             ''

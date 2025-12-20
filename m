From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixosTests.syncthing-*: Format
Date: Sat, 20 Dec 2025 01:17:58 +0000
Message-ID: <472564.patch.153d6ce53417@nixpkgs.nixlore.dev>
In-Reply-To: <472564@nixpkgs.nixlore.dev>
References: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564/commits/153d6ce534170eff32ac2f22e252f5d470e48a2c
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous commit was supposed to make sure that
nixos/tests/syncthing/many-devices.nix was properly formatted, but I
guess that our rules for formatting things are different between when
that commit was made in the master branch vs now in the release-25.05
branch.

Additionally, the previous commit did not fix the formatting in
nixos/tests/syncthing/relay.nix.

This change fixes the formatting for all Syncthing NixOS tests.

Not-cherry-picked-because: Potentially different autoformatting rules depending on time of formatting and branch
---
 nixos/tests/syncthing/many-devices.nix | 117 ++++++++++++-------------
 nixos/tests/syncthing/relay.nix        |   2 +-
 2 files changed, 59 insertions(+), 60 deletions(-)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index f644ce1d2bef..b69c06181c9a 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -173,65 +173,64 @@ in
       settings = settingsWithoutId // settingsWithId;
     };
   };
-  testScript =
-    ''
-      machine.wait_for_unit("syncthing-init.service")
-    ''
-    + (lib.pipe settingsWithId [
-      # Check that folders and devices were added properly and that all IDs exist
-      (lib.mapAttrsRecursive (
-        path: id:
-        checkSettingWithId {
-          # plural -> solitary
-          t = (lib.removeSuffix "s" (builtins.elemAt path 0));
-          inherit id;
-        }
-      ))
-      # Get all the values we applied the above function upon
-      (lib.collect builtins.isString)
-      lib.concatStrings
-    ])
-    + (lib.pipe settingsWithoutId [
-      # Check that all other syncthing.settings were added properly with correct
-      # values
-      (lib.mapAttrsRecursive (
-        path: value:
-        checkSettingWithoutId {
-          t = (builtins.elemAt path 0);
-          n = (builtins.elemAt path 1);
-          v = (builtins.toString value);
-        }
-      ))
-      # Get all the values we applied the above function upon
-      (lib.collect builtins.isString)
-      lib.concatStrings
-    ])
-    + ''
-      # Run the script on the machine
-      machine.succeed("${addDeviceToDeleteScript}")
-    ''
-    + (checkSettingsToDelete {
-      not = false;
-    })
-    + ''
-      # Useful for debugging later
-      machine.copy_from_vm("${configPath}", "before")
+  testScript = ''
+    machine.wait_for_unit("syncthing-init.service")
+  ''
+  + (lib.pipe settingsWithId [
+    # Check that folders and devices were added properly and that all IDs exist
+    (lib.mapAttrsRecursive (
+      path: id:
+      checkSettingWithId {
+        # plural -> solitary
+        t = (lib.removeSuffix "s" (builtins.elemAt path 0));
+        inherit id;
+      }
+    ))
+    # Get all the values we applied the above function upon
+    (lib.collect builtins.isString)
+    lib.concatStrings
+  ])
+  + (lib.pipe settingsWithoutId [
+    # Check that all other syncthing.settings were added properly with correct
+    # values
+    (lib.mapAttrsRecursive (
+      path: value:
+      checkSettingWithoutId {
+        t = (builtins.elemAt path 0);
+        n = (builtins.elemAt path 1);
+        v = (builtins.toString value);
+      }
+    ))
+    # Get all the values we applied the above function upon
+    (lib.collect builtins.isString)
+    lib.concatStrings
+  ])
+  + ''
+    # Run the script on the machine
+    machine.succeed("${addDeviceToDeleteScript}")
+  ''
+  + (checkSettingsToDelete {
+    not = false;
+  })
+  + ''
+    # Useful for debugging later
+    machine.copy_from_vm("${configPath}", "before")
 
-      machine.systemctl("restart syncthing-init.service")
-      machine.wait_for_unit("syncthing-init.service")
-    ''
-    + (checkSettingsToDelete {
-      not = true;
-    })
-    + ''
-      # Useful for debugging later
-      machine.copy_from_vm("${configPath}", "after")
+    machine.systemctl("restart syncthing-init.service")
+    machine.wait_for_unit("syncthing-init.service")
+  ''
+  + (checkSettingsToDelete {
+    not = true;
+  })
+  + ''
+    # Useful for debugging later
+    machine.copy_from_vm("${configPath}", "after")
 
-      # Copy the systemd unit's bash script, to inspect it for debugging.
-      mergeScript = machine.succeed(
-          "systemctl cat syncthing-init.service | "
-          "${pkgs.initool}/bin/initool g - Service ExecStart --value-only"
-      ).strip() # strip from new lines
-      machine.copy_from_vm(mergeScript, "")
-    '';
+    # Copy the systemd unit's bash script, to inspect it for debugging.
+    mergeScript = machine.succeed(
+        "systemctl cat syncthing-init.service | "
+        "${pkgs.initool}/bin/initool g - Service ExecStart --value-only"
+    ).strip() # strip from new lines
+    machine.copy_from_vm(mergeScript, "")
+  '';
 }
diff --git a/nixos/tests/syncthing/relay.nix b/nixos/tests/syncthing/relay.nix
index 29793363414e..e43f2e58f5ef 100644
--- a/nixos/tests/syncthing/relay.nix
+++ b/nixos/tests/syncthing/relay.nix
@@ -1,7 +1,7 @@
 { lib, pkgs, ... }:
 {
   name = "syncthing-relay";
-  meta.maintainers = with pkgs.lib.maintainers; [ ];
+  meta.maintainers = [ ];
 
   nodes.machine = {
     environment.systemPackages = [ pkgs.jq ];

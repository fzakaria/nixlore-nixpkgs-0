From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: add "auto" value to powerOnBoot
Date: Fri, 03 Apr 2026 00:12:48 +0000
Message-ID: <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168/commits/dc803177bcb676432d4c0ad2f3ee485d806751b2
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an "auto" value to the powerOnBoot option, which brings Bluetooth
up the way it was at the last shutdown. So far the option only lets
Bluetooth come up always on or always off after a reboot, regardless of
what the user last chose. A small service notes at shutdown whether
Bluetooth was on or off, and switches it off again at boot if it was off.
---
 nixos/modules/services/hardware/bluetooth.nix | 40 +++++++++++++++++--
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/bluetooth.nix                     | 38 ++++++++++++++++++
 3 files changed, 76 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/bluetooth.nix

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index ca89737e35fd..88b880098aad 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -23,11 +23,13 @@ let
     types
     ;
 
+  persistPowerState = cfg.powerOnBoot == "auto";
+
   cfgFmt = pkgs.formats.ini { };
 
   defaults = {
     General.ControllerMode = "dual";
-    Policy.AutoEnable = cfg.powerOnBoot;
+    Policy.AutoEnable = if persistPowerState then true else cfg.powerOnBoot;
   };
 
   hasDisabledPlugins = builtins.length cfg.disabledPlugins > 0;
@@ -55,9 +57,14 @@ in
       hsphfpd.enable = mkEnableOption "support for hsphfpd[-prototype] implementation";
 
       powerOnBoot = mkOption {
-        type = types.bool;
+        type = types.either types.bool (types.enum [ "auto" ]);
         default = true;
-        description = "Whether to power up the default Bluetooth controller on boot.";
+        description = ''
+          Whether to power up the default Bluetooth controller on boot.
+
+          When set to `"auto"`, Bluetooth comes up the way it was at the
+          last shutdown: on if it was on, off if it was off.
+        '';
       };
 
       package = mkPackageOption pkgs "bluez" { };
@@ -176,6 +183,33 @@ in
           };
         };
     }
+    // (optionalAttrs persistPowerState {
+      bluetooth-persist-power-state = {
+        description = "Persist Bluetooth power state across reboots";
+        after = [ "bluetooth.service" ];
+        requires = [ "bluetooth.service" ];
+        partOf = [ "bluetooth.service" ];
+        wantedBy = [ "bluetooth.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          StateDirectory = "bluetooth";
+          ExecStart = pkgs.writeShellScript "bluetooth-restore-power-state" ''
+            if [ "$(cat /var/lib/bluetooth/power-state 2>/dev/null)" = "off" ]; then
+              ${pkgs.util-linux}/bin/rfkill block bluetooth
+            fi
+          '';
+          ExecStop = pkgs.writeShellScript "bluetooth-save-power-state" ''
+            if ${pkgs.util-linux}/bin/rfkill list bluetooth | grep -q "Soft blocked: yes" \
+              || ${package}/bin/bluetoothctl show 2>/dev/null | grep -q "Powered: no"; then
+              echo off > /var/lib/bluetooth/power-state
+            else
+              echo on > /var/lib/bluetooth/power-state
+            fi
+          '';
+        };
+      };
+    })
     // (optionalAttrs cfg.hsphfpd.enable {
       hsphfpd = {
         after = [ "bluetooth.service" ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..ad3e6473fc7c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -366,6 +366,7 @@ in
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
   bluesky-pds = runTest ./bluesky-pds.nix;
+  bluetooth = runTest ./bluetooth.nix;
   bookorbit = runTest ./web-apps/bookorbit.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
diff --git a/nixos/tests/bluetooth.nix b/nixos/tests/bluetooth.nix
new file mode 100644
index 000000000000..7fbe163f707c
--- /dev/null
+++ b/nixos/tests/bluetooth.nix
@@ -0,0 +1,38 @@
+{ lib, ... }:
+{
+  name = "bluetooth";
+  meta.maintainers = with lib.maintainers; [
+    bittner
+    rnhmjoj
+  ];
+
+  nodes.machine = {
+    hardware.bluetooth.enable = true;
+
+    specialisation = {
+      powerOn.configuration.hardware.bluetooth.powerOnBoot = true;
+      powerOff.configuration.hardware.bluetooth.powerOnBoot = false;
+      auto.configuration.hardware.bluetooth.powerOnBoot = "auto";
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      specialisations = "${nodes.machine.system.build.toplevel}/specialisation";
+      persistUnit = "etc/systemd/system/bluetooth-persist-power-state.service";
+    in
+    ''
+      start_all()
+
+      for name, auto_enable in [("powerOn", "true"), ("powerOff", "false"), ("auto", "true")]:
+          with subtest(f"{name} sets AutoEnable={auto_enable}"):
+              config = machine.succeed(f"cat ${specialisations}/{name}/etc/bluetooth/main.conf")
+              assert f"AutoEnable={auto_enable}" in config, config
+
+      with subtest("only auto persists the power state"):
+          machine.succeed("test -e ${specialisations}/auto/${persistUnit}")
+          machine.fail("test -e ${specialisations}/powerOn/${persistUnit}")
+          machine.fail("test -e ${specialisations}/powerOff/${persistUnit}")
+    '';
+}

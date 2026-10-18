From: "Nicholas Sielicki" <opensource@nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hostapd: add `interfaceName` option
Date: Sun, 18 Oct 2026 00:35:42 +0000
Message-ID: <575450.patch.25537d39d261@nixpkgs.nixlore.dev>
In-Reply-To: <575450@nixpkgs.nixlore.dev>
References: <575450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575450/commits/25537d39d2617ace18d523c47ea31d932395e449
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated interface name is currently always the network
attribute name, which must be prefixed by the radio name.
Sharing one interface name (e.g. mld0) among link BSSs of a
Wi-Fi 7 multi-link device on different radios, with mld_ap=1,
is required for MLO support. An MLO AP therefore cannot be
configured without rewriting the generated config from
dynamicConfigScripts.

Add networks.<name>.interfaceName, defaulting to the attribute
name, and emit it as the interface=/bss= value. Attribute names
still order the primary BSS first and name the ACL files. The
primary BSS must keep the radio's name, since systemd device
dependencies reference it.

Signed-off-by: Nicholas Sielicki <opensource@nslick.com>
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/services/networking/hostapd.nix | 28 ++++++++++++++++---
 nixos/tests/wpa_supplicant.nix                | 10 +++++++
 3 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 687661258f3c..5bb8387af5c4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -476,6 +476,8 @@ The above example can be migrated via the following structured code block:
 
 - `services.esphome` has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
 
+- `services.hostapd` gained [`interfaceName`](#opt-services.hostapd.radios._name_.networks._name_.interfaceName) per network, separating the interface name emitted in the hostapd configuration from the network attribute name. Secondary BSSs on different radios can now share an interface name (for example `mld0`) when configured as links of the same Wi-Fi 7 multi-link device with `settings.mld_ap = true`, which is required for MLO support. It defaults to the attribute name, so existing configurations are unchanged.
+
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 8623939b92b3..e5c6ebf46e03 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -88,12 +88,12 @@ let
 
   # Generates the header for a single BSS (i.e. WiFi network)
   writeBssHeader =
-    radio: bss: bssIdx:
+    radio: bss: interfaceName: bssIdx:
     pkgs.writeText "hostapd-radio-${radio}-bss-${bss}.conf" ''
       ''\n''\n# BSS ${toString bssIdx}: ${bss}
       ################################
 
-      ${if bssIdx == 0 then "interface" else "bss"}=${bss}
+      ${if bssIdx == 0 then "interface" else "bss"}=${interfaceName}
     '';
 
   makeRadioRuntimeFiles =
@@ -128,7 +128,7 @@ let
             rm -f "$mac_deny_file"
             touch "$mac_deny_file"
 
-            cat ${writeBssHeader radio bss bssIdx} >> "$hostapd_config_file"
+            cat ${writeBssHeader radio bss bssCfg.interfaceName bssIdx} >> "$hostapd_config_file"
             cat ${escapeShellArg (extraSettingsFormat.generate "hostapd-radio-${radio}-bss-${bss}-extra.conf" bssCfg.settings)} >> "$hostapd_config_file"
             ${concatMapStrings (
               script: "${script} \"$hostapd_config_file\" \"$mac_allow_file\" \"$mac_deny_file\"\n"
@@ -569,6 +569,22 @@ in
                 type = types.attrsOf (
                   types.submodule (bssSubmod: {
                     options = {
+                      interfaceName = mkOption {
+                        type = types.str;
+                        default = bssSubmod.config._module.args.name;
+                        defaultText = lib.literalMD "the network's attribute name";
+                        example = "mld0";
+                        description = ''
+                          Network interface name emitted in the hostapd configuration.
+                          Secondary BSSs on different radios may share an interface
+                          name when configured as links of the same multi-link device
+                          (with `settings.mld_ap = true`). The attribute name remains
+                          the unique configuration identity, including for ACL files.
+
+                          The primary BSS must use the radio's interface name.
+                        '';
+                      };
+
                       logLevel = mkOption {
                         default = 2;
                         type = types.ints.between 0 4;
@@ -1390,6 +1406,10 @@ in
             assertion = length (filter (bss: bss == radio) (attrNames radioCfg.networks)) == 1;
             message = "hostapd radio ${radio}: Exactly one network must be named like the radio, for reasons internal to hostapd.";
           }
+          {
+            assertion = radioCfg.networks ? ${radio} && radioCfg.networks.${radio}.interfaceName == radio;
+            message = "hostapd radio ${radio}: The primary network's interfaceName must match the radio name used for device dependencies.";
+          }
           {
             assertion =
               (radioCfg.wifi4.enable && builtins.elem "HT40-" radioCfg.wifi4.capabilities)
@@ -1412,7 +1432,7 @@ in
             [
               {
                 assertion = hasPrefix radio bss;
-                message = "hostapd radio ${radio} bss ${bss}: The bss (network) name ${bss} is invalid. It must be prefixed by the radio name for reasons internal to hostapd. A valid name would be e.g. ${radio}, ${radio}-1, ...";
+                message = "hostapd radio ${radio} bss ${bss}: The network attribute name must be prefixed by the radio name to keep configuration identities distinct and order the primary BSS first. Use interfaceName to select a different secondary interface name.";
               }
               {
                 assertion = (length (attrNames radioCfg.networks) > 1) -> (bssCfg.bssid != null);
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index e84644612885..1174466deff3 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -86,6 +86,9 @@ let
               };
               wlan0-3 = {
                 ssid = "nixos-test-wpa2";
+                # Decouple the BSS interface name from the attribute name,
+                # as multi-link setups do with a shared name like mld0.
+                interfaceName = "wlan0-legacy";
                 authentication = {
                   mode = "wpa2-sha256";
                   wpaPassword = naughtyPassphrase;
@@ -141,6 +144,13 @@ let
         machine.wait_for_unit("hostapd.service")
         machine.copy_from_machine("/run/hostapd/wlan0.hostapd.conf")
 
+        with subtest("Secondary BSS uses its configured interfaceName"):
+            machine.succeed("grep -qx 'interface=wlan0' /run/hostapd/wlan0.hostapd.conf")
+            machine.succeed("grep -qx 'bss=wlan0-legacy' /run/hostapd/wlan0.hostapd.conf")
+            machine.fail("grep -qx 'bss=wlan0-3' /run/hostapd/wlan0.hostapd.conf")
+            machine.succeed("test -d /sys/class/net/wlan0-legacy")
+            machine.fail("test -d /sys/class/net/wlan0-3")
+
         ${extraTestScript}
       '';
     };

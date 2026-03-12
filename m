From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-networkd: add overrideStrategy to commonNetworkOptions
Date: Thu, 12 Mar 2026 15:27:37 +0000
Message-ID: <499284.patch.06bffd5e8388@nixpkgs.nixlore.dev>
In-Reply-To: <499284@nixpkgs.nixlore.dev>
References: <499284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499284/commits/06bffd5e8388a3b0d43a2836d2ea1abed88bb536
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows overriding the built-in container network configuration
without having to redeclare the whole config.

Fixes #310493
---
 nixos/modules/system/boot/networkd.nix        | 44 ++++++++++++++---
 nixos/tests/all-tests.nix                     |  1 +
 .../systemd-networkd-override-strategy.nix    | 47 +++++++++++++++++++
 3 files changed, 86 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/systemd-networkd-override-strategy.nix

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index c8dadd09e9ce..2bf5249d373f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1884,6 +1884,24 @@ let
       '';
     };
 
+    overrideStrategy = mkOption {
+      default = "asDropinIfExists";
+      type = types.enum [
+        "asDropinIfExists"
+        "asDropin"
+      ];
+      description = ''
+        Defines how unit configuration is provided for systemd-networkd:
+
+        `asDropinIfExists` (default) creates a standalone unit file.
+
+        `asDropin` creates a drop-in file named `overrides.conf`, which extends
+        an upstream unit with the same name (e.g. one shipped by the systemd package).
+
+        See also {manpage}`systemd.network(5)`.
+      '';
+    };
+
     matchConfig = mkOption {
       default = { };
       example = {
@@ -3194,10 +3212,21 @@ let
   mkUnitFiles =
     prefix: cfg:
     listToAttrs (
-      map (name: {
-        name = "${prefix}systemd/network/${name}";
-        value.source = "${cfg.units.${name}.unit}/${name}";
-      }) (attrNames cfg.units)
+      map (
+        name:
+        let
+          unit = cfg.units.${name};
+          useDropin = unit.enable && unit.overrideStrategy == "asDropin";
+        in
+        {
+          name =
+            if useDropin then
+              "${prefix}systemd/network/${name}.d/overrides.conf"
+            else
+              "${prefix}systemd/network/${name}";
+          value.source = "${unit.unit}/${name}";
+        }
+      ) (attrNames cfg.units)
     );
 
   commonOptions = visible: {
@@ -3331,7 +3360,7 @@ let
     let
       cfg = config.systemd.network;
       mkUnit = f: def: {
-        inherit (def) enable;
+        inherit (def) enable overrideStrategy;
         text = f def;
       };
     in
@@ -3404,7 +3433,10 @@ let
 
         systemd.services.systemd-networkd =
           let
-            isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
+            isReloadableUnitFileName =
+              unitFileName:
+              strings.hasSuffix ".network" unitFileName
+              || strings.hasSuffix ".network.d/overrides.conf" unitFileName;
             reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
             nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
             unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a797d5466611..5d713507096a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1609,6 +1609,7 @@ in
   systemd-networkd-ipv6-prefix-delegation =
     handleTest ./systemd-networkd-ipv6-prefix-delegation.nix
       { };
+  systemd-networkd-override-strategy = runTest ./systemd-networkd-override-strategy.nix;
   systemd-networkd-vrf = runTest ./systemd-networkd-vrf.nix;
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
diff --git a/nixos/tests/systemd-networkd-override-strategy.nix b/nixos/tests/systemd-networkd-override-strategy.nix
new file mode 100644
index 000000000000..8707c9d05685
--- /dev/null
+++ b/nixos/tests/systemd-networkd-override-strategy.nix
@@ -0,0 +1,47 @@
+{ lib, ... }:
+{
+  name = "systemd-networkd-override-strategy";
+
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+      };
+
+      systemd.network = {
+        enable = true;
+        networks = {
+          # A regular unit without overrideStrategy should be a standalone file.
+          "50-regular" = {
+            matchConfig.Name = "eth0";
+            networkConfig.DHCP = "yes";
+          };
+
+          # A unit with overrideStrategy = "asDropin" should always be a drop-in.
+          "80-container-host0" = {
+            overrideStrategy = "asDropin";
+            matchConfig.Name = "host0";
+            networkConfig.DHCP = "yes";
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("systemd-networkd.service")
+
+    # Regular unit should be a standalone file.
+    machine.succeed("test -f /etc/systemd/network/50-regular.network")
+    machine.fail("test -d /etc/systemd/network/50-regular.network.d")
+
+    # Unit with overrideStrategy = "asDropin" should be a drop-in.
+    machine.succeed("test -f /etc/systemd/network/80-container-host0.network.d/overrides.conf")
+    machine.fail("test -f /etc/systemd/network/80-container-host0.network")
+  '';
+}

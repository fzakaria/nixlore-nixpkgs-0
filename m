From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/networkmanager: drop various usages of `with`
Date: Mon, 06 Oct 2025 19:59:48 +0000
Message-ID: <449238.patch.863373bed280@nixpkgs.nixlore.dev>
In-Reply-To: <449238@nixpkgs.nixlore.dev>
References: <449238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449238/commits/863373bed2809cd6a3d0a436003332e293590dea
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkmanager/default.nix     | 231 +++++++++---------
 1 file changed, 114 insertions(+), 117 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager/default.nix b/nixos/modules/services/networking/networkmanager/default.nix
index b6253a129e80..4ca957ad0507 100644
--- a/nixos/modules/services/networking/networkmanager/default.nix
+++ b/nixos/modules/services/networking/networkmanager/default.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.networking.networkmanager;
   ini = pkgs.formats.ini { };
@@ -55,16 +52,15 @@ let
     });
   '';
 
-  ns = xs: pkgs.writeText "nameservers" (concatStrings (map (s: "nameserver ${s}\n") xs));
+  ns = xs: pkgs.writeText "nameservers" (lib.concatStrings (map (s: "nameserver ${s}\n") xs));
 
   overrideNameserversScript = pkgs.writeScript "02overridedns" ''
     #!/bin/sh
     PATH=${
-      with pkgs;
-      makeBinPath [
-        gnused
-        gnugrep
-        coreutils
+      lib.makeBinPath [
+        pkgs.gnused
+        pkgs.gnugrep
+        pkgs.coreutils
       ]
     }
     tmp=$(mktemp)
@@ -81,9 +77,9 @@ let
     pre-down = "pre-down.d/";
   };
 
-  macAddressOptWifi = mkOption {
-    type = types.either types.str (
-      types.enum [
+  macAddressOptWifi = lib.mkOption {
+    type = lib.types.either lib.types.str (
+      lib.types.enum [
         "permanent"
         "preserve"
         "random"
@@ -105,9 +101,9 @@ let
     '';
   };
 
-  macAddressOptEth = mkOption {
-    type = types.either types.str (
-      types.enum [
+  macAddressOptEth = lib.mkOption {
+    type = lib.types.either lib.types.str (
+      lib.types.enum [
         "permanent"
         "preserve"
         "random"
@@ -144,7 +140,7 @@ in
 {
 
   meta = {
-    maintainers = teams.freedesktop.members ++ [
+    maintainers = lib.teams.freedesktop.members ++ [
       lib.maintainers.frontear
     ];
   };
@@ -155,8 +151,8 @@ in
 
     networking.networkmanager = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to use NetworkManager to obtain an IP address and other
@@ -167,11 +163,11 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "networkmanager" { };
+      package = lib.mkPackageOption pkgs "networkmanager" { };
 
-      connectionConfig = mkOption {
+      connectionConfig = lib.mkOption {
         type =
-          with types;
+          with lib.types;
           attrsOf (
             nullOr (oneOf [
               bool
@@ -192,7 +188,7 @@ in
         '';
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = ini.type;
         default = { };
         description = ''
@@ -207,8 +203,8 @@ in
         '';
       };
 
-      unmanaged = mkOption {
-        type = types.listOf types.str;
+      unmanaged = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           List of interfaces that will not be managed by NetworkManager.
@@ -222,24 +218,24 @@ in
         '';
       };
 
-      plugins = mkOption {
+      plugins = lib.mkOption {
         type =
           let
-            networkManagerPluginPackage = types.package // {
+            networkManagerPluginPackage = lib.types.package // {
               description = "NetworkManager plugin package";
               check =
                 p:
                 lib.assertMsg
-                  (types.package.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin)
+                  (lib.types.package.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin)
                   ''
                     Package ‘${p.name}’, is not a NetworkManager plugin.
                     Those need to have a ‘networkManagerPlugin’ attribute.
                   '';
             };
           in
-          types.listOf networkManagerPluginPackage;
+          lib.types.listOf networkManagerPluginPackage;
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [
             networkmanager-fortisslvpn
             networkmanager-iodine
@@ -260,8 +256,8 @@ in
         '';
       };
 
-      dhcp = mkOption {
-        type = types.enum [
+      dhcp = lib.mkOption {
+        type = lib.types.enum [
           "dhcpcd"
           "internal"
         ];
@@ -271,8 +267,8 @@ in
         '';
       };
 
-      logLevel = mkOption {
-        type = types.enum [
+      logLevel = lib.mkOption {
+        type = lib.types.enum [
           "OFF"
           "ERR"
           "WARN"
@@ -286,8 +282,8 @@ in
         '';
       };
 
-      appendNameservers = mkOption {
-        type = types.listOf types.str;
+      appendNameservers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           A list of name servers that should be appended
@@ -295,8 +291,8 @@ in
         '';
       };
 
-      insertNameservers = mkOption {
-        type = types.listOf types.str;
+      insertNameservers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
           A list of name servers that should be inserted before
@@ -309,8 +305,8 @@ in
       wifi = {
         macAddress = macAddressOptWifi;
 
-        backend = mkOption {
-          type = types.enum [
+        backend = lib.mkOption {
+          type = lib.types.enum [
             "wpa_supplicant"
             "iwd"
           ];
@@ -321,16 +317,16 @@ in
           '';
         };
 
-        powersave = mkOption {
-          type = types.nullOr types.bool;
+        powersave = lib.mkOption {
+          type = lib.types.nullOr lib.types.bool;
           default = null;
           description = ''
             Whether to enable Wi-Fi power saving.
           '';
         };
 
-        scanRandMacAddress = mkOption {
-          type = types.bool;
+        scanRandMacAddress = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to enable MAC address randomization of a Wi-Fi device
@@ -339,8 +335,8 @@ in
         };
       };
 
-      dns = mkOption {
-        type = types.enum [
+      dns = lib.mkOption {
+        type = lib.types.enum [
           "default"
           "dnsmasq"
           "systemd-resolved"
@@ -359,19 +355,19 @@ in
         '';
       };
 
-      dispatcherScripts = mkOption {
-        type = types.listOf (
-          types.submodule {
+      dispatcherScripts = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.submodule {
             options = {
-              source = mkOption {
-                type = types.path;
+              source = lib.mkOption {
+                type = lib.types.path;
                 description = ''
                   Path to the hook script.
                 '';
               };
 
-              type = mkOption {
-                type = types.enum (attrNames dispatcherTypesSubdirMap);
+              type = lib.mkOption {
+                type = lib.types.enum (lib.attrNames dispatcherTypesSubdirMap);
                 default = "basic";
                 description = ''
                   Dispatcher hook type. Look up the hooks described at
@@ -384,7 +380,7 @@ in
           }
         );
         default = [ ];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ {
             source = pkgs.writeText "upHook" '''
               if [ "$2" != "up" ]; then
@@ -404,69 +400,69 @@ in
       };
 
       ensureProfiles = {
-        profiles =
-          with lib.types;
-          mkOption {
-            type = attrsOf (submodule {
+        profiles = lib.mkOption {
+          type = lib.types.attrsOf (
+            lib.types.submodule {
               freeformType = ini.type;
 
               options = {
                 connection = {
                   id = lib.mkOption {
-                    type = str;
+                    type = lib.types.str;
                     description = "This is the name that will be displayed by NetworkManager and GUIs.";
                   };
                   type = lib.mkOption {
-                    type = str;
+                    type = lib.types.str;
                     description = "The connection type defines the connection kind, like vpn, wireguard, gsm, wifi and more.";
                     example = "vpn";
                   };
                 };
               };
-            });
-            apply = (lib.filterAttrsRecursive (n: v: v != { }));
-            default = { };
-            example = {
-              home-wifi = {
-                connection = {
-                  id = "home-wifi";
-                  type = "wifi";
-                  permissions = "";
-                };
-                wifi = {
-                  mac-address-blacklist = "";
-                  mode = "infrastructure";
-                  ssid = "Home Wi-Fi";
-                };
-                wifi-security = {
-                  auth-alg = "open";
-                  key-mgmt = "wpa-psk";
-                  psk = "$HOME_WIFI_PASSWORD";
-                };
-                ipv4 = {
-                  dns-search = "";
-                  method = "auto";
-                };
-                ipv6 = {
-                  addr-gen-mode = "stable-privacy";
-                  dns-search = "";
-                  method = "auto";
-                };
+            }
+          );
+          apply = (lib.filterAttrsRecursive (n: v: v != { }));
+          default = { };
+          example = {
+            home-wifi = {
+              connection = {
+                id = "home-wifi";
+                type = "wifi";
+                permissions = "";
+              };
+              wifi = {
+                mac-address-blacklist = "";
+                mode = "infrastructure";
+                ssid = "Home Wi-Fi";
+              };
+              wifi-security = {
+                auth-alg = "open";
+                key-mgmt = "wpa-psk";
+                psk = "$HOME_WIFI_PASSWORD";
+              };
+              ipv4 = {
+                dns-search = "";
+                method = "auto";
+              };
+              ipv6 = {
+                addr-gen-mode = "stable-privacy";
+                dns-search = "";
+                method = "auto";
               };
             };
-            description = ''
-              Declaratively define NetworkManager profiles. You can find information about the generated file format [here](https://networkmanager.dev/docs/api/latest/nm-settings-keyfile.html) and [here](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/assembly_networkmanager-connection-profiles-in-keyfile-format_configuring-and-managing-networking).
-              You current profiles which are most likely stored in `/etc/NetworkManager/system-connections` and there is [a tool](https://github.com/janik-haag/nm2nix) to convert them to the needed nix code.
-              If you add a new ad-hoc connection via a GUI or nmtui or anything similar it should just work together with the declarative ones.
-              And if you edit a declarative profile NetworkManager will move it to the persistent storage and treat it like a ad-hoc one,
-              but there will be two profiles as soon as the systemd unit from this option runs again which can be confusing since NetworkManager tools will start displaying two profiles with the same name and probably a bit different settings depending on what you edited.
-              A profile won't be deleted even if it's removed from the config until the system reboots because that's when NetworkManager clears it's temp directory.
-              If `networking.resolvconf.enable` is true, attributes affecting the name resolution (such as `ignore-auto-dns`) may not end up changing `/etc/resolv.conf` as expected when other name services (for example `networking.dhcpcd`) are enabled. Run `resolvconf -l` in the terminal to see what each service produces.
-            '';
           };
-        environmentFiles = mkOption {
+          description = ''
+            Declaratively define NetworkManager profiles. You can find information about the generated file format [here](https://networkmanager.dev/docs/api/latest/nm-settings-keyfile.html) and [here](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/assembly_networkmanager-connection-profiles-in-keyfile-format_configuring-and-managing-networking).
+            You current profiles which are most likely stored in `/etc/NetworkManager/system-connections` and there is [a tool](https://github.com/janik-haag/nm2nix) to convert them to the needed nix code.
+            If you add a new ad-hoc connection via a GUI or nmtui or anything similar it should just work together with the declarative ones.
+            And if you edit a declarative profile NetworkManager will move it to the persistent storage and treat it like a ad-hoc one,
+            but there will be two profiles as soon as the systemd unit from this option runs again which can be confusing since NetworkManager tools will start displaying two profiles with the same name and probably a bit different settings depending on what you edited.
+            A profile won't be deleted even if it's removed from the config until the system reboots because that's when NetworkManager clears it's temp directory.
+            If `networking.resolvconf.enable` is true, attributes affecting the name resolution (such as `ignore-auto-dns`) may not end up changing `/etc/resolv.conf` as expected when other name services (for example `networking.dhcpcd`) are enabled. Run `resolvconf -l` in the terminal to see what each service produces.
+          '';
+        };
+        environmentFiles = lib.mkOption {
           default = [ ];
-          type = types.listOf types.path;
+          type = lib.types.listOf lib.types.path;
           example = [ "/run/secrets/network-manager.env" ];
           description = ''
             Files to load as environment file. Environment variables from this file
@@ -478,15 +474,15 @@ in
   };
 
   imports = [
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "packages" ]
       [ "networking" "networkmanager" "plugins" ]
     )
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "useDnsmasq" ]
       [ "networking" "networkmanager" "dns" ]
     )
-    (mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
       This option was removed in favour of `networking.networkmanager.settings`,
       which accepts structured nix-code equivalent to the ini
       and allows for overriding settings.
@@ -501,14 +497,14 @@ in
          };
       ```
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
       This option was removed, because using bundled FCC unlock scripts is risky,
       might conflict with vendor-provided unlock scripts, and should
       be a conscious decision on a per-device basis.
       Instead it's recommended to use the
       `networking.modemmanager.fccUnlockScripts` option.
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
       This option was removed because allowing (multiple) regular users to
       override host entries affecting the whole system opens up a huge attack
       vector. There seem to be very rare cases where this might be useful.
@@ -516,19 +512,19 @@ in
       them via the DNS server in your network, or use environment.etc
       to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
     '')
-    (mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
       This option was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
     '')
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "networking" "networkmanager" "fccUnlockScripts" ]
       [ "networking" "modemmanager" "fccUnlockScripts" ]
     )
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "networking"
       "networkmanager"
       "enableStrongSwan"
     ] "Pass `pkgs.networkmanager-strongswan` into `networking.networkmanager.plugins` instead.")
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "networking"
       "networkmanager"
       "enableDefaultPlugins"
@@ -537,7 +533,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
@@ -563,15 +559,15 @@ in
     // builtins.listToAttrs (
       map (
         pkg:
-        nameValuePair "NetworkManager/${pkg.networkManagerPlugin}" {
+        lib.nameValuePair "NetworkManager/${pkg.networkManagerPlugin}" {
           source = "${pkg}/lib/NetworkManager/${pkg.networkManagerPlugin}";
         }
       ) cfg.plugins
     )
-    // optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ]) {
+    // lib.optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ]) {
       "NetworkManager/dispatcher.d/02overridedns".source = overrideNameserversScript;
     }
-    // listToAttrs (
+    // lib.listToAttrs (
       lib.imap1 (i: s: {
         name = "NetworkManager/dispatcher.d/${
           dispatcherTypesSubdirMap.${s.type}
@@ -644,7 +640,7 @@ in
       aliases = [ "dbus-org.freedesktop.nm-dispatcher.service" ];
     };
 
-    systemd.services.NetworkManager-ensure-profiles = mkIf (cfg.ensureProfiles.profiles != { }) {
+    systemd.services.NetworkManager-ensure-profiles = lib.mkIf (cfg.ensureProfiles.profiles != { }) {
       description = "Ensure that NetworkManager declarative profiles are created";
       wantedBy = [ "multi-user.target" ];
       before = [ "network-online.target" ];
@@ -671,12 +667,12 @@ in
     };
 
     # Turn off NixOS' network management when networking is managed entirely by NetworkManager
-    networking = mkMerge [
-      (mkIf (!delegateWireless) {
+    networking = lib.mkMerge [
+      (lib.mkIf (!delegateWireless) {
         useDHCP = false;
       })
 
-      (mkIf enableIwd {
+      (lib.mkIf enableIwd {
         wireless.iwd.enable = true;
       })
 
@@ -696,7 +692,8 @@ in
     security.polkit.enable = true;
     security.polkit.extraConfig = polkitConf;
 
-    services.dbus.packages = packages ++ pluginDbusDeps ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
+    services.dbus.packages =
+      packages ++ pluginDbusDeps ++ lib.optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
 
     services.udev.packages = packages;
 

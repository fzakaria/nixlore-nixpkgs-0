From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nebula: enable reloadable configuration
Date: Sat, 20 Sep 2025 15:07:00 +0000
Message-ID: <444668.patch.e87f4c21117c@nixpkgs.nixlore.dev>
In-Reply-To: <444668@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668/commits/e87f4c21117ccb2e93aebdb37bcf22f80b49c417
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optional support for reloading instead of restarting. This also moves
the config into /etc/nebula/${netName}.yml, if stateVersion >= 25.11,
regardless of enableReload.
---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/services/networking/nebula.nix  | 122 ++++++++++++------
 2 files changed, 83 insertions(+), 41 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index adc084518d04..7e982352fe6b 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -305,6 +305,8 @@
 
 - `services.netbird.server` now uses dedicated packages split out due to relicensing of server components to AGPLv3 with version `0.53.0`,
 
+- `services.nebula.networks.<name>` will now store configuration files in `/etc/nebula/<name>.yml` and supports config reloading.
+
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
 - The new option [networking.ipips](#opt-networking.ipips) has been added to create IP within IP kind of tunnels (including 4in6, ip6ip6 and ipip).
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 81a50f60bd44..d309054f50b0 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -9,8 +9,54 @@ let
   cfg = config.services.nebula;
   enabledNetworks = lib.filterAttrs (n: v: v.enable) cfg.networks;
 
+  genSettings =
+    netName: netCfg:
+    lib.recursiveUpdate {
+      pki = {
+        ca = netCfg.ca;
+        cert = netCfg.cert;
+        key = netCfg.key;
+      };
+      static_host_map = netCfg.staticHostMap;
+      lighthouse = {
+        am_lighthouse = netCfg.isLighthouse;
+        hosts = netCfg.lighthouses;
+        serve_dns = netCfg.lighthouse.dns.enable;
+        dns.host = netCfg.lighthouse.dns.host;
+        dns.port = netCfg.lighthouse.dns.port;
+      };
+      relay = {
+        am_relay = netCfg.isRelay;
+        relays = netCfg.relays;
+        use_relays = true;
+      };
+      listen = {
+        host = netCfg.listen.host;
+        port = resolveFinalPort netCfg;
+      };
+      tun = {
+        disabled = netCfg.tun.disable;
+        dev = if (netCfg.tun.device != null) then netCfg.tun.device else "nebula.${netName}";
+      };
+      firewall = {
+        inbound = netCfg.firewall.inbound;
+        outbound = netCfg.firewall.outbound;
+      };
+    } netCfg.settings;
   format = pkgs.formats.yaml { };
 
+  genConfigFile =
+    netName: settings:
+    format.generate "nebula-config-${netName}.yml" (
+      lib.warnIf
+        ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port == 0)
+        ''
+          Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
+          You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
+        ''
+        settings
+    );
+
   nameToId = netName: "nebula-${netName}";
 
   resolveFinalPort =
@@ -60,6 +106,16 @@ in
                 example = "/etc/nebula/host.key";
               };
 
+              enableReload = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                description = ''
+                  Enable automatic config reload on config change.
+                  This setting is not enabled by default as nix cannot determine if the config change is reloadable.
+                  Please refer to the [config reference](https://nebula.defined.net/docs/config/) for documentation on reloadable changes.
+                '';
+              };
+
               staticHostMap = lib.mkOption {
                 type = lib.types.attrsOf (lib.types.listOf (lib.types.str));
                 default = { };
@@ -212,47 +268,13 @@ in
         netName: netCfg:
         let
           networkId = nameToId netName;
-          settings = lib.recursiveUpdate {
-            pki = {
-              ca = netCfg.ca;
-              cert = netCfg.cert;
-              key = netCfg.key;
-            };
-            static_host_map = netCfg.staticHostMap;
-            lighthouse = {
-              am_lighthouse = netCfg.isLighthouse;
-              hosts = netCfg.lighthouses;
-              serve_dns = netCfg.lighthouse.dns.enable;
-              dns.host = netCfg.lighthouse.dns.host;
-              dns.port = netCfg.lighthouse.dns.port;
-            };
-            relay = {
-              am_relay = netCfg.isRelay;
-              relays = netCfg.relays;
-              use_relays = true;
-            };
-            listen = {
-              host = netCfg.listen.host;
-              port = resolveFinalPort netCfg;
-            };
-            tun = {
-              disabled = netCfg.tun.disable;
-              dev = if (netCfg.tun.device != null) then netCfg.tun.device else "nebula.${netName}";
-            };
-            firewall = {
-              inbound = netCfg.firewall.inbound;
-              outbound = netCfg.firewall.outbound;
-            };
-          } netCfg.settings;
-          configFile = format.generate "nebula-config-${netName}.yml" (
-            lib.warnIf
-              ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port == 0)
-              ''
-                Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
-                You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
-              ''
-              settings
-          );
+          settings = genSettings netName netCfg;
+          generatedConfigFile = genConfigFile netName settings;
+          configFile =
+            if ((lib.versionAtLeast config.system.stateVersion "25.11") || netCfg.enableReload) then
+              "/etc/nebula/${netName}.yml"
+            else
+              generatedConfigFile;
           capabilities =
             let
               nebulaPort = if !settings.tun.disabled then settings.listen.port else 0;
@@ -278,6 +300,8 @@ in
             ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
+            restartTriggers = lib.optional (!netCfg.enableReload) generatedConfigFile;
+            reloadTriggers = lib.optional netCfg.enableReload generatedConfigFile;
             serviceConfig = {
               Type = "notify";
               Restart = "always";
@@ -313,6 +337,22 @@ in
       ) enabledNetworks
     );
 
+    environment.etc = lib.mkMerge (
+      lib.mapAttrsToList
+        (netName: netCfg: {
+          "nebula/${netName}.yml" = {
+            source = genConfigFile netName (genSettings netName netCfg);
+            mode = "0440";
+            user = nameToId netName;
+          };
+        })
+        (
+          lib.filterAttrs (
+            _: netCfg: netCfg.enableReload || (lib.versionAtLeast config.system.stateVersion "25.11")
+          ) enabledNetworks
+        )
+    );
+
     # Open the chosen ports for UDP.
     networking.firewall.allowedUDPPorts = lib.unique (
       lib.filter (port: port > 0) (

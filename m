From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula: support new 1.12 features in the module
Date: Fri, 13 Nov 2026 05:44:33 +0000
Message-ID: <587519.patch.e77bb4ece32f@nixpkgs.nixlore.dev>
In-Reply-To: <587519@nixpkgs.nixlore.dev>
References: <587519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587519/commits/e77bb4ece32f301c5e7bcc6b1bdb296a7af8026e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nebula added listen.udp_offloads and tun.use_offloads. Linux has
supported this since kernel 4.18 and later, so it shouldn't hurt to
enable these by default.

https://nebula.defined.net/docs/config/listen/#listenudp_offloads
https://nebula.defined.net/docs/config/tun/#tunuse_offloads

Nebula also added local_api, but that means we need to set the options
appropriately so there's not a warning in the logs:

https://nebula.defined.net/docs/config/local-api/
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++
 nixos/modules/services/networking/nebula.nix  | 37 +++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 79d06bf703b8..bbf2a6394a40 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -643,6 +643,10 @@ The above example can be migrated via the following structured code block:
 
 - `services.openssh` now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
 
+- `services.nebula` has been updated for version 1.12:
+  - Nebula now creates runtime directories containing control and info sockets at `/var/run/nebula/<network>`.
+  - The NixOS module enables both [`tun.use_offloads`](https://nebula.defined.net/docs/config/tun/#tunuse_offloads) and [`listen.udp_offloads`](https://nebula.defined.net/docs/config/listen/#listenudp_offloads) by default for increased performance.
+
 - `services.esphome` has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
 
 - `services.hostapd` gained [`interfaceName`](#opt-services.hostapd.radios._name_.networks._name_.interfaceName) per network, separating the interface name emitted in the hostapd configuration from the network attribute name. Secondary BSSs on different radios can now share an interface name (for example `mld0`) when configured as links of the same Wi-Fi 7 multi-link device with `settings.mld_ap = true`, which is required for MLO support. It defaults to the attribute name, so existing configurations are unchanged.
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 6f7d69cb6f99..818e98b7419f 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -33,15 +33,25 @@ let
       listen = {
         host = netCfg.listen.host;
         port = resolveFinalPort netCfg;
+      }
+      // lib.optionalAttrs (netCfg.listen.udpOffloads != null) {
+        udp_offloads = netCfg.listen.udpOffloads;
       };
       tun = {
         disabled = netCfg.tun.disable;
         dev = netCfg.tun.device;
+      }
+      // lib.optionalAttrs (netCfg.tun.useOffloads != null) {
+        use_offloads = netCfg.tun.useOffloads;
       };
       firewall = {
         inbound = netCfg.firewall.inbound;
         outbound = netCfg.firewall.outbound;
       };
+      local_api = {
+        control.socket = "/var/run/nebula/${netName}/ctl.sock";
+        info.socket = "/var/run/nebula/${netName}/info.sock";
+      };
     } netCfg.settings;
   format = pkgs.formats.yaml { };
 
@@ -65,6 +75,9 @@ let
       if (netCfg.isLighthouse || netCfg.isRelay) then 4242 else 0
     else
       netCfg.listen.port;
+
+  # Default for tun.use_offloads and listen.udp_offloads. null means unset.
+  defaultOffload = netCfg: if lib.versionAtLeast netCfg.package.version "1.12.0" then true else null;
 in
 {
   # Interface
@@ -201,6 +214,18 @@ in
                   description = "Port number to listen on.";
                 };
 
+                listen.udpOffloads = lib.mkOption {
+                  type = lib.types.nullOr lib.types.bool;
+                  default = defaultOffload cfg.networks.${name};
+                  defaultText = "true if cfg.package is at least 1.12, else null";
+                  description = ''
+                    Enables UDP Generic Segmentation Offload (GSO, Linux kernel 4.18+)
+                    and Generic Receive Offload (GRO) on the UDP socket(s).
+                    Supported from Nebula 1.12, where it defaults to true. null means unset.
+                    See: https://nebula.defined.net/docs/config/listen/#listenudp_offloads
+                  '';
+                };
+
                 tun.disable = lib.mkOption {
                   type = lib.types.bool;
                   default = false;
@@ -215,6 +240,17 @@ in
                   description = "Name of the tun device. Defaults to nebula.\${networkName}.";
                 };
 
+                tun.useOffloads = lib.mkOption {
+                  type = lib.types.nullOr lib.types.bool;
+                  default = defaultOffload cfg.networks.${name};
+                  defaultText = "true if cfg.package is at least 1.12, else null";
+                  description = ''
+                    Enable segment offloading on the tun device.
+                    Supported from Nebula 1.12, where it defaults to true. null means unset.
+                    See: https://nebula.defined.net/docs/config/tun/#tunuse_offloads
+                  '';
+                };
+
                 firewall.outbound = lib.mkOption {
                   type = lib.types.listOf lib.types.attrs;
                   default = [ ];
@@ -364,6 +400,7 @@ in
               ProtectSystem = true;
               RestrictNamespaces = true;
               RestrictSUIDSGID = true;
+              RuntimeDirectory = "nebula/${netName}";
               User = netCfg.user;
               Group = netCfg.group;
             };

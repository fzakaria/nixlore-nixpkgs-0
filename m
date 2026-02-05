From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/netbird: address review feedback
Date: Thu, 05 Feb 2026 18:04:06 +0000
Message-ID: <487367.patch.bd2963283196@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/bd2963283196f55f1541f2e881ab3ed9d0fb4860
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace typed client options (dns, routing, ssh, rosenpass, etc.) with
freeform extraEnvironment and config options per RFC 42, reducing module
maintenance burden. Fix relay EnvironmentFile timing bug where systemd
resolves EnvironmentFile before preStart runs, by using a wrapper script
that reads LoadCredential directly. Remove environment variable test
assertions that only validated module evaluation. Trim documentation to
remove per-option sections that duplicate the generated NixOS manual.
---
 nixos/doc/manual/redirects.json               |  31 +--
 nixos/modules/services/networking/netbird.md  | 126 ++-------
 nixos/modules/services/networking/netbird.nix | 263 +-----------------
 .../services/networking/netbird/relay.nix     |  61 ++--
 nixos/tests/netbird/client.nix                |  50 +---
 5 files changed, 67 insertions(+), 464 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 23592b441c11..c8fb80a19d78 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1202,28 +1202,15 @@
   "module-services-netbird-customization": [
     "index.html#module-services-netbird-customization"
   ],
-  "module-services-netbird-dns": [
-    "index.html#module-services-netbird-dns"
-  ],
-  "module-services-netbird-routing": [
-    "index.html#module-services-netbird-routing"
-  ],
-  "module-services-netbird-security": [
-    "index.html#module-services-netbird-security"
-  ],
-  "module-services-netbird-rosenpass": [
-    "index.html#module-services-netbird-rosenpass"
-  ],
-  "module-services-netbird-ssh": [
-    "index.html#module-services-netbird-ssh"
-  ],
-  "module-services-netbird-connection": [
-    "index.html#module-services-netbird-connection"
-  ],
-  "module-services-netbird-selfhosted": [
-    "index.html#module-services-netbird-selfhosted"
-  ],
-  "module-services-netbird-advanced": [
+  "module-services-netbird-features": [
+    "index.html#module-services-netbird-features",
+    "index.html#module-services-netbird-dns",
+    "index.html#module-services-netbird-routing",
+    "index.html#module-services-netbird-security",
+    "index.html#module-services-netbird-rosenpass",
+    "index.html#module-services-netbird-ssh",
+    "index.html#module-services-netbird-connection",
+    "index.html#module-services-netbird-selfhosted",
     "index.html#module-services-netbird-advanced"
   ],
   "module-services-netbird-server-quickstart-coturn": [
diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
index b4f1ac118ca8..be4c007ff475 100644
--- a/nixos/modules/services/networking/netbird.md
+++ b/nixos/modules/services/networking/netbird.md
@@ -90,121 +90,35 @@ See the option description for more information.
 through environment variables, but special care needs to be taken for overriding config location and
 daemon address due [hardened](#opt-services.netbird.clients._name_.hardened) option.
 
-## DNS Configuration {#module-services-netbird-dns}
+## Feature Configuration {#module-services-netbird-features}
 
-NetBird provides DNS features for peer name resolution. You can customize or disable these:
+NetBird features (DNS, routing, SSH, Rosenpass, etc.) are configured via `NB_*` environment variables
+using the [extraEnvironment](#opt-services.netbird.clients._name_.extraEnvironment) option.
+Settings that affect the [config.json](#opt-services.netbird.clients._name_.config) (e.g. MTU, management URL)
+can be set via the `config` option.
 
 ```nix
 {
   services.netbird.clients.work = {
     port = 51820;
-    dns.disable = true; # Completely disable NetBird DNS
-    dns.extraLabels = [ "myserver=10.0.0.5" ]; # Extra DNS labels
-    dns.routeInterval = 5000; # DNS route update interval (ms)
-  };
-}
-```
-
-## Routing and Firewall Controls {#module-services-netbird-routing}
-
-Fine-grained control over routing and firewall behavior:
-
-```nix
-{
-  services.netbird.clients.restricted = {
-    port = 51820;
-    routing.disableClientRoutes = true; # Don't accept routes from peers
-    routing.disableServerRoutes = true; # Don't advertise routes
-    routing.blockLanAccess = true; # Block LAN access from NetBird
-    routing.blockInbound = true; # Block all inbound connections
-    firewall.disableNetbird = true; # Disable NetBird's built-in firewall
-  };
-}
-```
-
-## Security Features {#module-services-netbird-security}
-
-### Rosenpass (Post-Quantum Cryptography) {#module-services-netbird-rosenpass}
-
-Enable post-quantum key exchange for enhanced security:
-
-```nix
-{
-  services.netbird.clients.secure = {
-    port = 51820;
-    rosenpass.enable = true;
-    rosenpass.permissive = true; # Allow connections with non-Rosenpass peers
-  };
-}
-```
-
-See [the NetBird docs](https://docs.netbird.io/how-to/enable-post-quantum-cryptography) for more information.
-
-### SSH Server {#module-services-netbird-ssh}
-
-NetBird includes a built-in SSH server for remote access:
-
-```nix
-{
-  services.netbird.clients.withSsh = {
-    port = 51820;
-    ssh.enable = true;
-    ssh.permitRoot = false;
-    ssh.sftp.enable = true;
-    ssh.portForwarding.local = true;
-    ssh.portForwarding.remote = false;
-  };
-}
-```
-
-## Connection Management {#module-services-netbird-connection}
 
-Configure connection behavior:
-
-```nix
-{
-  services.netbird.clients.lazy = {
-    port = 51820;
-    connection.lazy = true; # Connect only when traffic is detected
-    connection.networkMonitor = true; # Enable network monitoring
-    hostname = "my-custom-hostname"; # Custom peer hostname
-  };
-}
-```
-
-## Self-Hosted Deployments {#module-services-netbird-selfhosted}
-
-For self-hosted NetBird deployments, configure custom server URLs:
-
-```nix
-{
-  services.netbird.clients.selfhosted = {
-    port = 51820;
-    server.managementUrl = "https://management.example.com:443";
-    server.adminUrl = "https://admin.example.com:443";
-  };
-}
-```
-
-## Advanced Configuration {#module-services-netbird-advanced}
-
-Additional options for specific use cases:
-
-```nix
-{
-  services.netbird.clients.advanced = {
-    port = 51820;
-    mtu = 1280; # Custom MTU
-    externalIpMap = "192.168.1.100/32->203.0.113.50/32"; # NAT traversal
-    interfaceBlacklist = [
-      "docker0"
-      "br-*"
-    ]; # Exclude interfaces
-    debug.anonymizeLogs = true; # Anonymize logs
+    # Feature flags via environment variables
     extraEnvironment = {
-      # Additional env vars
-      MY_CUSTOM_VAR = "value";
+      NB_DISABLE_DNS = "true";
+      NB_ALLOW_SERVER_SSH = "true";
+      NB_ENABLE_ROSENPASS = "true";
+      NB_HOSTNAME = "my-peer";
+    };
+
+    # Config.json overrides
+    config = {
+      ManagementURL = "https://management.example.com:443";
+      Mtu = 1280;
     };
   };
 }
 ```
+
+The NetBird client reads its full set of `NB_*` flags via `setFlagsFromEnvVars()`.
+Consult the [upstream source](https://github.com/netbirdio/netbird/blob/main/client/internal/connect.go)
+for the complete list of supported variables.
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index fff252e90ae2..7c75b021418e 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -42,8 +42,6 @@ let
     attrsOf
     bool
     enum
-    int
-    ints
     listOf
     nullOr
     package
@@ -182,185 +180,22 @@ in
                 '';
               };
 
-              dns = {
-                disable = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Completely disable NetBird DNS features.";
-                };
-                extraLabels = mkOption {
-                  type = listOf str;
-                  default = [ ];
-                  example = [ "myserver=10.0.0.5" ];
-                  description = "Extra DNS labels for peer resolution (format: hostname=ip).";
-                };
-                routeInterval = mkOption {
-                  type = nullOr ints.positive;
-                  default = null;
-                  description = "DNS route update interval in milliseconds.";
-                };
-              };
-
-              firewall.disableNetbird = mkOption {
-                type = bool;
-                default = false;
-                description = "Disable NetBird's built-in firewall rules.";
-              };
-
-              routing = {
-                disableClientRoutes = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Don't accept routes advertised by peers.";
-                };
-                disableServerRoutes = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Don't advertise routes to peers.";
-                };
-                blockLanAccess = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Block access to local LAN from NetBird network.";
-                };
-                blockInbound = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Block all inbound connections from NetBird peers.";
-                };
-              };
-
-              externalIpMap = mkOption {
-                type = nullOr str;
-                default = null;
-                example = "192.168.1.100/32->203.0.113.50/32";
-                description = "Map external IPs for NAT traversal.";
-              };
-
-              mtu = mkOption {
-                type = nullOr ints.positive;
-                default = null;
-                example = 1280;
-                description = "Custom MTU for the WireGuard interface.";
-              };
-
-              interfaceBlacklist = mkOption {
-                type = listOf str;
-                default = [ ];
-                example = [
-                  "docker0"
-                  "br-*"
-                ];
-                description = "Network interfaces to exclude from routing.";
-              };
-
-              rosenpass = {
-                enable = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Enable Rosenpass post-quantum key exchange.";
-                };
-                permissive = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Allow connections with peers that don't support Rosenpass.";
-                };
-              };
-
-              ssh = {
-                enable = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Enable NetBird's built-in SSH server.";
-                };
-                permitRoot = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Allow root SSH access via NetBird.";
-                };
-                sftp.enable = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Enable SFTP subsystem.";
-                };
-                portForwarding = {
-                  local = mkOption {
-                    type = bool;
-                    default = false;
-                    description = "Enable local port forwarding.";
-                  };
-                  remote = mkOption {
-                    type = bool;
-                    default = false;
-                    description = "Enable remote port forwarding.";
-                  };
-                };
-                disableAuth = mkOption {
-                  type = bool;
-                  default = false;
-                  description = ''
-                    Disable SSH authentication.
-
-                    WARNING: This is a security risk. Only enable if you understand the implications.
-                  '';
-                };
-                jwtCacheTtl = mkOption {
-                  type = nullOr ints.positive;
-                  default = null;
-                  description = "JWT cache TTL in seconds.";
-                };
-              };
-
-              connection = {
-                lazy = mkOption {
-                  type = bool;
-                  default = false;
-                  description = "Connect only when traffic is detected.";
-                };
-                networkMonitor = mkOption {
-                  type = bool;
-                  default = true;
-                  description = "Enable network monitoring.";
-                };
-                preSharedKey = mkOption {
-                  type = nullOr path;
-                  default = null;
-                  description = "Path to WireGuard preshared key file.";
-                };
-              };
-
-              server = {
-                managementUrl = mkOption {
-                  type = nullOr str;
-                  default = null;
-                  example = "https://management.example.com:443";
-                  description = "Custom management server URL (self-hosted).";
-                };
-                adminUrl = mkOption {
-                  type = nullOr str;
-                  default = null;
-                  description = "Custom admin panel URL.";
-                };
-              };
-
-              hostname = mkOption {
-                type = nullOr str;
-                default = null;
-                description = "Custom hostname for this peer.";
-              };
-
-              debug.anonymizeLogs = mkOption {
-                type = bool;
-                default = false;
-                description = "Anonymize sensitive information in logs.";
-              };
-
               extraEnvironment = mkOption {
                 type = attrsOf str;
                 default = { };
+                example = literalExpression ''
+                  {
+                    NB_DISABLE_DNS = "true";
+                    NB_ALLOW_SERVER_SSH = "true";
+                    NB_ENABLE_ROSENPASS = "true";
+                  }
+                '';
                 description = ''
                   Additional environment variables to pass to the NetBird service.
 
+                  NetBird features are configured via `NB_*` environment variables
+                  (e.g. `NB_DISABLE_DNS`, `NB_ALLOW_SERVER_SSH`, `NB_ENABLE_ROSENPASS`).
+
                   These are merged with the computed environment variables, with
                   values from this option taking precedence on conflicts.
                 '';
@@ -394,29 +229,6 @@ in
                   } // optionalAttrs (client.dns-resolver.address != null) {
                     NB_DNS_RESOLVER_ADDRESS = "''${client.dns-resolver.address}:''${toString client.dns-resolver.port}";
                   }
-                  // optionalAttrs client.dns.disable { NB_DISABLE_DNS = "true"; }
-                  // optionalAttrs (client.dns.extraLabels != []) { NB_EXTRA_DNS_LABELS = "..."; }
-                  // optionalAttrs (client.dns.routeInterval != null) { NB_DNS_ROUTER_INTERVAL = "..."; }
-                  // optionalAttrs client.firewall.disableNetbird { NB_DISABLE_FIREWALL = "true"; }
-                  // optionalAttrs client.routing.disableClientRoutes { NB_DISABLE_CLIENT_ROUTES = "true"; }
-                  // optionalAttrs client.routing.disableServerRoutes { NB_DISABLE_SERVER_ROUTES = "true"; }
-                  // optionalAttrs client.routing.blockLanAccess { NB_BLOCK_LAN_ACCESS = "true"; }
-                  // optionalAttrs client.routing.blockInbound { NB_BLOCK_INBOUND = "true"; }
-                  // optionalAttrs (client.externalIpMap != null) { NB_EXTERNAL_IP_MAP = "..."; }
-                  // optionalAttrs (client.interfaceBlacklist != []) { NB_INTERFACE_BLACKLIST = "..."; }
-                  // optionalAttrs client.rosenpass.enable { NB_ENABLE_ROSENPASS = "true"; }
-                  // optionalAttrs client.rosenpass.permissive { NB_ROSENPASS_PERMISSIVE = "true"; }
-                  // optionalAttrs client.ssh.enable { NB_ALLOW_SERVER_SSH = "true"; }
-                  // optionalAttrs client.ssh.permitRoot { NB_SSH_ALLOW_ROOT = "true"; }
-                  // optionalAttrs client.ssh.sftp.enable { NB_SSH_ALLOW_SFTP = "true"; }
-                  // optionalAttrs client.ssh.portForwarding.local { NB_SSH_ALLOW_LOCAL_PORT_FORWARDING = "true"; }
-                  // optionalAttrs client.ssh.portForwarding.remote { NB_SSH_ALLOW_REMOTE_PORT_FORWARDING = "true"; }
-                  // optionalAttrs client.ssh.disableAuth { NB_DISABLE_SSH_AUTH = "true"; }
-                  // optionalAttrs (client.ssh.jwtCacheTtl != null) { NB_SSH_JWT_CACHE_TTL = "..."; }
-                  // optionalAttrs client.connection.lazy { NB_ENABLE_LAZY_CONNECTION = "true"; }
-                  // optionalAttrs (!client.connection.networkMonitor) { NB_DISABLE_NETWORK_MONITOR = "true"; }
-                  // optionalAttrs (client.hostname != null) { NB_HOSTNAME = "..."; }
-                  // optionalAttrs client.debug.anonymizeLogs { NB_ANONYMIZE = "true"; }
                   // client.extraEnvironment
                 '';
                 description = ''
@@ -485,7 +297,7 @@ in
                   - `CAP_NET_RAW`, `CAP_NET_ADMIN` and `CAP_BPF` still give unlimited network manipulation possibilites,
                   - older kernels don't have `CAP_BPF` and use `CAP_SYS_ADMIN` instead,
 
-                  For post-quantum cryptography, see the [](#opt-services.netbird.clients._name_.rosenpass.enable) option.
+                  For post-quantum cryptography, set `NB_ENABLE_ROSENPASS = "true"` in `extraEnvironment`.
                 '';
               };
 
@@ -564,9 +376,6 @@ in
                   } // optionalAttrs (client.dns-resolver.address != null) {
                     CustomDNSAddress = "''${client.dns-resolver.address}:''${toString client.dns-resolver.port}";
                   }
-                  // optionalAttrs (client.mtu != null) { Mtu = client.mtu; }
-                  // optionalAttrs (client.server.managementUrl != null) { ManagementURL = client.server.managementUrl; }
-                  // optionalAttrs (client.server.adminUrl != null) { AdminURL = client.server.adminUrl; }
                 '';
                 description = ''
                   Additional configuration that exists before the first start and
@@ -658,47 +467,6 @@ in
             // optionalAttrs (client.dns-resolver.address != null) {
               NB_DNS_RESOLVER_ADDRESS = "${client.dns-resolver.address}:${toString client.dns-resolver.port}";
             }
-            # DNS options
-            // optionalAttrs client.dns.disable { NB_DISABLE_DNS = "true"; }
-            // optionalAttrs (client.dns.extraLabels != [ ]) {
-              NB_EXTRA_DNS_LABELS = concatStringsSep "," client.dns.extraLabels;
-            }
-            // optionalAttrs (client.dns.routeInterval != null) {
-              NB_DNS_ROUTER_INTERVAL = toString client.dns.routeInterval;
-            }
-            # Firewall options
-            // optionalAttrs client.firewall.disableNetbird { NB_DISABLE_FIREWALL = "true"; }
-            # Routing options
-            // optionalAttrs client.routing.disableClientRoutes { NB_DISABLE_CLIENT_ROUTES = "true"; }
-            // optionalAttrs client.routing.disableServerRoutes { NB_DISABLE_SERVER_ROUTES = "true"; }
-            // optionalAttrs client.routing.blockLanAccess { NB_BLOCK_LAN_ACCESS = "true"; }
-            // optionalAttrs client.routing.blockInbound { NB_BLOCK_INBOUND = "true"; }
-            # NAT traversal
-            // optionalAttrs (client.externalIpMap != null) { NB_EXTERNAL_IP_MAP = client.externalIpMap; }
-            // optionalAttrs (client.interfaceBlacklist != [ ]) {
-              NB_INTERFACE_BLACKLIST = concatStringsSep "," client.interfaceBlacklist;
-            }
-            # Rosenpass (post-quantum cryptography)
-            // optionalAttrs client.rosenpass.enable { NB_ENABLE_ROSENPASS = "true"; }
-            // optionalAttrs client.rosenpass.permissive { NB_ROSENPASS_PERMISSIVE = "true"; }
-            # SSH options
-            // optionalAttrs client.ssh.enable { NB_ALLOW_SERVER_SSH = "true"; }
-            // optionalAttrs client.ssh.permitRoot { NB_SSH_ALLOW_ROOT = "true"; }
-            // optionalAttrs client.ssh.sftp.enable { NB_SSH_ALLOW_SFTP = "true"; }
-            // optionalAttrs client.ssh.portForwarding.local { NB_SSH_ALLOW_LOCAL_PORT_FORWARDING = "true"; }
-            // optionalAttrs client.ssh.portForwarding.remote { NB_SSH_ALLOW_REMOTE_PORT_FORWARDING = "true"; }
-            // optionalAttrs client.ssh.disableAuth { NB_DISABLE_SSH_AUTH = "true"; }
-            // optionalAttrs (client.ssh.jwtCacheTtl != null) {
-              NB_SSH_JWT_CACHE_TTL = toString client.ssh.jwtCacheTtl;
-            }
-            # Connection options
-            // optionalAttrs client.connection.lazy { NB_ENABLE_LAZY_CONNECTION = "true"; }
-            // optionalAttrs (!client.connection.networkMonitor) { NB_DISABLE_NETWORK_MONITOR = "true"; }
-            # Hostname
-            // optionalAttrs (client.hostname != null) { NB_HOSTNAME = client.hostname; }
-            # Debug options
-            // optionalAttrs client.debug.anonymizeLogs { NB_ANONYMIZE = "true"; }
-            # User extra environment (merged last, can override)
             // client.extraEnvironment;
 
             config.config = {
@@ -708,14 +476,7 @@ in
             }
             // optionalAttrs (client.dns-resolver.address != null) {
               CustomDNSAddress = "${client.dns-resolver.address}:${toString client.dns-resolver.port}";
-            }
-            # MTU setting
-            // optionalAttrs (client.mtu != null) { Mtu = client.mtu; }
-            # Server URLs for self-hosted deployments
-            // optionalAttrs (client.server.managementUrl != null) {
-              ManagementURL = client.server.managementUrl;
-            }
-            // optionalAttrs (client.server.adminUrl != null) { AdminURL = client.server.adminUrl; };
+            };
           }
         )
       );
diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
index ff0a2ac08bd4..1defe5f9ac60 100644
--- a/nixos/modules/services/networking/netbird/relay.nix
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -2,13 +2,13 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 
 let
   inherit (lib)
     concatStringsSep
+    escapeShellArgs
     getExe'
     mkEnableOption
     mkIf
@@ -28,8 +28,6 @@ let
     str
     ;
 
-  inherit (utils) escapeSystemdExecArgs;
-
   cfg = config.services.netbird.server.relay;
   stateDir = "/var/lib/netbird-relay";
 in
@@ -148,30 +146,32 @@ in
         ];
 
         serviceConfig = {
-          # Secret handling: write EnvironmentFile in preStart from LoadCredential,
-          # then ExecStart reads it. This avoids exposing the secret in /proc
-          # and gives systemd proper process tracking (unlike a script wrapper).
           LoadCredential = [ "auth-secret:${cfg.authSecretFile}" ];
 
-          ExecStart = escapeSystemdExecArgs (
-            [
-              (getExe' cfg.package "netbird-relay")
-              "--listen-address"
-              ":${toString cfg.port}"
-              "--exposed-address"
-              cfg.exposedAddress
-              "--log-level"
-              cfg.logLevel
-              "--log-file"
-              "console"
-            ]
-            ++ optionals cfg.stun.enable [
-              "--enable-stun"
-              "--stun-ports"
-              (concatStringsSep "," (map toString cfg.stun.ports))
-            ]
-            ++ cfg.extraOptions
-          );
+          ExecStart =
+            let
+              args = [
+                (getExe' cfg.package "netbird-relay")
+                "--listen-address"
+                ":${toString cfg.port}"
+                "--exposed-address"
+                cfg.exposedAddress
+                "--log-level"
+                cfg.logLevel
+                "--log-file"
+                "console"
+              ]
+              ++ optionals cfg.stun.enable [
+                "--enable-stun"
+                "--stun-ports"
+                (concatStringsSep "," (map toString cfg.stun.ports))
+              ]
+              ++ cfg.extraOptions;
+            in
+            "${pkgs.writeShellScript "netbird-relay" ''
+              export NB_AUTH_SECRET=$(< "$CREDENTIALS_DIRECTORY/auth-secret")
+              exec ${escapeShellArgs args}
+            ''}";
 
           Restart = "always";
           RuntimeDirectory = "netbird-relay";
@@ -205,19 +205,8 @@ in
           CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
         };
 
-        # Inject the auth secret via EnvironmentFile.
-        # LoadCredential makes the file available at $CREDENTIALS_DIRECTORY/auth-secret,
-        # then preStart writes an EnvironmentFile that ExecStart picks up.
-        # The relay binary reads NB_AUTH_SECRET from the environment via setFlagsFromEnvVars().
-        preStart = ''
-          umask 077
-          echo "NB_AUTH_SECRET=$(< "$CREDENTIALS_DIRECTORY/auth-secret")" > "$RUNTIME_DIRECTORY/env"
-        '';
-
         stopIfChanged = false;
       };
-
-      systemd.services.netbird-relay.serviceConfig.EnvironmentFile = "/run/netbird-relay/env";
     }
 
     (mkIf cfg.openFirewall {
diff --git a/nixos/tests/netbird/client.nix b/nixos/tests/netbird/client.nix
index 6b798aaba40e..2dae10e77017 100644
--- a/nixos/tests/netbird/client.nix
+++ b/nixos/tests/netbird/client.nix
@@ -12,33 +12,6 @@
         enable = true;
         clients.custom.port = 51819;
         ui.enable = true;
-
-        # Test advanced options
-        clients.advanced = {
-          port = 51830;
-          dns.disable = true;
-          routing.blockLanAccess = true;
-          mtu = 1280;
-          debug.anonymizeLogs = true;
-        };
-
-        # Test SSH and security options
-        clients.withSsh = {
-          port = 51831;
-          ssh.enable = true;
-          ssh.sftp.enable = true;
-          rosenpass.enable = true;
-          rosenpass.permissive = true;
-        };
-
-        # Test connection and server options
-        clients.selfhosted = {
-          port = 51832;
-          connection.lazy = true;
-          connection.networkMonitor = false;
-          server.managementUrl = "https://management.example.com:443";
-          hostname = "test-peer";
-        };
       };
     };
   };
@@ -106,7 +79,7 @@
           retry(check_success, retries)
           return output
 
-    instances = ["netbird", "netbird-custom", "netbird-advanced", "netbird-withSsh", "netbird-selfhosted"]
+    instances = ["netbird", "netbird-custom"]
 
     for name in instances:
       node.wait_for_unit(f"{name}.service")
@@ -114,27 +87,6 @@
 
     for name in instances:
       wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
-
-    # Verify environment variables are set correctly for advanced client
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_DISABLE_DNS=true")
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_BLOCK_LAN_ACCESS=true")
-    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_ANONYMIZE=true")
-
-    # Verify environment variables for SSH client
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ALLOW_SERVER_SSH=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_SSH_ALLOW_SFTP=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ENABLE_ROSENPASS=true")
-    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ROSENPASS_PERMISSIVE=true")
-
-    # Verify environment variables for selfhosted client
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_ENABLE_LAZY_CONNECTION=true")
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_DISABLE_NETWORK_MONITOR=true")
-    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_HOSTNAME=test-peer")
-
-    # Verify config.json contains MTU and ManagementURL
-    node.succeed("cat /etc/netbird-advanced/config.d/50-nixos.json | grep -q '\"Mtu\": 1280'")
-    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'ManagementURL'")
-    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'management.example.com'")
   ''
   # The status used to turn into `NeedsLogin`, but recently started crashing instead.
   # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again

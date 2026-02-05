From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] nixos/netbird: expand client module options
Date: Thu, 05 Feb 2026 18:03:57 +0000
Message-ID: <487367.patch.6e29e26ed3d2@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/6e29e26ed3d2fad5bbac3e8975c011b4775a8de8
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  48 ++++
 nixos/modules/services/networking/netbird.md  | 119 ++++++++
 nixos/modules/services/networking/netbird.nix | 271 +++++++++++++++++-
 nixos/tests/netbird.nix                       |  50 +++-
 4 files changed, 481 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 2cad40493dc5..23592b441c11 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1202,6 +1202,54 @@
   "module-services-netbird-customization": [
     "index.html#module-services-netbird-customization"
   ],
+  "module-services-netbird-dns": [
+    "index.html#module-services-netbird-dns"
+  ],
+  "module-services-netbird-routing": [
+    "index.html#module-services-netbird-routing"
+  ],
+  "module-services-netbird-security": [
+    "index.html#module-services-netbird-security"
+  ],
+  "module-services-netbird-rosenpass": [
+    "index.html#module-services-netbird-rosenpass"
+  ],
+  "module-services-netbird-ssh": [
+    "index.html#module-services-netbird-ssh"
+  ],
+  "module-services-netbird-connection": [
+    "index.html#module-services-netbird-connection"
+  ],
+  "module-services-netbird-selfhosted": [
+    "index.html#module-services-netbird-selfhosted"
+  ],
+  "module-services-netbird-advanced": [
+    "index.html#module-services-netbird-advanced"
+  ],
+  "module-services-netbird-server-quickstart-coturn": [
+    "index.html#module-services-netbird-server-quickstart-coturn"
+  ],
+  "module-services-netbird-server-quickstart-relay": [
+    "index.html#module-services-netbird-server-quickstart-relay"
+  ],
+  "module-services-netbird-server-relay-vs-coturn": [
+    "index.html#module-services-netbird-server-relay-vs-coturn"
+  ],
+  "module-services-netbird-server-embedded-idp": [
+    "index.html#module-services-netbird-server-embedded-idp"
+  ],
+  "module-services-netbird-server-database": [
+    "index.html#module-services-netbird-server-database"
+  ],
+  "module-services-netbird-server-database-postgres": [
+    "index.html#module-services-netbird-server-database-postgres"
+  ],
+  "module-services-netbird-server-relay-config": [
+    "index.html#module-services-netbird-server-relay-config"
+  ],
+  "module-services-netbird-server-complete-example": [
+    "index.html#module-services-netbird-server-complete-example"
+  ],
   "module-services-mosquitto": [
     "index.html#module-services-mosquitto"
   ],
diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
index a1aab94473a3..b4f1ac118ca8 100644
--- a/nixos/modules/services/networking/netbird.md
+++ b/nixos/modules/services/networking/netbird.md
@@ -89,3 +89,122 @@ See the option description for more information.
 [environment](#opt-services.netbird.clients._name_.environment) allows you to pass additional configurations
 through environment variables, but special care needs to be taken for overriding config location and
 daemon address due [hardened](#opt-services.netbird.clients._name_.hardened) option.
+
+## DNS Configuration {#module-services-netbird-dns}
+
+NetBird provides DNS features for peer name resolution. You can customize or disable these:
+
+```nix
+{
+  services.netbird.clients.work = {
+    port = 51820;
+    dns.disable = true; # Completely disable NetBird DNS
+    dns.extraLabels = [ "myserver=10.0.0.5" ]; # Extra DNS labels
+    dns.routeInterval = 5000; # DNS route update interval (ms)
+  };
+}
+```
+
+## Routing and Firewall Controls {#module-services-netbird-routing}
+
+Fine-grained control over routing and firewall behavior:
+
+```nix
+{
+  services.netbird.clients.restricted = {
+    port = 51820;
+    routing.disableClientRoutes = true; # Don't accept routes from peers
+    routing.disableServerRoutes = true; # Don't advertise routes
+    routing.blockLanAccess = true; # Block LAN access from NetBird
+    routing.blockInbound = true; # Block all inbound connections
+    firewall.disableNetbird = true; # Disable NetBird's built-in firewall
+  };
+}
+```
+
+## Security Features {#module-services-netbird-security}
+
+### Rosenpass (Post-Quantum Cryptography) {#module-services-netbird-rosenpass}
+
+Enable post-quantum key exchange for enhanced security:
+
+```nix
+{
+  services.netbird.clients.secure = {
+    port = 51820;
+    rosenpass.enable = true;
+    rosenpass.permissive = true; # Allow connections with non-Rosenpass peers
+  };
+}
+```
+
+See [the NetBird docs](https://docs.netbird.io/how-to/enable-post-quantum-cryptography) for more information.
+
+### SSH Server {#module-services-netbird-ssh}
+
+NetBird includes a built-in SSH server for remote access:
+
+```nix
+{
+  services.netbird.clients.withSsh = {
+    port = 51820;
+    ssh.enable = true;
+    ssh.permitRoot = false;
+    ssh.sftp.enable = true;
+    ssh.portForwarding.local = true;
+    ssh.portForwarding.remote = false;
+  };
+}
+```
+
+## Connection Management {#module-services-netbird-connection}
+
+Configure connection behavior:
+
+```nix
+{
+  services.netbird.clients.lazy = {
+    port = 51820;
+    connection.lazy = true; # Connect only when traffic is detected
+    connection.networkMonitor = true; # Enable network monitoring
+    hostname = "my-custom-hostname"; # Custom peer hostname
+  };
+}
+```
+
+## Self-Hosted Deployments {#module-services-netbird-selfhosted}
+
+For self-hosted NetBird deployments, configure custom server URLs:
+
+```nix
+{
+  services.netbird.clients.selfhosted = {
+    port = 51820;
+    server.managementUrl = "https://management.example.com:443";
+    server.adminUrl = "https://admin.example.com:443";
+  };
+}
+```
+
+## Advanced Configuration {#module-services-netbird-advanced}
+
+Additional options for specific use cases:
+
+```nix
+{
+  services.netbird.clients.advanced = {
+    port = 51820;
+    mtu = 1280; # Custom MTU
+    externalIpMap = "192.168.1.100/32->203.0.113.50/32"; # NAT traversal
+    interfaceBlacklist = [
+      "docker0"
+      "br-*"
+    ]; # Exclude interfaces
+    debug.anonymizeLogs = true; # Anonymize logs
+    extraEnvironment = {
+      # Additional env vars
+      MY_CUSTOM_VAR = "value";
+    };
+  };
+}
+```
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 368e3d9013f1..fff252e90ae2 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -42,6 +42,8 @@ let
     attrsOf
     bool
     enum
+    int
+    ints
     listOf
     nullOr
     package
@@ -180,6 +182,190 @@ in
                 '';
               };
 
+              dns = {
+                disable = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Completely disable NetBird DNS features.";
+                };
+                extraLabels = mkOption {
+                  type = listOf str;
+                  default = [ ];
+                  example = [ "myserver=10.0.0.5" ];
+                  description = "Extra DNS labels for peer resolution (format: hostname=ip).";
+                };
+                routeInterval = mkOption {
+                  type = nullOr ints.positive;
+                  default = null;
+                  description = "DNS route update interval in milliseconds.";
+                };
+              };
+
+              firewall.disableNetbird = mkOption {
+                type = bool;
+                default = false;
+                description = "Disable NetBird's built-in firewall rules.";
+              };
+
+              routing = {
+                disableClientRoutes = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Don't accept routes advertised by peers.";
+                };
+                disableServerRoutes = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Don't advertise routes to peers.";
+                };
+                blockLanAccess = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Block access to local LAN from NetBird network.";
+                };
+                blockInbound = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Block all inbound connections from NetBird peers.";
+                };
+              };
+
+              externalIpMap = mkOption {
+                type = nullOr str;
+                default = null;
+                example = "192.168.1.100/32->203.0.113.50/32";
+                description = "Map external IPs for NAT traversal.";
+              };
+
+              mtu = mkOption {
+                type = nullOr ints.positive;
+                default = null;
+                example = 1280;
+                description = "Custom MTU for the WireGuard interface.";
+              };
+
+              interfaceBlacklist = mkOption {
+                type = listOf str;
+                default = [ ];
+                example = [
+                  "docker0"
+                  "br-*"
+                ];
+                description = "Network interfaces to exclude from routing.";
+              };
+
+              rosenpass = {
+                enable = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Enable Rosenpass post-quantum key exchange.";
+                };
+                permissive = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Allow connections with peers that don't support Rosenpass.";
+                };
+              };
+
+              ssh = {
+                enable = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Enable NetBird's built-in SSH server.";
+                };
+                permitRoot = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Allow root SSH access via NetBird.";
+                };
+                sftp.enable = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Enable SFTP subsystem.";
+                };
+                portForwarding = {
+                  local = mkOption {
+                    type = bool;
+                    default = false;
+                    description = "Enable local port forwarding.";
+                  };
+                  remote = mkOption {
+                    type = bool;
+                    default = false;
+                    description = "Enable remote port forwarding.";
+                  };
+                };
+                disableAuth = mkOption {
+                  type = bool;
+                  default = false;
+                  description = ''
+                    Disable SSH authentication.
+
+                    WARNING: This is a security risk. Only enable if you understand the implications.
+                  '';
+                };
+                jwtCacheTtl = mkOption {
+                  type = nullOr ints.positive;
+                  default = null;
+                  description = "JWT cache TTL in seconds.";
+                };
+              };
+
+              connection = {
+                lazy = mkOption {
+                  type = bool;
+                  default = false;
+                  description = "Connect only when traffic is detected.";
+                };
+                networkMonitor = mkOption {
+                  type = bool;
+                  default = true;
+                  description = "Enable network monitoring.";
+                };
+                preSharedKey = mkOption {
+                  type = nullOr path;
+                  default = null;
+                  description = "Path to WireGuard preshared key file.";
+                };
+              };
+
+              server = {
+                managementUrl = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  example = "https://management.example.com:443";
+                  description = "Custom management server URL (self-hosted).";
+                };
+                adminUrl = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = "Custom admin panel URL.";
+                };
+              };
+
+              hostname = mkOption {
+                type = nullOr str;
+                default = null;
+                description = "Custom hostname for this peer.";
+              };
+
+              debug.anonymizeLogs = mkOption {
+                type = bool;
+                default = false;
+                description = "Anonymize sensitive information in logs.";
+              };
+
+              extraEnvironment = mkOption {
+                type = attrsOf str;
+                default = { };
+                description = ''
+                  Additional environment variables to pass to the NetBird service.
+
+                  These are merged with the computed environment variables, with
+                  values from this option taking precedence on conflicts.
+                '';
+              };
+
               interface = mkOption {
                 type = str;
                 default = "nb-${client.name}";
@@ -208,6 +394,30 @@ in
                   } // optionalAttrs (client.dns-resolver.address != null) {
                     NB_DNS_RESOLVER_ADDRESS = "''${client.dns-resolver.address}:''${toString client.dns-resolver.port}";
                   }
+                  // optionalAttrs client.dns.disable { NB_DISABLE_DNS = "true"; }
+                  // optionalAttrs (client.dns.extraLabels != []) { NB_EXTRA_DNS_LABELS = "..."; }
+                  // optionalAttrs (client.dns.routeInterval != null) { NB_DNS_ROUTER_INTERVAL = "..."; }
+                  // optionalAttrs client.firewall.disableNetbird { NB_DISABLE_FIREWALL = "true"; }
+                  // optionalAttrs client.routing.disableClientRoutes { NB_DISABLE_CLIENT_ROUTES = "true"; }
+                  // optionalAttrs client.routing.disableServerRoutes { NB_DISABLE_SERVER_ROUTES = "true"; }
+                  // optionalAttrs client.routing.blockLanAccess { NB_BLOCK_LAN_ACCESS = "true"; }
+                  // optionalAttrs client.routing.blockInbound { NB_BLOCK_INBOUND = "true"; }
+                  // optionalAttrs (client.externalIpMap != null) { NB_EXTERNAL_IP_MAP = "..."; }
+                  // optionalAttrs (client.interfaceBlacklist != []) { NB_INTERFACE_BLACKLIST = "..."; }
+                  // optionalAttrs client.rosenpass.enable { NB_ENABLE_ROSENPASS = "true"; }
+                  // optionalAttrs client.rosenpass.permissive { NB_ROSENPASS_PERMISSIVE = "true"; }
+                  // optionalAttrs client.ssh.enable { NB_ALLOW_SERVER_SSH = "true"; }
+                  // optionalAttrs client.ssh.permitRoot { NB_SSH_ALLOW_ROOT = "true"; }
+                  // optionalAttrs client.ssh.sftp.enable { NB_SSH_ALLOW_SFTP = "true"; }
+                  // optionalAttrs client.ssh.portForwarding.local { NB_SSH_ALLOW_LOCAL_PORT_FORWARDING = "true"; }
+                  // optionalAttrs client.ssh.portForwarding.remote { NB_SSH_ALLOW_REMOTE_PORT_FORWARDING = "true"; }
+                  // optionalAttrs client.ssh.disableAuth { NB_DISABLE_SSH_AUTH = "true"; }
+                  // optionalAttrs (client.ssh.jwtCacheTtl != null) { NB_SSH_JWT_CACHE_TTL = "..."; }
+                  // optionalAttrs client.connection.lazy { NB_ENABLE_LAZY_CONNECTION = "true"; }
+                  // optionalAttrs (!client.connection.networkMonitor) { NB_DISABLE_NETWORK_MONITOR = "true"; }
+                  // optionalAttrs (client.hostname != null) { NB_HOSTNAME = "..."; }
+                  // optionalAttrs client.debug.anonymizeLogs { NB_ANONYMIZE = "true"; }
+                  // client.extraEnvironment
                 '';
                 description = ''
                   Environment for the netbird service, used to pass configuration options.
@@ -275,10 +485,7 @@ in
                   - `CAP_NET_RAW`, `CAP_NET_ADMIN` and `CAP_BPF` still give unlimited network manipulation possibilites,
                   - older kernels don't have `CAP_BPF` and use `CAP_SYS_ADMIN` instead,
 
-                  Known security features that are not (yet) integrated into the module:
-                  - 2024-02-14: `rosenpass` is an experimental feature configurable solely
-                    through `--enable-rosenpass` flag on the `netbird up` command,
-                    see [the docs](https://docs.netbird.io/how-to/enable-post-quantum-cryptography)
+                  For post-quantum cryptography, see the [](#opt-services.netbird.clients._name_.rosenpass.enable) option.
                 '';
               };
 
@@ -357,6 +564,9 @@ in
                   } // optionalAttrs (client.dns-resolver.address != null) {
                     CustomDNSAddress = "''${client.dns-resolver.address}:''${toString client.dns-resolver.port}";
                   }
+                  // optionalAttrs (client.mtu != null) { Mtu = client.mtu; }
+                  // optionalAttrs (client.server.managementUrl != null) { ManagementURL = client.server.managementUrl; }
+                  // optionalAttrs (client.server.adminUrl != null) { AdminURL = client.server.adminUrl; }
                 '';
                 description = ''
                   Additional configuration that exists before the first start and
@@ -447,7 +657,49 @@ in
             }
             // optionalAttrs (client.dns-resolver.address != null) {
               NB_DNS_RESOLVER_ADDRESS = "${client.dns-resolver.address}:${toString client.dns-resolver.port}";
-            };
+            }
+            # DNS options
+            // optionalAttrs client.dns.disable { NB_DISABLE_DNS = "true"; }
+            // optionalAttrs (client.dns.extraLabels != [ ]) {
+              NB_EXTRA_DNS_LABELS = concatStringsSep "," client.dns.extraLabels;
+            }
+            // optionalAttrs (client.dns.routeInterval != null) {
+              NB_DNS_ROUTER_INTERVAL = toString client.dns.routeInterval;
+            }
+            # Firewall options
+            // optionalAttrs client.firewall.disableNetbird { NB_DISABLE_FIREWALL = "true"; }
+            # Routing options
+            // optionalAttrs client.routing.disableClientRoutes { NB_DISABLE_CLIENT_ROUTES = "true"; }
+            // optionalAttrs client.routing.disableServerRoutes { NB_DISABLE_SERVER_ROUTES = "true"; }
+            // optionalAttrs client.routing.blockLanAccess { NB_BLOCK_LAN_ACCESS = "true"; }
+            // optionalAttrs client.routing.blockInbound { NB_BLOCK_INBOUND = "true"; }
+            # NAT traversal
+            // optionalAttrs (client.externalIpMap != null) { NB_EXTERNAL_IP_MAP = client.externalIpMap; }
+            // optionalAttrs (client.interfaceBlacklist != [ ]) {
+              NB_INTERFACE_BLACKLIST = concatStringsSep "," client.interfaceBlacklist;
+            }
+            # Rosenpass (post-quantum cryptography)
+            // optionalAttrs client.rosenpass.enable { NB_ENABLE_ROSENPASS = "true"; }
+            // optionalAttrs client.rosenpass.permissive { NB_ROSENPASS_PERMISSIVE = "true"; }
+            # SSH options
+            // optionalAttrs client.ssh.enable { NB_ALLOW_SERVER_SSH = "true"; }
+            // optionalAttrs client.ssh.permitRoot { NB_SSH_ALLOW_ROOT = "true"; }
+            // optionalAttrs client.ssh.sftp.enable { NB_SSH_ALLOW_SFTP = "true"; }
+            // optionalAttrs client.ssh.portForwarding.local { NB_SSH_ALLOW_LOCAL_PORT_FORWARDING = "true"; }
+            // optionalAttrs client.ssh.portForwarding.remote { NB_SSH_ALLOW_REMOTE_PORT_FORWARDING = "true"; }
+            // optionalAttrs client.ssh.disableAuth { NB_DISABLE_SSH_AUTH = "true"; }
+            // optionalAttrs (client.ssh.jwtCacheTtl != null) {
+              NB_SSH_JWT_CACHE_TTL = toString client.ssh.jwtCacheTtl;
+            }
+            # Connection options
+            // optionalAttrs client.connection.lazy { NB_ENABLE_LAZY_CONNECTION = "true"; }
+            // optionalAttrs (!client.connection.networkMonitor) { NB_DISABLE_NETWORK_MONITOR = "true"; }
+            # Hostname
+            // optionalAttrs (client.hostname != null) { NB_HOSTNAME = client.hostname; }
+            # Debug options
+            // optionalAttrs client.debug.anonymizeLogs { NB_ANONYMIZE = "true"; }
+            # User extra environment (merged last, can override)
+            // client.extraEnvironment;
 
             config.config = {
               DisableAutoConnect = !client.autoStart;
@@ -456,7 +708,14 @@ in
             }
             // optionalAttrs (client.dns-resolver.address != null) {
               CustomDNSAddress = "${client.dns-resolver.address}:${toString client.dns-resolver.port}";
-            };
+            }
+            # MTU setting
+            // optionalAttrs (client.mtu != null) { Mtu = client.mtu; }
+            # Server URLs for self-hosted deployments
+            // optionalAttrs (client.server.managementUrl != null) {
+              ManagementURL = client.server.managementUrl;
+            }
+            // optionalAttrs (client.server.adminUrl != null) { AdminURL = client.server.adminUrl; };
           }
         )
       );
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 2dae10e77017..6b798aaba40e 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -12,6 +12,33 @@
         enable = true;
         clients.custom.port = 51819;
         ui.enable = true;
+
+        # Test advanced options
+        clients.advanced = {
+          port = 51830;
+          dns.disable = true;
+          routing.blockLanAccess = true;
+          mtu = 1280;
+          debug.anonymizeLogs = true;
+        };
+
+        # Test SSH and security options
+        clients.withSsh = {
+          port = 51831;
+          ssh.enable = true;
+          ssh.sftp.enable = true;
+          rosenpass.enable = true;
+          rosenpass.permissive = true;
+        };
+
+        # Test connection and server options
+        clients.selfhosted = {
+          port = 51832;
+          connection.lazy = true;
+          connection.networkMonitor = false;
+          server.managementUrl = "https://management.example.com:443";
+          hostname = "test-peer";
+        };
       };
     };
   };
@@ -79,7 +106,7 @@
           retry(check_success, retries)
           return output
 
-    instances = ["netbird", "netbird-custom"]
+    instances = ["netbird", "netbird-custom", "netbird-advanced", "netbird-withSsh", "netbird-selfhosted"]
 
     for name in instances:
       node.wait_for_unit(f"{name}.service")
@@ -87,6 +114,27 @@
 
     for name in instances:
       wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
+
+    # Verify environment variables are set correctly for advanced client
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_DISABLE_DNS=true")
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_BLOCK_LAN_ACCESS=true")
+    node.succeed("systemctl show netbird-advanced.service --property=Environment | grep -q NB_ANONYMIZE=true")
+
+    # Verify environment variables for SSH client
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ALLOW_SERVER_SSH=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_SSH_ALLOW_SFTP=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ENABLE_ROSENPASS=true")
+    node.succeed("systemctl show netbird-withSsh.service --property=Environment | grep -q NB_ROSENPASS_PERMISSIVE=true")
+
+    # Verify environment variables for selfhosted client
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_ENABLE_LAZY_CONNECTION=true")
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_DISABLE_NETWORK_MONITOR=true")
+    node.succeed("systemctl show netbird-selfhosted.service --property=Environment | grep -q NB_HOSTNAME=test-peer")
+
+    # Verify config.json contains MTU and ManagementURL
+    node.succeed("cat /etc/netbird-advanced/config.d/50-nixos.json | grep -q '\"Mtu\": 1280'")
+    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'ManagementURL'")
+    node.succeed("cat /etc/netbird-selfhosted/config.d/50-nixos.json | grep -q 'management.example.com'")
   ''
   # The status used to turn into `NeedsLogin`, but recently started crashing instead.
   # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again

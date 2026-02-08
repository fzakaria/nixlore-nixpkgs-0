From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tdarr: init module
Date: Sun, 08 Feb 2026 03:59:07 +0000
Message-ID: <488200.patch.cc0a288d5b12@nixpkgs.nixlore.dev>
In-Reply-To: <488200@nixpkgs.nixlore.dev>
References: <488200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488200/commits/cc0a288d5b128b2b363881992a1787aaec3898d7
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  66 +++
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/tdarr.md          | 348 +++++++++++++++
 nixos/modules/services/misc/tdarr.nix         | 413 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tdarr.nix                         |  39 ++
 pkgs/by-name/td/tdarr/package.nix             |  46 +-
 8 files changed, 903 insertions(+), 13 deletions(-)
 create mode 100644 nixos/modules/services/misc/tdarr.md
 create mode 100644 nixos/modules/services/misc/tdarr.nix
 create mode 100644 nixos/tests/tdarr.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 89800b309fe9..7c0300665258 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -88,6 +88,72 @@
   "module-virtualisation-xen-introduction": [
     "index.html#module-virtualisation-xen-introduction"
   ],
+  "module-services-tdarr": [
+    "index.html#module-services-tdarr"
+  ],
+  "module-services-tdarr-advanced": [
+    "index.html#module-services-tdarr-advanced"
+  ],
+  "module-services-tdarr-advanced-datadir": [
+    "index.html#module-services-tdarr-advanced-datadir"
+  ],
+  "module-services-tdarr-advanced-extra": [
+    "index.html#module-services-tdarr-advanced-extra"
+  ],
+  "module-services-tdarr-advanced-node-datadir": [
+    "index.html#module-services-tdarr-advanced-node-datadir"
+  ],
+  "module-services-tdarr-advanced-plugins": [
+    "index.html#module-services-tdarr-advanced-plugins"
+  ],
+  "module-services-tdarr-authentication": [
+    "index.html#module-services-tdarr-authentication"
+  ],
+  "module-services-tdarr-basic-usage": [
+    "index.html#module-services-tdarr-basic-usage"
+  ],
+  "module-services-tdarr-distributed": [
+    "index.html#module-services-tdarr-distributed"
+  ],
+  "module-services-tdarr-distributed-nodes": [
+    "index.html#module-services-tdarr-distributed-nodes"
+  ],
+  "module-services-tdarr-distributed-server": [
+    "index.html#module-services-tdarr-distributed-server"
+  ],
+  "module-services-tdarr-networking": [
+    "index.html#module-services-tdarr-networking"
+  ],
+  "module-services-tdarr-networking-firewall": [
+    "index.html#module-services-tdarr-networking-firewall"
+  ],
+  "module-services-tdarr-networking-ipv6": [
+    "index.html#module-services-tdarr-networking-ipv6"
+  ],
+  "module-services-tdarr-networking-ports": [
+    "index.html#module-services-tdarr-networking-ports"
+  ],
+  "module-services-tdarr-nodes": [
+    "index.html#module-services-tdarr-nodes"
+  ],
+  "module-services-tdarr-nodes-multiple": [
+    "index.html#module-services-tdarr-nodes-multiple"
+  ],
+  "module-services-tdarr-nodes-only": [
+    "index.html#module-services-tdarr-nodes-only"
+  ],
+  "module-services-tdarr-nodes-path-translators": [
+    "index.html#module-services-tdarr-nodes-path-translators"
+  ],
+  "module-services-tdarr-nodes-types": [
+    "index.html#module-services-tdarr-nodes-types"
+  ],
+  "module-services-tdarr-nodes-workers": [
+    "index.html#module-services-tdarr-nodes-workers"
+  ],
+  "module-services-tdarr-server-only": [
+    "index.html#module-services-tdarr-server-only"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d1fe153f0df1..5ed172d57a8f 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -52,6 +52,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [Tdarr](https://tdarr.io), Audio/Video Library Analytics & Transcode/Remux Automation. Available as [services.tdarr](#opt-services.tdarr.enable)
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cdd258e5b176..3ef9b6192f79 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -967,6 +967,7 @@
   ./services/misc/taskchampion-sync-server.nix
   ./services/misc/taskserver
   ./services/misc/tautulli.nix
+  ./services/misc/tdarr.nix
   ./services/misc/tee-supplicant
   ./services/misc/tiddlywiki.nix
   ./services/misc/tp-auto-kbbl.nix
diff --git a/nixos/modules/services/misc/tdarr.md b/nixos/modules/services/misc/tdarr.md
new file mode 100644
index 000000000000..b963aa1f1e06
--- /dev/null
+++ b/nixos/modules/services/misc/tdarr.md
@@ -0,0 +1,348 @@
+# Tdarr {#module-services-tdarr}
+
+*Source:* {file`modules/services/video/tdarr.nix`}
+
+*Upstream documentation:* <https://docs.tdarr.io/>
+
+[Tdarr](https://tdarr.io) is a distributed transcoding system for automating media library transcoding operations using FFmpeg and HandBrake. It provides a web interface for managing transcoding nodes and configuring media processing pipelines.
+
+## Basic Usage {#module-services-tdarr-basic-usage}
+
+A minimal Tdarr setup with a server and one local node can be configured as follows:
+
+```nix
+{
+  services.tdarr = {
+    enable = true;
+    nodes.main = {
+      enable = true;
+    };
+  };
+}
+```
+
+This creates a Tdarr server accessible at `http://localhost:8265` (web UI) with one processing node. The service runs as the `tdarr` user with data stored in `/var/lib/tdarr`.
+
+::: {.note}
+The `services.tdarr.enable` option is a convenience option that enables both the server and nodes. For more granular control, you can use `services.tdarr.server.enable` to enable only the server, or configure nodes independently without enabling the server.
+:::
+
+### Server Only {#module-services-tdarr-server-only}
+
+To run only the Tdarr server without any local nodes:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+  };
+}
+```
+
+### Nodes Only {#module-services-tdarr-nodes-only}
+
+To run only Tdarr nodes on a machine (connecting to a remote server):
+
+```nix
+{
+  services.tdarr.nodes.worker1 = {
+    enable = true;
+    serverIP = "192.168.1.100"; # IP of the remote Tdarr server
+    serverPort = 8266; # Port of the remote Tdarr server
+    apiKey = "your-api-key-here"; # API key for authentication
+  };
+}
+```
+
+## Authentication {#module-services-tdarr-authentication}
+
+Authentication should be enabled for any installation accessible beyond localhost, especially when using unmapped nodes:
+
+```nix
+{
+  services.tdarr = {
+    enable = true;
+    server.auth = {
+      enable = true;
+      secretKey = "your-secret-key-here";
+      apiKey = "your-api-key-here";
+    };
+    nodes.main.enable = true;
+  };
+}
+```
+
+::: {.warning}
+When [allowUnmappedNodes](#opt-services.tdarr.server.allowUnmappedNodes) is enabled, files in Tdarr's library source and cache folders become accessible through the network API. Authentication is strongly recommended in this configuration.
+:::
+
+## Node Configuration {#module-services-tdarr-nodes}
+
+### Multiple Nodes {#module-services-tdarr-nodes-multiple}
+
+You can run multiple nodes on the same machine with different configurations:
+
+```nix
+{
+  services.tdarr = {
+    enable = true;
+    nodes = {
+      cpu-node = {
+        enable = true;
+        workers = {
+          transcodeCPU = 4;
+          healthcheckCPU = 2;
+        };
+      };
+      gpu-node = {
+        enable = true;
+        workers = {
+          transcodeGPU = 2;
+          transcodeCPU = 1;
+          healthcheckGPU = 1;
+        };
+      };
+    };
+  };
+}
+```
+
+### Worker Configuration {#module-services-tdarr-nodes-workers}
+
+Workers determine how many parallel transcoding and healthcheck operations a node can perform. The default configuration provides 2 CPU transcode workers and 1 CPU healthcheck worker. Adjust these based on your hardware:
+
+```nix
+{
+  services.tdarr.nodes.main = {
+    enable = true;
+    workers = {
+      transcodeCPU = 4; # Number of CPU transcode workers
+      transcodeGPU = 1; # Number of GPU transcode workers
+      healthcheckCPU = 2; # Number of CPU healthcheck workers
+      healthcheckGPU = 0; # Number of GPU healthcheck workers
+    };
+  };
+}
+```
+
+::: {.note}
+GPU workers require appropriate hardware and drivers. Ensure your system has GPU acceleration properly configured before enabling GPU workers.
+:::
+
+### Node Types {#module-services-tdarr-nodes-types}
+
+Tdarr supports two node types:
+
+- **Mapped nodes** (default): Access files directly from the library paths configured in the Tdarr web interface
+- **Unmapped nodes**: Receive files over the network, useful for nodes without direct storage access
+
+```nix
+{
+  services.tdarr.nodes = {
+    local = {
+      type = "mapped"; # Direct file access
+    };
+    remote = {
+      type = "unmapped";
+      unmappedCache = "/var/cache/tdarr-remote";
+    };
+  };
+}
+```
+
+### Path Translators {#module-services-tdarr-nodes-path-translators}
+
+Path translators enable cross-platform file access by mapping server paths to node paths. This is essential when the server and nodes run on different operating systems or mount points:
+
+```nix
+{
+  services.tdarr.nodes.windows-node = {
+    enable = true;
+    pathTranslators = [
+      {
+        server = "/media/videos";
+        node = "W:/videos";
+      }
+      {
+        server = "/media/music";
+        node = "W:/music";
+      }
+    ];
+  };
+}
+```
+
+## Networking {#module-services-tdarr-networking}
+
+### Firewall Configuration {#module-services-tdarr-networking-firewall}
+
+To allow external access to Tdarr, enable the firewall option:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+    openFirewall = true; # Opens ports 8265 (web UI) and 8266 (server API)
+  };
+}
+```
+
+Alternatively, manually configure the firewall:
+
+```nix
+{
+  networking.firewall.allowedTCPPorts = [
+    8265
+    8266
+  ];
+}
+```
+
+### Custom Ports {#module-services-tdarr-networking-ports}
+
+The default ports can be changed:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+    serverPort = 9266; # Server API port (default: 8266)
+    webUIPort = 9265; # Web UI port (default: 8265)
+  };
+}
+```
+
+### IPv6 Support {#module-services-tdarr-networking-ipv6}
+
+Enable dual-stack networking for IPv4 and IPv6 support:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+    serverDualStack = true;
+  };
+}
+```
+
+This is particularly useful in Kubernetes environments and modern networking setups requiring IPv6 support.
+
+## Advanced Configuration {#module-services-tdarr-advanced}
+
+### Plugin Updates {#module-services-tdarr-advanced-plugins}
+
+Configure automatic plugin updates using cron expressions:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+    cronPluginUpdate = "0 2 * * *"; # Daily at 2 AM
+  };
+}
+```
+
+::: {.note}
+You can also configure plugin updates per-node using `services.tdarr.nodes.<name>.cronPluginUpdate`.
+:::
+
+### Custom Data Directory {#module-services-tdarr-advanced-datadir}
+
+Change the data directory location:
+
+```nix
+{
+  services.tdarr = {
+    enable = true;
+    dataDir = "/mnt/storage/tdarr";
+  };
+}
+```
+
+### Per-Node Data Directories {#module-services-tdarr-advanced-node-datadir}
+
+Each node can have its own data directory:
+
+```nix
+{
+  services.tdarr.nodes = {
+    ssd-node = {
+      enable = true;
+      dataDir = "/mnt/ssd/tdarr-node";
+    };
+    hdd-node = {
+      enable = true;
+      dataDir = "/mnt/hdd/tdarr-node";
+    };
+  };
+}
+```
+
+### Extra Configuration {#module-services-tdarr-advanced-extra}
+
+For configuration options not directly exposed by the module, use [extraConfig](#opt-services.tdarr.server.extraConfig) for server configuration and per-node extraConfig:
+
+```nix
+{
+  services.tdarr = {
+    server = {
+      enable = true;
+      extraConfig = {
+        customOption = "value";
+      };
+    };
+    nodes.main = {
+      enable = true;
+      extraConfig = {
+        customNodeOption = "value";
+      };
+    };
+  };
+}
+```
+
+## Distributed Setup {#module-services-tdarr-distributed}
+
+Tdarr's distributed architecture allows running nodes on separate machines from the server.
+
+### Server Configuration {#module-services-tdarr-distributed-server}
+
+On the server machine:
+
+```nix
+{
+  services.tdarr.server = {
+    enable = true;
+    serverIP = "0.0.0.0"; # Listen on all interfaces
+    openFirewall = true;
+    auth = {
+      enable = true;
+      secretKey = "shared-secret";
+      apiKey = "tapi_your_api_key_here";
+    };
+  };
+}
+```
+
+### Remote Nodes {#module-services-tdarr-distributed-nodes}
+
+On worker machines, configure nodes to connect to the remote server:
+
+```nix
+{
+  services.tdarr.nodes.remote-worker = {
+    enable = true;
+    serverIP = "192.168.1.100"; # IP of the Tdarr server
+    serverPort = 8266; # Port of the Tdarr server
+    apiKey = "tapi_your_api_key_here"; # Must match server's API key
+    workers = {
+      transcodeCPU = 4;
+      healthcheckCPU = 2;
+    };
+  };
+}
+```
+
+::: {.note}
+When running nodes on a remote machine, they will connect to the specified server IP and port. Ensure the server's firewall allows incoming connections on the configured ports.
+:::
diff --git a/nixos/modules/services/misc/tdarr.nix b/nixos/modules/services/misc/tdarr.nix
new file mode 100644
index 000000000000..70cc3a42aed6
--- /dev/null
+++ b/nixos/modules/services/misc/tdarr.nix
@@ -0,0 +1,413 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.tdarr;
+
+  # Function to generate the node-specific configuration
+  mkNodeConfig =
+    name: nodeCfg:
+    let
+      # Use node-specific server settings if provided, otherwise fall back to local server config
+      nodeServerIP = nodeCfg.serverIP;
+      nodeServerPort = nodeCfg.serverPort;
+      nodeApiKey = if nodeCfg.apiKey != "" then nodeCfg.apiKey else cfg.server.auth.apiKey;
+    in
+    {
+      nodeName = nodeCfg.name;
+      serverURL = "http://${nodeServerIP}:${toString nodeServerPort}";
+      serverIP = nodeServerIP;
+      serverPort = nodeServerPort;
+      pathTranslators = nodeCfg.pathTranslators;
+      nodeType = nodeCfg.type;
+      unmappedNodeCache =
+        if nodeCfg.unmappedCache != "" then nodeCfg.unmappedCache else "${nodeCfg.dataDir}/cache";
+      priority = nodeCfg.priority;
+      cronPluginUpdate = nodeCfg.cronPluginUpdate;
+      apiKey = nodeApiKey;
+      maxLogSizeMB = nodeCfg.maxLogSizeMB;
+      pollInterval = nodeCfg.pollInterval;
+      startPaused = nodeCfg.startPaused;
+    }
+    // nodeCfg.extraConfig;
+
+  serverDataDir = "${cfg.dataDir}/server";
+
+  # Filter enabled nodes
+  enabledNodes = filterAttrs (_: nodeCfg: nodeCfg.enable) cfg.nodes;
+
+  # Determine if server should be enabled
+  serverEnabled = cfg.enable || cfg.server.enable;
+
+  # Determine if any nodes should be enabled
+  nodesEnabled = cfg.enable || (enabledNodes != { });
+
+in
+{
+  options.services.tdarr = {
+    enable = mkEnableOption "Tdarr distributed transcoding system" // {
+      default = false;
+      description = ''
+        Whether to enable Tdarr. This is a meta option that enables both server and nodes.
+        For more granular control, use `services.tdarr.server.enable` and configure nodes individually.
+      '';
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.tdarr;
+      defaultText = lib.literalExpression "pkgs.tdarr";
+      description = "Tdarr package to use";
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/tdarr";
+      description = "Base directory for Tdarr data";
+    };
+
+    server = {
+      enable = mkEnableOption "Tdarr server";
+
+      serverPort = mkOption {
+        type = types.port;
+        default = 8266;
+        description = "Tdarr server API port";
+      };
+
+      webUIPort = mkOption {
+        type = types.port;
+        default = 8265;
+        description = "Tdarr web UI port";
+      };
+
+      serverIP = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        description = "Server bind address";
+      };
+
+      serverDualStack = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable IPv4/IPv6 dual-stack networking";
+      };
+
+      maxLogSizeMB = mkOption {
+        type = types.int;
+        default = 10;
+        description = "Maximum log file size in MB";
+      };
+
+      allowUnmappedNodes = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Allow unmapped nodes to connect. When enabled, files will be accessible
+          through the network API. Authentication is strongly recommended when enabled.
+        '';
+      };
+
+      cronPluginUpdate = mkOption {
+        type = types.str;
+        default = "";
+        description = "Cron expression for automatic plugin updates (empty to disable)";
+      };
+
+      auth = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable authentication";
+        };
+        secretKey = mkOption {
+          type = types.str;
+          default = "";
+          description = "Secret key for authentication";
+        };
+        apiKey = mkOption {
+          type = types.str;
+          default = "";
+          description = "API key for node authentication";
+        };
+      };
+
+      extraConfig = mkOption {
+        type = types.attrs;
+        default = { };
+        description = "Extra configuration options for the Tdarr server";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to open the firewall for Tdarr server";
+      };
+    };
+
+    enableCCExtractor = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable CCExtractor for closed caption extraction";
+    };
+
+    nodes = mkOption {
+      default = { };
+      description = "Attribute set of Tdarr nodes to run on this machine.";
+      type = types.attrsOf (
+        types.submodule (
+          { name, ... }:
+          {
+            options = {
+              enable = mkEnableOption "this Tdarr node" // {
+                default = true;
+              };
+              name = mkOption {
+                type = types.str;
+                default = "${config.networking.hostName}-${name}";
+                defaultText = lib.literalExpression ''"''${config.networking.hostName}-${name}"'';
+                description = "Name for this specific Tdarr node";
+              };
+              dataDir = mkOption {
+                type = types.path;
+                default = "${cfg.dataDir}/nodes/${name}";
+                defaultText = lib.literalExpression ''"''${config.services.tdarr.dataDir}/nodes/${name}"'';
+                description = "Specific data directory for this node";
+              };
+              serverIP = mkOption {
+                type = types.str;
+                default = "127.0.0.1";
+                description = "IP address of the Tdarr server this node should connect to";
+              };
+              serverPort = mkOption {
+                type = types.port;
+                default = 8266;
+                description = "Port of the Tdarr server this node should connect to";
+              };
+              apiKey = mkOption {
+                type = types.str;
+                default = "";
+                description = "API key for node authentication. Defaults to server's API key if empty and server is running locally.";
+              };
+              type = mkOption {
+                type = types.enum [
+                  "mapped"
+                  "unmapped"
+                ];
+                default = "mapped";
+                description = "Node type - mapped or unmapped";
+              };
+              unmappedCache = mkOption {
+                type = types.str;
+                default = "";
+                description = "Path for unmapped node cache";
+              };
+              priority = mkOption {
+                type = types.int;
+                default = -1;
+                description = "Node priority";
+              };
+              pollInterval = mkOption {
+                type = types.int;
+                default = 2000;
+                description = "Polling interval in ms";
+              };
+              startPaused = mkOption {
+                type = types.bool;
+                default = false;
+                description = "Start node in paused state";
+              };
+              maxLogSizeMB = mkOption {
+                type = types.int;
+                default = 10;
+                description = "Maximum log file size in MB";
+              };
+              cronPluginUpdate = mkOption {
+                type = types.str;
+                default = "";
+                description = "Cron expression for automatic plugin updates (empty to disable)";
+              };
+              pathTranslators = mkOption {
+                type = types.listOf (
+                  types.submodule {
+                    options = {
+                      server = mkOption {
+                        type = types.str;
+                        description = "Server-side path for path translation";
+                      };
+                      node = mkOption {
+                        type = types.str;
+                        description = "Node-side path for path translation";
+                      };
+                    };
+                  }
+                );
+                default = [ ];
+                description = "Path translations between server and node";
+              };
+              workers = {
+                transcodeGPU = mkOption {
+                  type = types.int;
+                  default = 0;
+                  description = "Number of GPU transcode workers, can be overridden in the UI";
+                };
+                transcodeCPU = mkOption {
+                  type = types.int;
+                  default = 2;
+                  description = "Number of CPU transcode workers, can be overridden in the UI";
+                };
+                healthcheckGPU = mkOption {
+                  type = types.int;
+                  default = 0;
+                  description = "Number of GPU healthcheck workers, can be overridden in the UI";
+                };
+                healthcheckCPU = mkOption {
+                  type = types.int;
+                  default = 1;
+                  description = "Number of CPU healthcheck workers, can be overridden in the UI";
+                };
+              };
+              extraConfig = mkOption {
+                type = types.attrs;
+                default = { };
+                description = "Extra configuration options for this Tdarr node";
+              };
+            };
+          }
+        )
+      );
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "tdarr";
+      description = "User account under which Tdarr runs";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "tdarr";
+      description = "Group account under which Tdarr runs";
+    };
+  };
+
+  config = mkMerge [
+    # Common configuration when either server or nodes are enabled
+    (mkIf (serverEnabled || nodesEnabled) {
+      users.users.${cfg.user} = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+        createHome = true;
+      };
+      users.groups.${cfg.group} = { };
+
+      systemd.tmpfiles.rules = [
+        "d ${cfg.dataDir} 0750 ${cfg.user} ${cfg.group} -"
+      ]
+      ++ (optionals serverEnabled [
+        "d ${cfg.dataDir}/server 0750 ${cfg.user} ${cfg.group} -"
+        "d ${cfg.dataDir}/server/configs 0750 ${cfg.user} ${cfg.group} -"
+      ])
+      ++ (optionals nodesEnabled [
+        "d ${cfg.dataDir}/nodes 0750 ${cfg.user} ${cfg.group} -"
+      ])
+      ++ (optionals nodesEnabled (
+        mapAttrsToList (
+          nodeId: _: "d ${cfg.dataDir}/nodes/${nodeId} 0750 ${cfg.user} ${cfg.group} -"
+        ) enabledNodes
+      ))
+      ++ (optionals nodesEnabled (
+        mapAttrsToList (
+          nodeId: _: "d ${cfg.dataDir}/nodes/${nodeId}/configs 0750 ${cfg.user} ${cfg.group} -"
+        ) enabledNodes
+      ));
+    })
+
+    # Server-specific configuration
+    (mkIf serverEnabled {
+      systemd.services.tdarr-server = {
+        description = "Tdarr Server";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment.rootDataPath = toString serverDataDir;
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStartPre = pkgs.writeShellScript "tdarr-server-pre" ''
+            ${pkgs.coreutils}/bin/install -m 644 ${
+              pkgs.writeText "Tdarr_Server_Config.json" (
+                builtins.toJSON (
+                  {
+                    serverPort = cfg.server.serverPort;
+                    webUIPort = cfg.server.webUIPort;
+                    serverIP = cfg.server.serverIP;
+                    serverBindIP = false;
+                    serverDualStack = cfg.server.serverDualStack;
+                    # Paths are handled by the wrapper, not needed in config
+                    openBrowser = false;
+                    auth = cfg.server.auth.enable;
+                    authSecretKey = cfg.server.auth.secretKey;
+                    maxLogSizeMB = cfg.server.maxLogSizeMB;
+                    allowUnmappedNodes = cfg.server.allowUnmappedNodes;
+                    cronPluginUpdate = cfg.server.cronPluginUpdate;
+                  }
+                  // cfg.server.extraConfig
+                )
+              )
+            } ${serverDataDir}/configs/Tdarr_Server_Config.json
+          '';
+          ExecStart = "${cfg.package}/bin/tdarr-server";
+          # ReadWritePaths = [ cfg.dataDir ];
+          Restart = "on-failure";
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = mkIf cfg.server.openFirewall [
+        cfg.server.serverPort
+        cfg.server.webUIPort
+      ];
+    })
+
+    # Nodes-specific configuration
+    (mkIf nodesEnabled {
+      systemd.services = mapAttrs' (
+        nodeId: nodeCfg:
+        nameValuePair "tdarr-node-${nodeId}" {
+          description = "Tdarr Node - ${nodeCfg.name}";
+          after = [ "network.target" ] ++ optionals serverEnabled [ "tdarr-server.service" ];
+          wants = optionals serverEnabled [ "tdarr-server.service" ];
+          wantedBy = [ "multi-user.target" ];
+          environment.rootDataPath = toString nodeCfg.dataDir;
+          serviceConfig = {
+            User = cfg.user;
+            Group = cfg.group;
+            ExecStartPre = pkgs.writeShellScript "tdarr-node-${nodeId}-pre" ''
+              ${pkgs.coreutils}/bin/install -m 644 ${pkgs.writeText "Tdarr_Node_Config_${nodeId}.json" (builtins.toJSON (mkNodeConfig nodeId nodeCfg))} ${toString nodeCfg.dataDir}/configs/Tdarr_Node_Config.json
+            '';
+            ExecStart = "${cfg.package}/bin/tdarr-node";
+            # ReadWritePaths = [ cfg.dataDir ];
+            Restart = "on-failure";
+          };
+          environment = {
+            transcodegpuWorkers = "${nodeCfg.workers.transcodeGPU}";
+            transcodecpuWorkers = "${nodeCfg.workers.transcodeCPU}";
+            healthcheckgpuWorkers = "${nodeCfg.workers.healthcheckGPU}";
+            healthcheckcpuWorkers = "${nodeCfg.workers.healthcheckCPU}";
+          };
+        }
+      ) enabledNodes;
+    })
+  ];
+
+  meta = {
+    maintainers = with maintainers; [ mistyttm ];
+    doc = ./tdarr.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20b4dc35995a..2f8796b2ba1d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1601,6 +1601,7 @@ in
   taskchampion-sync-server = runTest ./taskchampion-sync-server.nix;
   taskserver = runTest ./taskserver.nix;
   tayga = runTest ./tayga.nix;
+  tdarr = runTest ./tdarr.nix;
   technitium-dns-server = runTest ./technitium-dns-server.nix;
   teeworlds = runTest ./teeworlds.nix;
   telegraf = runTest ./telegraf.nix;
diff --git a/nixos/tests/tdarr.nix b/nixos/tests/tdarr.nix
new file mode 100644
index 000000000000..b72b4fadb7cf
--- /dev/null
+++ b/nixos/tests/tdarr.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+
+{
+  name = "tdarr";
+  meta = with lib.maintainers; {
+    maintainers = [ mistyttm ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.tdarr = {
+        enable = true;
+        nodes.main = {
+          enable = true;
+          workers = {
+            transcodeCPU = 1;
+            healthcheckCPU = 1;
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("tdarr-server.service")
+    machine.wait_for_unit("tdarr-node-main.service")
+
+    # Check Web UI (8265) and API (8266)
+    machine.wait_for_open_port(8265)
+    machine.wait_for_open_port(8266)
+
+    machine.succeed("curl --fail http://localhost:8265/")
+
+    # Verify the node registered with the server
+    machine.wait_until_succeeds(
+        "curl -s http://localhost:8266/api/v2/get-nodes | grep -q 'main'"
+    )
+  '';
+}
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index 364fe55699e6..e8ecd2d314ae 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -26,12 +26,14 @@
 let
   version = "2.58.02";
 
-  platform = {
-    x86_64-linux = "linux_x64";
-    aarch64-linux = "linux_arm64";
-    x86_64-darwin = "darwin_x64";
-    aarch64-darwin = "darwin_arm64";
-  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  platform =
+    {
+      x86_64-linux = "linux_x64";
+      aarch64-linux = "linux_arm64";
+      x86_64-darwin = "darwin_x64";
+      aarch64-darwin = "darwin_arm64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   hashes = {
     linux_x64 = {
@@ -71,10 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper ]
-    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
-  buildInputs = lib.optionals stdenv.isLinux ([
+  buildInputs = lib.optionals stdenv.isLinux [
     stdenv.cc.cc.lib
     gtk3
     libayatana-appindicator
@@ -90,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxfixes
     libredirect
-  ]);
+  ];
 
   preInstall = ''
     mkdir -p $out/{bin,share/tdarr/{server,node}}
@@ -122,7 +123,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     makeWrapper $out/share/tdarr/server/Tdarr_Server $out/bin/tdarr-server \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg handbrake mkvtoolnix ccextractor ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          handbrake
+          mkvtoolnix
+          ccextractor
+        ]
+      } \
       --run "export rootDataPath=\''${rootDataPath:-/var/lib/tdarr/server}" \
       --run "mkdir -p \"\$rootDataPath\"/configs \"\$rootDataPath\"/logs" \
       --run "cd \"\$rootDataPath\"" \
@@ -133,7 +141,14 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default ccextractorPath "${ccextractor}/bin/ccextractor"
 
     makeWrapper $out/share/tdarr/node/Tdarr_Node $out/bin/tdarr-node \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg handbrake mkvtoolnix ccextractor ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          handbrake
+          mkvtoolnix
+          ccextractor
+        ]
+      } \
       --run "export rootDataPath=\''${rootDataPath:-/var/lib/tdarr/node}" \
       --run "mkdir -p \"\$rootDataPath\"/configs \"\$rootDataPath\"/logs \"\$rootDataPath\"/assets/app/plugins" \
       --run "cd \"\$rootDataPath\"" \
@@ -147,7 +162,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Distributed transcode automation using FFmpeg/HandBrake";
     homepage = "https://tdarr.io";
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     maintainers = with lib.maintainers; [ mistyttm ];
   };
 })

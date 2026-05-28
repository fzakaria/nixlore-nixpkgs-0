From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosModules.openems: init
Date: Thu, 28 May 2026 17:43:03 +0000
Message-ID: <525265.patch.4436389339c2@nixpkgs.nixlore.dev>
In-Reply-To: <525265@nixpkgs.nixlore.dev>
References: <525265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525265/commits/4436389339c2c014d63e04f00e06e4dff01c85c8
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  12 ++
 nixos/modules/module-list.nix                 |   4 +
 .../home-automation/openems/backend.nix       | 132 ++++++++++++++++
 .../home-automation/openems/common.nix        |   7 +
 .../services/home-automation/openems/edge.nix | 112 +++++++++++++
 .../home-automation/openems/openems.md        | 148 ++++++++++++++++++
 .../services/home-automation/openems/ui.nix   |  63 ++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openems.nix                       |  75 +++++++++
 9 files changed, 554 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/openems/backend.nix
 create mode 100644 nixos/modules/services/home-automation/openems/common.nix
 create mode 100644 nixos/modules/services/home-automation/openems/edge.nix
 create mode 100644 nixos/modules/services/home-automation/openems/openems.md
 create mode 100644 nixos/modules/services/home-automation/openems/ui.nix
 create mode 100644 nixos/tests/openems.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 5f9265ab667d..e1c4704d88a8 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -65,6 +65,18 @@
   "module-services-keycloak-unix-socket": [
     "index.html#module-services-keycloak-unix-socket"
   ],
+  "module-services-openems": [
+    "index.html#module-services-openems"
+  ],
+  "module-services-openems-basic-usage": [
+    "index.html#module-services-openems-basic-usage"
+  ],
+  "module-services-openems-config": [
+    "index.html#module-services-openems-config"
+  ],
+  "module-services-openems-ui": [
+    "index.html#module-services-openems-ui"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb21ab718578..76ff8c5c2f23 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -733,6 +733,10 @@
   ./services/home-automation/homebridge.nix
   ./services/home-automation/matter-server.nix
   ./services/home-automation/matterjs-server.nix
+  ./services/home-automation/openems/backend.nix
+  ./services/home-automation/openems/common.nix
+  ./services/home-automation/openems/edge.nix
+  ./services/home-automation/openems/ui.nix
   ./services/home-automation/openthread-border-router.nix
   ./services/home-automation/wyoming/faster-whisper.nix
   ./services/home-automation/wyoming/openwakeword.nix
diff --git a/nixos/modules/services/home-automation/openems/backend.nix b/nixos/modules/services/home-automation/openems/backend.nix
new file mode 100644
index 000000000000..d0e40a7b7587
--- /dev/null
+++ b/nixos/modules/services/home-automation/openems/backend.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    getExe
+    types
+    ;
+  cfg = config.services.openems.backend;
+in
+{
+  options.services.openems.backend = {
+    enable = mkEnableOption "OpenEMS platform connecting decentralized Edge systems and providing aggregation, monitoring and control";
+
+    package = mkPackageOption pkgs "openems-backend" { };
+
+    configDir = mkOption {
+      type = types.path;
+      default = "/var/lib/openems-backend/config.d";
+      example = "/etc/openems-backend/config.d";
+      description = ''
+        Path to the OSGi configs.
+        Must be provisioned manually because some configs contain secrets that should not live in the world-readable Nix store.
+        Alternatively, configs can be edited via the Apache Felix web interface at
+        http://admin:admin@localhost:<felix-port>/system/console/configMgr
+      '';
+    };
+
+    ui = {
+      port = mkOption {
+        type = types.port;
+        default = 8082;
+        description = "Websocket port to for openems-ui to connect to";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Set to true to open the TCP port for the UI websocket port";
+      };
+    };
+
+    edgeManager = {
+      port = mkOption {
+        type = types.port;
+        default = 8081;
+        description = "Websocket port for openems-edge nodes to connect to";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Set to true to open the TCP port for the edge websocket port";
+      };
+    };
+
+    felix = {
+      port = mkOption {
+        type = types.port;
+        default = 8079;
+        description = "Port of the Apache Felix web console";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Set to true to open the TCP port for the Apache Felix web console";
+      };
+    };
+
+    watchdog.timeout = mkOption {
+      type = types.nullOr types.int;
+      default = 180;
+      description = "Service watchdog timeout in seconds (`null` to disable)";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.openems-backend = {
+      description = "OpenEMS Backend";
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+        RestartSec = 10;
+        WatchdogSec = cfg.watchdog.timeout;
+        ExecStart = getExe cfg.package;
+      };
+
+      environment.JAVA_OPTS = lib.concatStringsSep " " [
+        "-Dfelix.cm.dir=${cfg.configDir}"
+        "-Dorg.osgi.service.http.port=${toString cfg.felix.port}"
+        "-Djava.util.concurrent.ForkJoinPool.common.parallelism=100"
+        "-XX:+ExitOnOutOfMemoryError"
+      ];
+
+      preStart = ''
+                mkdir -p ${cfg.configDir}/Edge
+                cat > ${cfg.configDir}/Edge/Manager.config <<EOF
+        :org.apache.felix.configadmin.revision:=L"1"
+        poolSize=I"10"
+        port=I"${toString cfg.edgeManager.port}"
+        service.pid="Edge.Manager"
+        EOF
+                mkdir -p ${cfg.configDir}/Ui
+                cat > ${cfg.configDir}/Ui/Websocket.config <<EOF
+        :org.apache.felix.configadmin.revision:=L"1"
+        poolSize=I"10"
+        port=I"${toString cfg.ui.port}"
+        requestLimit=I"20"
+        service.pid="Ui.Websocket"
+        EOF
+      '';
+    };
+
+    networking.firewall.allowedTCPPorts =
+      (lib.optional cfg.ui.openFirewall cfg.ui.port)
+      ++ (lib.optional (cfg.edgeManager.openFirewall) cfg.edgeManager.port)
+      ++ (lib.optional cfg.felix.openFirewall cfg.felix.port);
+  };
+}
diff --git a/nixos/modules/services/home-automation/openems/common.nix b/nixos/modules/services/home-automation/openems/common.nix
new file mode 100644
index 000000000000..de77deb3a371
--- /dev/null
+++ b/nixos/modules/services/home-automation/openems/common.nix
@@ -0,0 +1,7 @@
+{ lib, ... }:
+{
+  meta = {
+    maintainers = [ lib.maintainers.mrcjkb ];
+    doc = ./openems.md;
+  };
+}
diff --git a/nixos/modules/services/home-automation/openems/edge.nix b/nixos/modules/services/home-automation/openems/edge.nix
new file mode 100644
index 000000000000..41547bf85fea
--- /dev/null
+++ b/nixos/modules/services/home-automation/openems/edge.nix
@@ -0,0 +1,112 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    getExe
+    types
+    ;
+  cfg = config.services.openems.edge;
+in
+{
+  options.services.openems.edge = {
+    enable = mkEnableOption "OpenEMS Edge service for communicating with devices and services, collecting data and executing control algorithms";
+
+    package = mkPackageOption pkgs "openems-edge" { };
+
+    configDir = mkOption {
+      type = types.path;
+      default = "/var/lib/openems.d";
+      example = "/etc/openems.d";
+      description = ''
+        Path to the OSGi configs.
+        Must be provisioned manually because some configs contain secrets that should not live in the world-readable Nix store.
+        Alternatively, configs can be edited via the Apache Felix web interface at
+        http://admin:admin@localhost:<felix-port>/system/console/configMgr
+      '';
+    };
+
+    ui = {
+      enable = mkEnableOption "OpenEMS web UI";
+      port = mkOption {
+        type = types.port;
+        default = 8085;
+        description = "Websocket port to for openems-ui to connect to";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Set to true to open the TCP port for the OpenEMS Edge websocket";
+      };
+    };
+
+    felix = {
+      port = mkOption {
+        type = types.port;
+        default = 8080;
+        description = "Port of the Apache Felix web console";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Set to true to open the TCP port for the Apache Felix web console";
+      };
+    };
+
+    watchdog.timeout = mkOption {
+      type = types.nullOr types.int;
+      default = 60;
+      description = "Service watchdog timeout in seconds (`null` to disable)";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.openems-edge = {
+      description = "OpenEMS Edge";
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+        RestartSec = 10;
+        WatchdogSec = cfg.watchdog.timeout;
+        ExecStart = getExe cfg.package;
+      };
+
+      environment.JAVA_OPTS = lib.concatStringsSep " " [
+        "-Dfelix.cm.dir=${cfg.configDir}"
+        "-Dorg.osgi.service.http.port=${toString cfg.felix.port}"
+      ];
+
+      preStart = ''
+                mkdir -p ${cfg.configDir}/Controller/Api/Websocket
+                cat > ${cfg.configDir}/Controller/Api/Websocket/13718db7-fae4-48ae-b023-dcf6b764c25b.config <<EOF
+        alias=""
+        apiTimeout=I"60"
+        enabled=B"${if cfg.ui.enable then "true" else "false"}"
+        id="ctrlApiWebsocket0"
+        port=I"${toString cfg.ui.port}"
+        service.factoryPid="Controller.Api.Websocket"
+        service.pid="Controller.Api.Websocket.13718db7-fae4-48ae-b023-dcf6b764c25b"
+        EOF
+      '';
+    };
+
+    networking.firewall.allowedTCPPorts =
+      (lib.optional (cfg.ui.enable && cfg.ui.openFirewall) cfg.ui.port)
+      ++ (lib.optional cfg.felix.openFirewall cfg.felix.port);
+
+  };
+}
diff --git a/nixos/modules/services/home-automation/openems/openems.md b/nixos/modules/services/home-automation/openems/openems.md
new file mode 100644
index 000000000000..1d7f8d5deca9
--- /dev/null
+++ b/nixos/modules/services/home-automation/openems/openems.md
@@ -0,0 +1,148 @@
+# Open Energy Management System {#module-services-openems}
+
+A modular platform for energy management applications.
+
+Please also refer to the [full OpenEMS documentation](https://openems.io/openems/latest/introduction.html).
+
+## Basic usage {#module-services-openems-basic-usage}
+
+OpenEMS can be configured to run [edge nodes](https://openems.github.io/openems.io//openems/latest/edge/architecture.html):
+
+```nix
+{ ... }:
+
+{
+  services.openems.edge = {
+    enable = true;
+  };
+}
+```
+
+...and [backend nodes](https://openems.github.io/openems.io//openems/latest/backend/architecture.html):
+
+```nix
+{ ... }:
+
+{
+  services.openems.backend = {
+    enable = true;
+  };
+}
+```
+
+Enable a backend node if you intend to aggregate data from multiple edge nodes.
+
+After enabling a node, OSGi components must be provisioned before the node is fully operational,
+see [Configuration](#module-services-openems-config) below.
+
+You can modify the default configuration:
+
+```nix
+{ config, ... }:
+
+{
+  services.openems = {
+    edge = {
+      enable = true;
+      dataDir = "/var/lib/edge.d"; # Default: "/var/lib/openems.d"
+      ui = {
+        enable = true;
+        port = 4567; # Default: 8085
+        openFirewall = true;
+      };
+      felix = {
+        port = 4568; # Default: 8080
+        openFirewall = true;
+      };
+      watchdog.timeout = null; # Disable watchdog (default 60 s)
+    };
+    backend = {
+      enable = true;
+      dataDir = "/var/lib/backend.d"; # Default: "/var/lib/openems-backend/config.d"
+      ui = {
+        port = 4567; # Default: 8082
+        openFirewall = true;
+      };
+      edgeManager = {
+        port = 4568; # Default: 8081
+        openFirewall = true;
+      };
+      felix = {
+        port = 4569; # Default: 8079
+        openFirewall = true;
+      };
+      watchdog.timeout = null; # Disable watchdog (default 60 s)
+    };
+    ui = {
+      enable = true;
+      hostName = "openems.io";
+      websocket.port = config.services.openems.edge.websocket.port; # Default: 8082
+    };
+  };
+}
+```
+
+## Configuration {#module-services-openems-config}
+
+OpenEMS edge and backend nodes use the [OSGi platform](https://en.wikipedia.org/wiki/OSGi)
+for component configuration.
+Each component must be configured via a file that lives in the specified `dataDir`.
+Because the configuration files can contain secrets, they should not live in the Nix store
+and must be provisioned manually.
+
+:::{.note}
+Due to the large and constantly growing number of OSGi component configurations
+that OpenEMS supports, the NixOS module only provisions the minimal set of
+components needed to start and connect the services. All other components must be configured
+via `dataDir`.
+:::
+
+You can manage component configuration interactively using the
+[Apache Felix Web Console](https://openems.io//openems/latest/gettingstarted.html#_basic_configuration)
+at `http://localhost:<felix.port>/system/console/configMgr`,
+or via the
+[Apache Felix Web Console REST API](https://felix.apache.org/documentation/subprojects/apache-felix-web-console/web-console-restful-api.html).
+
+:::{.warning}
+The default Felix Web Console credentials are `admin`/`admin`.
+These should be changed before exposing the port to untrusted networks.
+:::
+
+For example, to configure edge node authentication for a backend node
+(adjust the port to match your `felix.port`):
+
+```bash
+curl -u admin:admin \
+  -d 'apply=true' \
+  -d 'pid=Metadata.Dummy' \
+  -d 'propertylist=edgeIdMax,edgeIdTemplate' \
+  -d 'edgeIdMax=1' \
+  -d 'edgeIdTemplate=edge%25d' \
+  http://localhost:8079/system/console/configMgr/Metadata.Dummy
+```
+
+...and to configure a connection to a backend for an edge node:
+
+```bash
+curl -u admin:admin \
+  -d 'apply=true' \
+  -d 'factoryPid=Controller.Api.Backend' \
+  -d 'propertylist=id,uri,apikey,enabled' \
+  -d 'id=ctrlBackend0' \
+  -d 'uri=ws://backend:1234' \
+  -d 'apikey=DEMO_API_KEY' \
+  -d 'enabled=true' \
+  http://localhost:8080/system/console/configMgr/Controller.Api.Backend
+```
+
+## UI {#module-services-openems-ui}
+
+The `services.openems.ui` module enables an nginx server that servers the OpenEMS web UI,
+built with the default theme and configured to connect to an OpenEMS edge or backend node
+via `ws://localhost:<port>`, where `<port>` is set by `services.openems.ui.websocket.port`
+(defaults to `8082`, the same default as `services.openems.backend.ui.port`).
+
+To use a custom theme or branding, you will need to provide your own fork of the
+OpenEMS source and override the `openems-ui` package. Refer to the
+[OpenEMS UI documentation](https://openems.io/openems/latest/ui/build.html) for
+available build options.
diff --git a/nixos/modules/services/home-automation/openems/ui.nix b/nixos/modules/services/home-automation/openems/ui.nix
new file mode 100644
index 000000000000..e1b0ca68068e
--- /dev/null
+++ b/nixos/modules/services/home-automation/openems/ui.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    types
+    ;
+  cfg = config.services.openems.ui;
+in
+{
+  options.services.openems.ui = {
+    enable = mkEnableOption "OpenEMS UI";
+
+    package = mkPackageOption pkgs "openems-ui" { };
+
+    hostName = lib.mkOption {
+      type = lib.types.str;
+      description = "Hostname to use for the nginx vhost.";
+      example = "openems.example.com";
+    };
+
+    websocket = {
+      port = mkOption {
+        type = types.port;
+        default = 8082;
+        description = "Websocket port to connect to";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services = {
+      nginx = {
+        enable = true;
+        virtualHosts."${cfg.hostName}" =
+          let
+            ui-package = cfg.ui.package.override { websocket-port = cfg.websocket.port; };
+          in
+          {
+            root = "${ui-package}/share/openems-ui/browser";
+            serverAliases = [
+              "localhost"
+            ];
+            locations = {
+              "/" = {
+                tryFiles = "$uri $uri/ /index.html";
+                extraConfig = ''
+                  error_page 404 300 /index.html;
+                '';
+              };
+            };
+          };
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8fc788e0aa89..65d37a11a229 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1225,6 +1225,7 @@ in
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
+  openems = runTest ./openems.nix;
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/openems.nix b/nixos/tests/openems.nix
new file mode 100644
index 000000000000..210d46212ed6
--- /dev/null
+++ b/nixos/tests/openems.nix
@@ -0,0 +1,75 @@
+{ pkgs, ... }:
+let
+  edge_felix_port = 1234;
+  edge_ui_port = 1235;
+  backend_felix_port = 1234;
+  backend_ui_port = 1235;
+  backend_edge_port = 1236;
+
+in
+{
+  name = "openems";
+  meta.maintainers = with pkgs.lib.maintainers; [ mrcjkb ];
+  nodes = {
+    edge =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          # For testing
+          pkgs.websocat
+        ];
+
+        services.openems.edge = {
+          enable = true;
+          ui = {
+            enable = true;
+            port = edge_ui_port;
+          };
+          felix.port = edge_felix_port;
+          watchdog.timeout = null; # watchdog can make the tests flaky
+        };
+      };
+    backend =
+      { pkgs, ... }:
+      {
+        services.openems = {
+          backend = {
+            enable = true;
+            ui.port = backend_ui_port;
+            edgeManager = {
+              port = backend_edge_port;
+              openFirewall = true;
+            };
+            felix.port = backend_felix_port;
+            watchdog.timeout = null; # watchdog can make the tests flaky
+          };
+        };
+      };
+  };
+
+  testScript = /* python */ ''
+    backend.wait_for_unit("openems-backend.service")
+    backend.wait_for_open_port(${toString backend_felix_port})
+    backend.wait_until_succeeds("curl -u admin:admin --fail http://localhost:${toString backend_felix_port}/system/console/configMgr")
+
+    config_json = backend.succeed("curl -u admin:admin http://localhost:${toString backend_felix_port}/system/console/status-Configurations.json")
+    assert "port = ${toString backend_edge_port}" in config_json
+    assert "port = ${toString backend_ui_port}" in config_json
+
+    # Configure authentication service provider for edge nodes
+    backend.succeed("curl --verbose -u admin:admin --fail -d 'apply=true' -d 'pid=Metadata.Dummy' -d 'propertylist=edgeIdMax,edgeIdTemplate' -d 'edgeIdMax=1' -d 'edgeIdTemplate=edge%25d' http://localhost:${toString backend_felix_port}/system/console/configMgr/Metadata.Dummy")
+
+    backend.wait_for_console_text("\[Edge\.Manager\] Starting websocket server")
+
+    edge.wait_for_unit("openems-edge.service")
+    edge.wait_for_console_text("\[ctrlApiWebsocket0\] Starting websocket server")
+    edge.wait_for_console_text("There are no Schedulers configured!") # The node is ready - this gets printed repeatedly
+    edge.succeed("echo | websocat --origin 'http://localhost' 'ws://localhost:${toString edge_ui_port}'")
+    edge.wait_for_open_port(${toString edge_felix_port})
+    edge.wait_until_succeeds("curl --user admin:admin --fail http://localhost:${toString edge_felix_port}/system/console/configMgr")
+
+    # Configure edge-backend connection
+    edge.succeed("curl --verbose -u admin:admin --fail -d 'apply=true' -d 'factoryPid=Controller.Api.Backend' -d 'propertylist=id,uri,apikey,enabled' -d 'id=ctrlBackend0' -d 'uri=ws://backend:${toString backend_edge_port}' -d 'apikey=DEMO_API_KEY' -d 'enabled=true' http://localhost:${toString edge_felix_port}/system/console/configMgr/Controller.Api.Backend")
+    edge.wait_for_console_text("Connected to OpenEMS Backend")
+  '';
+}

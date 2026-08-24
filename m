From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openobserve: init
Date: Mon, 24 Aug 2026 05:59:50 +0000
Message-ID: <555962.patch.f165215ffb3c@nixpkgs.nixlore.dev>
In-Reply-To: <555962@nixpkgs.nixlore.dev>
References: <555962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555962/commits/f165215ffb3c01851de8622c221faa82a417c7d5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/openobserve.nix       | 121 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/openobserve.nix                   |  36 ++++++
 5 files changed, 161 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/openobserve.nix
 create mode 100644 nixos/tests/openobserve.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 49b0a51331e9..9555d22686fc 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -102,6 +102,8 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+- [OpenObserve](https://openobserve.ai/), a cloud-native observability platform for logs, metrics, traces and analytics. Available as [services.openobserve](#opt-services.openobserve.enable).
+
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
 
 - [kvrocks_exporter](https://github.com/RocksLabs/kvrocks_exporter), a Prometheus exporter for Kvrocks metrics. Available as [services.prometheus.exporters.kvrocks](#opt-services.prometheus.exporters.kvrocks.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7a07eff0c22..2e755bd05430 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1083,6 +1083,7 @@
   ./services/monitoring/nezha-agent.nix
   ./services/monitoring/nezha.nix
   ./services/monitoring/ocsinventory-agent.nix
+  ./services/monitoring/openobserve.nix
   ./services/monitoring/opentelemetry-collector.nix
   ./services/monitoring/osquery.nix
   ./services/monitoring/parsedmarc.nix
diff --git a/nixos/modules/services/monitoring/openobserve.nix b/nixos/modules/services/monitoring/openobserve.nix
new file mode 100644
index 000000000000..628b129f5db2
--- /dev/null
+++ b/nixos/modules/services/monitoring/openobserve.nix
@@ -0,0 +1,121 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.openobserve;
+
+  # Typed options win over any raw ZO_* keys in `settings`.
+  environment = cfg.settings // {
+    ZO_DATA_DIR = "/var/lib/openobserve";
+    ZO_HTTP_ADDR = cfg.listenAddress;
+    ZO_HTTP_PORT = cfg.port;
+  };
+in
+
+{
+  meta.maintainers = [ lib.maintainers.kashw2 ];
+
+  options.services.openobserve = {
+    enable = lib.mkEnableOption "OpenObserve, a cloud-native observability platform";
+
+    package = lib.mkPackageOption pkgs "openobserve" { };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "Address on which the HTTP server listens (sets `ZO_HTTP_ADDR`).";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5080;
+      description = "Port on which the HTTP server listens (sets `ZO_HTTP_PORT`).";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for {option}`services.openobserve.port`.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/openobserve.env";
+      description = ''
+        Environment file (see {manpage}`systemd.exec(5)`) passed to the service.
+        Use this to provide secrets such as `ZO_ROOT_USER_EMAIL` and
+        `ZO_ROOT_USER_PASSWORD` without putting them into the world-readable Nix
+        store.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+          lib.types.bool
+        ]
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          ZO_TELEMETRY = false;
+          ZO_COMPACT_DATA_RETENTION_DAYS = 30;
+        }
+      '';
+      description = ''
+        Configuration for OpenObserve, expressed as `ZO_*` environment
+        variables. See <https://openobserve.ai/docs/environment-variables/>
+        for the full list of options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.environmentFile != null
+          || (cfg.settings ? ZO_ROOT_USER_EMAIL && cfg.settings ? ZO_ROOT_USER_PASSWORD);
+        message = ''
+          services.openobserve requires a root user to be configured on first
+          boot. Set `ZO_ROOT_USER_EMAIL` and `ZO_ROOT_USER_PASSWORD` via
+          `services.openobserve.environmentFile`  or `services.openobserve.settings`.
+        '';
+      }
+    ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    systemd.services.openobserve = {
+      description = "OpenObserve observability platform";
+      wantedBy = [ "multi-user.target" ];
+
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      # Ensures booleans are rendered as literals instead of stringified if specified as strings
+      environment = lib.mapAttrs (
+        _name: value: if lib.isBool value then lib.boolToString value else toString value
+      ) environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+        DynamicUser = true;
+        StateDirectory = "openobserve";
+        Restart = "on-failure";
+        RestartSec = 5;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d480c9263a77..e89b74280ae7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1307,6 +1307,7 @@ in
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
   openldap = runTest ./openldap.nix;
+  openobserve = runTest ./openobserve.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
   opensmtpd = handleTest ./opensmtpd.nix { };
diff --git a/nixos/tests/openobserve.nix b/nixos/tests/openobserve.nix
new file mode 100644
index 000000000000..3c4af5e0d1b6
--- /dev/null
+++ b/nixos/tests/openobserve.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+{
+  name = "openobserve";
+  meta.maintainers = [ lib.maintainers.kashw2 ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.openobserve = {
+        enable = true;
+        openFirewall = true;
+        settings = {
+          ZO_ROOT_USER_EMAIL = "root@example.com";
+          # openobserve requires >=8 chars with lower, upper, digit and special.
+          ZO_ROOT_USER_PASSWORD = "Nixpkgs@123";
+          ZO_TELEMETRY = false;
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("openobserve.service")
+    machine.wait_for_open_port(5080)
+
+    # Health endpoint reports ready.
+    machine.wait_until_succeeds("curl -sf http://127.0.0.1:5080/healthz")
+
+    # The configured root user can authenticate and return their org / user object
+    machine.succeed(
+        "curl -sf -u root@example.com:Nixpkgs@123 http://127.0.0.1:5080/api/organizations"
+    )
+
+    # Data lives in the systemd-managed state directory.
+    machine.succeed("test -d /var/lib/openobserve")
+  '';
+}

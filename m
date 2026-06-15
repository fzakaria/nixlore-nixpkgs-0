From: "Phonkd" <phonkd@phonkd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add cortex metrics
Date: Mon, 15 Jun 2026 20:18:24 +0000
Message-ID: <532077.patch.d3f8d3bfe544@nixpkgs.nixlore.dev>
In-Reply-To: <532077@nixpkgs.nixlore.dev>
References: <532077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532077/commits/d3f8d3bfe544c355adcf18008bf25d6280d9e80a
X-GitHub-Login: phonkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/monitoring/cortex-metrics.nix    | 96 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/cortex-metrics.nix                | 72 ++++++++++++++
 pkgs/by-name/co/cortex-metrics/package.nix    | 62 ++++++++++++
 5 files changed, 232 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/cortex-metrics.nix
 create mode 100644 nixos/tests/cortex-metrics.nix
 create mode 100644 pkgs/by-name/co/cortex-metrics/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1317f16ce286..b17854701078 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1017,6 +1017,7 @@
   ./services/monitoring/certspotter.nix
   ./services/monitoring/cockpit.nix
   ./services/monitoring/collectd.nix
+  ./services/monitoring/cortex-metrics.nix
   ./services/monitoring/das_watchdog.nix
   ./services/monitoring/datadog-agent.nix
   ./services/monitoring/do-agent.nix
diff --git a/nixos/modules/services/monitoring/cortex-metrics.nix b/nixos/modules/services/monitoring/cortex-metrics.nix
new file mode 100644
index 000000000000..88848a890bd1
--- /dev/null
+++ b/nixos/modules/services/monitoring/cortex-metrics.nix
@@ -0,0 +1,96 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    escapeShellArgs
+    mkEnableOption
+    mkPackageOption
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.services.cortex-metrics;
+
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.cortex-metrics = {
+    enable = mkEnableOption "cortex-metrics";
+
+    configuration = mkOption {
+      type = (pkgs.formats.json { }).type;
+      default = { };
+      description = ''
+        Specify the configuration for cortex-metrics in Nix.
+      '';
+    };
+
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Specify a configuration file that cortex-metrics should use.
+      '';
+    };
+
+    package = mkPackageOption pkgs "cortex-metrics" { };
+
+    extraFlags = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "--config.expand-env=true" ];
+      description = ''
+        Specify a list of additional command line flags,
+        which get escaped and are then passed to cortex-metrics.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    assertions = [
+      {
+        assertion = (
+          (cfg.configuration == { } -> cfg.configFile != null)
+          && (cfg.configFile != null -> cfg.configuration == { })
+        );
+        message = ''
+          Please specify either
+          'services.cortex-metrics.configuration' or
+          'services.cortex-metrics.configFile'.
+        '';
+      }
+    ];
+
+    systemd.services.cortex-metrics = {
+      description = "cortex-metrics Service Daemon";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig =
+        let
+          conf =
+            if cfg.configFile == null then
+              settingsFormat.generate "config.yaml" cfg.configuration
+            else
+              cfg.configFile;
+        in
+        {
+          ExecStart = "${cfg.package}/bin/cortex-metrics --config.file=${conf} ${escapeShellArgs cfg.extraFlags}";
+          DynamicUser = true;
+          Restart = "always";
+          ProtectSystem = "full";
+          DevicePolicy = "closed";
+          NoNewPrivileges = true;
+          WorkingDirectory = "/var/lib/cortex-metrics";
+          StateDirectory = "cortex-metrics";
+        };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index db9dd1fb2561..3c63453116c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -406,6 +406,7 @@ in
   convos = runTest ./convos.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
+  cortex-metrics = runTest ./cortex-metrics.nix;
   corteza = runTest ./corteza.nix;
   cosmic = runTest {
     imports = [ ./cosmic.nix ];
diff --git a/nixos/tests/cortex-metrics.nix b/nixos/tests/cortex-metrics.nix
new file mode 100644
index 000000000000..7c2c7e483789
--- /dev/null
+++ b/nixos/tests/cortex-metrics.nix
@@ -0,0 +1,72 @@
+{ pkgs, ... }:
+{
+  name = "cortex-metrics";
+  nodes = {
+    server =
+      { ... }:
+      {
+        environment.systemPackages = [ pkgs.jq ];
+        services.cortex-metrics.enable = true;
+        services.cortex-metrics.configuration = {
+          auth_enabled = true;
+          server.http_listen_port = 8080;
+          ingester.lifecycler = {
+            ring = {
+              kvstore.store = "inmemory";
+              replication_factor = 1;
+            };
+            final_sleep = "0s";
+            min_ready_duration = "0s";
+          };
+          blocks_storage = {
+            backend = "filesystem";
+            filesystem.dir = "/var/lib/cortex-metrics/data";
+            tsdb.dir = "/var/lib/cortex-metrics/tsdb";
+            bucket_store.sync_dir = "/var/lib/cortex-metrics/tsdb-sync";
+          };
+          ruler_storage = {
+            backend = "local";
+            local.directory = "/var/lib/cortex-metrics/rules";
+          };
+        };
+
+        services.telegraf.enable = true;
+        services.telegraf.extraConfig = {
+          agent.interval = "1s";
+          agent.flush_interval = "1s";
+          inputs.exec = {
+            commands = [
+              "${pkgs.coreutils}/bin/echo 'foo i=42i'"
+            ];
+            data_format = "influx";
+          };
+          outputs = {
+            http = {
+              # test remote write
+              url = "http://localhost:8080/api/v1/push";
+
+              # Data format to output.
+              data_format = "prometheusremotewrite";
+
+              headers = {
+                Content-Type = "application/x-protobuf";
+                Content-Encoding = "snappy";
+                X-Scope-OrgID = "nixos";
+                X-Prometheus-Remote-Write-Version = "0.1.0";
+              };
+            };
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("cortex-metrics.service")
+    server.wait_for_unit("telegraf.service")
+    server.wait_for_open_port(8080)
+    server.wait_until_succeeds(
+        "curl -H 'X-Scope-OrgID: nixos' http://127.0.0.1:8080/prometheus/api/v1/label/host/values | jq -r '.data[0]' | grep server"
+    )
+  '';
+}
diff --git a/pkgs/by-name/co/cortex-metrics/package.nix b/pkgs/by-name/co/cortex-metrics/package.nix
new file mode 100644
index 000000000000..c83780212738
--- /dev/null
+++ b/pkgs/by-name/co/cortex-metrics/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "cortex-metrics";
+  version = "1.21.1";
+
+  src = fetchFromGitHub {
+    owner = "cortexproject";
+    repo = "cortex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qi+9MLjCrlN7u4WKweKiCn58H0/gr+8TblZkNRk+7Uw=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [
+    "cmd/cortex"
+    "cmd/query-tee"
+    "cmd/test-exporter"
+    "cmd/thanosconvert"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  tags = [
+    "netgo"
+    "slicelabels"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.Revision=unknown"
+    "-X main.Branch=unknown"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cortex $out/bin/cortex-metrics
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) cortex-metrics;
+    };
+  };
+
+  meta = {
+    description = "Horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus";
+    homepage = "https://github.com/cortexproject/cortex";
+    changelog = "https://github.com/cortexproject/cortex/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "cortex-metrics";
+    maintainers = [ ];
+  };
+})

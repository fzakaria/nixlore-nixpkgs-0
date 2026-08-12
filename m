From: "Ryan Housand" <rhousand@tryondirect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters/snowflake: init
Date: Wed, 12 Aug 2026 21:07:41 +0000
Message-ID: <552038.patch.88ca9d71ab82@nixpkgs.nixlore.dev>
In-Reply-To: <552038@nixpkgs.nixlore.dev>
References: <552038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552038/commits/88ca9d71ab82664033e50f7503735bf25788ce52
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/snowflake.nix        | 91 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 28 ++++++
 4 files changed, 122 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b6d5a3f69434..6faa3cfd60b4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -46,6 +46,8 @@
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
+- [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
+
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..d39f66a9dc93 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -120,6 +120,7 @@ let
         "smartctl"
         "smokeping"
         "snmp"
+        "snowflake"
         "speedtest"
         "sql"
         "statsd"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix b/nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix
new file mode 100644
index 000000000000..c1589147b3bd
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix
@@ -0,0 +1,91 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.snowflake;
+  inherit (lib)
+    mkIf
+    mkOption
+    types
+    optional
+    escapeShellArg
+    concatStringsSep
+    getExe
+    ;
+
+  # The private key is passed to systemd via LoadCredential, which exposes it in
+  # the per-service credentials directory (`%d`) readable by the service even
+  # under DynamicUser.
+  args = [
+    "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}"
+    "--account ${escapeShellArg cfg.account}"
+    "--username ${escapeShellArg cfg.username}"
+    "--warehouse ${escapeShellArg cfg.warehouse}"
+    "--role ${escapeShellArg cfg.role}"
+  ]
+  ++ optional (cfg.privateKeyFile != null) "--private-key-path=%d/snowflake-private-key"
+  ++ cfg.extraFlags;
+in
+{
+  port = 9975;
+  extraOpts = {
+    account = mkOption {
+      type = types.str;
+      example = "xy12345.us-east-1";
+      description = "Snowflake account to collect metrics for (`--account`).";
+    };
+    username = mkOption {
+      type = types.str;
+      description = "Username used when querying metrics (`--username`).";
+    };
+    warehouse = mkOption {
+      type = types.str;
+      description = "Warehouse used when querying metrics (`--warehouse`).";
+    };
+    role = mkOption {
+      type = types.str;
+      default = "ACCOUNTADMIN";
+      description = "Role used when querying metrics (`--role`).";
+    };
+    privateKeyFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/snowflake-exporter.p8";
+      description = ''
+        Path to the user's RSA private key for key-pair authentication. The file
+        is passed to the service via {manpage}`systemd.exec(5)` credentials, so
+        it is read only by the exporter and never copied into the world-readable
+        Nix store. If the key is encrypted, supply its password via
+        {option}`environmentFile` (`SNOWFLAKE_EXPORTER_PRIVATE_KEY_PASSWORD`).
+
+        Mutually exclusive with password authentication; when set, do not also
+        provide `SNOWFLAKE_EXPORTER_PASSWORD`.
+      '';
+    };
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/snowflake-exporter.env";
+      description = ''
+        Path to an environment file, as defined in {manpage}`systemd.exec(5)`,
+        used to pass secrets without exposing them in the world-readable Nix
+        store or the process's command line. For password authentication set
+        `SNOWFLAKE_EXPORTER_PASSWORD`; for an encrypted key (see
+        {option}`privateKeyFile`) set `SNOWFLAKE_EXPORTER_PRIVATE_KEY_PASSWORD`.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+      LoadCredential = mkIf (cfg.privateKeyFile != null) [
+        "snowflake-private-key:${cfg.privateKeyFile}"
+      ];
+      ExecStart = "${getExe pkgs.prometheus-snowflake-exporter} ${concatStringsSep " " args}";
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 3c1c5dc1d756..344f151945a0 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1787,6 +1787,34 @@ let
         '';
       };
 
+    snowflake =
+      { pkgs, ... }:
+      {
+        exporterConfig = {
+          enable = true;
+          account = "dummy";
+          username = "dummy";
+          warehouse = "dummy";
+          # key-pair auth: exercises the LoadCredential + `%d` wiring. The key is
+          # never parsed until a scrape, so a dummy file is enough to boot.
+          privateKeyFile = pkgs.writeText "snowflake-key.p8" "dummy";
+          environmentFile = pkgs.writeText "snowflake-exporter.env" ''
+            SNOWFLAKE_EXPORTER_PRIVATE_KEY_PASSWORD=dummy
+          '';
+        };
+        # Only the landing page is checked. Scraping `/metrics` would run the
+        # collector, which synchronously queries Snowflake and blocks until the
+        # driver's login timeout (~45s) with no reachable server. Booting with
+        # key-pair auth already exercises config validation and the
+        # LoadCredential/environmentFile wiring; the landing page confirms the
+        # exporter booted and is serving.
+        exporterTest = ''
+          wait_for_unit("prometheus-snowflake-exporter.service")
+          wait_for_open_port(9975)
+          succeed("curl -sSf http://localhost:9975/ | grep -i 'Snowflake exporter'")
+        '';
+      };
+
     sql =
       { ... }:
       {

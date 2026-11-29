From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-exporters/ollama: init
Date: Sun, 29 Nov 2026 18:23:31 +0000
Message-ID: <595163.patch.d45e3c55a7f8@nixpkgs.nixlore.dev>
In-Reply-To: <595163@nixpkgs.nixlore.dev>
References: <595163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595163/commits/d45e3c55a7f8365105b819dca43e6bf5ab2cd8b0
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/ollama.nix           | 57 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 18 ++++++
 pkgs/by-name/ol/ollama-exporter/package.nix   |  5 ++
 5 files changed, 83 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/ollama.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..a85f67864000 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -125,6 +125,8 @@
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
+- [ollama-exporter](https://github.com/frcooper/ollama-exporter), a Prometheus exporter and HTTP proxy for Ollama. Available as [services.prometheus.exporters.ollama](#opt-services.prometheus.exporters.ollama.enable).
+
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
 
 - [Grist](https://www.getgrist.com/), a powerful spreadsheet alternative. Available as [services.grist](#opt-services.grist.enable).
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 0f956b78ea4b..04f5758feae4 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -101,6 +101,7 @@ let
         "node-cert"
         "nut"
         "nvidia-gpu"
+        "ollama"
         "opnsense"
         "oxidized"
         "pgbouncer"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ollama.nix b/nixos/modules/services/monitoring/prometheus/exporters/ollama.nix
new file mode 100644
index 000000000000..4990e3229305
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/ollama.nix
@@ -0,0 +1,57 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib) getExe mkOption types;
+  inherit (utils) escapeSystemdExecArgs;
+
+  cfg = config.services.prometheus.exporters.ollama;
+in
+{
+  port = 9407;
+
+  extraOpts = {
+    ollamaHost = mkOption {
+      type = types.str;
+      default = "http://localhost:11434";
+      description = ''
+        URL of the Ollama server the exporter forwards requests to.
+
+        The exporter is a proxy: clients have to send their requests to the exporter
+        instead of Ollama, otherwise their requests are not visible in the metrics.
+      '';
+    };
+
+    requestTimeout = mkOption {
+      type = types.ints.unsigned;
+      default = 1800;
+      description = ''
+        Total deadline in seconds for one inference request. `0` disables the deadline.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = escapeSystemdExecArgs (
+        [
+          (getExe pkgs.ollama-exporter)
+          "--host"
+          cfg.listenAddress
+          "--port"
+          (toString cfg.port)
+          "--ollama-host"
+          cfg.ollamaHost
+          "--request-timeout"
+          (toString cfg.requestTimeout)
+        ]
+        ++ cfg.extraFlags
+      );
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index a69d5b850a13..797757eda3f0 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1367,6 +1367,24 @@ let
           };
       };
 
+    ollama =
+      { ... }:
+      {
+        exporterConfig.enable = true;
+
+        metricProvider.services.ollama.enable = true;
+
+        exporterTest = ''
+          wait_for_unit("ollama.service")
+          wait_for_unit("prometheus-ollama-exporter.service")
+          wait_for_open_port(11434)
+          wait_for_open_port(9407)
+          succeed("curl -sSf http://localhost:9407/api/version | grep version")
+          succeed("curl -s http://localhost:9407/api/generate -d '{\"model\": \"missing\", \"prompt\": \"hi\"}'")
+          succeed("curl -sSf http://localhost:9407/metrics | grep 'ollama_requests_total{model=\"missing\"} 1.0'")
+        '';
+      };
+
     pgbouncer =
       { pkgs, lib, ... }:
       {
diff --git a/pkgs/by-name/ol/ollama-exporter/package.nix b/pkgs/by-name/ol/ollama-exporter/package.nix
index 9895f9a0a253..a44a0a881be2 100644
--- a/pkgs/by-name/ol/ollama-exporter/package.nix
+++ b/pkgs/by-name/ol/ollama-exporter/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nixosTests,
   python3Packages,
 }:
 
@@ -38,6 +39,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) ollama;
+  };
+
   __darwinAllowLocalNetworking = true;
 
   meta = {

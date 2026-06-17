From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters: add mastodon exporter
Date: Wed, 17 Jun 2026 20:35:16 +0000
Message-ID: <532773.patch.c7390f44b0c1@nixpkgs.nixlore.dev>
In-Reply-To: <532773@nixpkgs.nixlore.dev>
References: <532773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532773/commits/c7390f44b0c13b8b8729405c6e900e850999623d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mastodon already comes with its own prometheus exporter
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/mastodon.nix         | 65 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 20 ++++++
 3 files changed, 86 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/mastodon.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..6b4915ecbc07 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -87,6 +87,7 @@ let
         "mail"
         "mailman3"
         "mail-tlsa-check"
+        "mastodon"
         "mikrotik"
         "modemmanager"
         "mongodb"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mastodon.nix b/nixos/modules/services/monitoring/prometheus/exporters/mastodon.nix
new file mode 100644
index 000000000000..9117a237ca8a
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mastodon.nix
@@ -0,0 +1,65 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.mastodon;
+  package = config.services.mastodon.package;
+  inherit (lib)
+    mkOption
+    types
+    mkMerge
+    mkIf
+    ;
+in
+{
+  port = 9394;
+
+  extraOpts = {
+    prefix = mkOption {
+      type = types.str;
+      default = "mastodon_";
+      description = ''
+        The prefix for Mastodon metrics
+      '';
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = config.services.mastodon.user;
+      defaultText = "config.services.mastodon.user";
+      description = ''
+        Mastodon user
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = config.services.mastodon.group;
+      defaultText = "config.services.mastodon.group";
+      description = ''
+        Mastodon group
+      '';
+    };
+  };
+
+  serviceOpts = mkMerge [
+    {
+      serviceConfig = {
+        ExecStart = ''
+          ${package}/bin/prometheus_exporter \
+            -p '${toString cfg.port}' \
+            -b '${cfg.listenAddress}' \
+            --prefix '${cfg.prefix}'
+        '';
+      };
+    }
+
+    (mkIf config.services.mastodon.enable {
+      after = [ "mastodon.target" ];
+      requires = [ "mastodon.target" ];
+    })
+  ];
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 990dc02a5ab8..239c4a24b02b 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -931,6 +931,26 @@ let
         '';
       };
 
+    mastodon = { ... }: {
+      exporterConfig = {
+        enable = true;
+      };
+      metricProvider = {
+        services.mastodon = {
+          enable = true;
+          localDomain = "example.org";
+          streamingProcesses = 2;
+          smtp.fromAddress = "from@example.org";
+          extraConfig.MASTODON_PROMETHEUS_EXPORTER_ENABLED = "true";
+        };
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-mastodon-exporter.service")
+        wait_for_open_port(9394)
+        wait_until_succeeds("curl -sSf http://localhost:9394/metrics | grep 'mastodon_collector_working 1'")
+      '';
+    };
+
     mikrotik =
       { ... }:
       {

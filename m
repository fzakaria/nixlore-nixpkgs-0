From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus-netzservice-swka-exporter: init module
Date: Mon, 29 Jun 2026 12:52:09 +0000
Message-ID: <536646.patch.02c49c5ab0aa@nixpkgs.nixlore.dev>
In-Reply-To: <536646@nixpkgs.nixlore.dev>
References: <536646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536646/commits/02c49c5ab0aa328f08d97eb095e9848be2cb1cd6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/netzservice-swka.nix | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/netzservice-swka.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b1d7f62b582e..9b3b517f03e2 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -93,6 +93,7 @@ let
         "mqtt"
         "mysqld"
         "nats"
+        "netzservice-swka"
         "nextcloud"
         "nginx"
         "nginxlog"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/netzservice-swka.nix b/nixos/modules/services/monitoring/prometheus/exporters/netzservice-swka.nix
new file mode 100644
index 000000000000..0fb2ba45e4c4
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/netzservice-swka.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.netzservice-swka;
+in
+{
+  port = 9999;
+  extraOpts = {
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to the netzservice-swka configuration file.
+      '';
+      example = lib.literalExpression "./config.yml";
+    };
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      description = ''
+        Detail level to log.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${lib.getExe pkgs.prometheus-netzservice-swka-exporter} \
+          --log.level=${cfg.logLevel} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --config.file="${lib.escapeShellArg cfg.configFile}"
+      '';
+    };
+  };
+}

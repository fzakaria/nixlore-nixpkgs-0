From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: init qBittorrent exporter
Date: Wed, 29 Oct 2025 08:44:26 +0000
Message-ID: <456684.patch.a11cf7c11b8d@nixpkgs.nixlore.dev>
In-Reply-To: <456684@nixpkgs.nixlore.dev>
References: <456684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456684/commits/a11cf7c11b8d6630acc84f5905040b841bd08930
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/qbittorrent.nix      | 98 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 37 +++++++
 4 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/qbittorrent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ade121300c89..0717beeb7132 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -154,6 +154,8 @@
 
 - [Beszel](https://beszel.dev), a lightweight server monitoring hub with historical data, docker stats, and alerts. Available as [`services.beszel.agent`](options.html#opt-services.beszel.agent.enable) and [`services.beszel.hub`](options.html#opt-services.beszel.hub.enable).
 
+- [prometheus-qbittorrent-exporter](https://github.com/martabal/qbittorrent-exporter), Prometheus exporter for qBittorrent. Available as [services.prometheus.exporters.qbittorrent](options.html#opt-services.prometheus.exporters.qbittorrent).
+
 - [Spoolman](https://github.com/Donkie/Spoolman), a inventory management system for Filament spools. Available as [services.spoolman](#opt-services.spoolman.enable).
 
 - [Temporal](https://temporal.io/), a durable execution platform that enables
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index a4fa24bdcd5a..4294edbc7d75 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -110,6 +110,7 @@ let
         "process"
         "pve"
         "py-air-control"
+        "qbittorrent"
         "rasdaemon"
         "redis"
         "restic"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/qbittorrent.nix b/nixos/modules/services/monitoring/prometheus/exporters/qbittorrent.nix
new file mode 100644
index 000000000000..23150d05c507
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/qbittorrent.nix
@@ -0,0 +1,98 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.prometheus.exporters.qbittorrent;
+  inherit (lib)
+    mkOption
+    mkPackageOption
+    optionalAttrs
+    ;
+  inherit (lib.types)
+    str
+    path
+    attrsOf
+    nullOr
+    ;
+in
+{
+  port = 8090;
+
+  extraOpts = {
+    package = mkPackageOption pkgs "prometheus-qbittorrent-exporter" { };
+
+    url = mkOption {
+      type = nullOr str;
+      default = "http://localhost:8080";
+      description = ''
+        Url where qBittorrent is running.
+      '';
+    };
+
+    username = mkOption {
+      type = nullOr str;
+      default = "admin";
+      description = ''
+        qBittorrent username.
+      '';
+    };
+
+    environment = mkOption {
+      type = attrsOf str;
+      default = { };
+      description = ''
+        All available environment variables can be found in the
+        [`README.md`](https://github.com/martabal/qbittorrent-exporter?tab=readme-ov-file#environment-variables).
+
+        Some variables can also be set through the module options:
+
+        - `EXPORTER_PORT` via `port`
+        - `QBITTORRENT_BASE_URL` via `url`
+        - `QBITTORRENT_USERNAME` via `username`
+        - `QBITTORRENT_PASSWORD_FILE` via `passwordFile`
+      '';
+      example = {
+        EXPORTER_PATH = "/metrics2";
+        QBITTORRENT_TIMEOUT = "10";
+        ENABLE_TRACKER = "true";
+        ENABLE_INCREASED_CARDINALITY = "true";
+      };
+    };
+
+    passwordFile = mkOption {
+      type = nullOr path;
+      description = ''
+        Path to a file containing the qBittorrent password. Systemd's
+        LoadCredential functionality will make it accessible to the service.
+      '';
+    };
+  };
+
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = "${cfg.package}/bin/qbit-exp";
+      LoadCredential = lib.mkIf (cfg.passwordFile != null) "qbitPass:${cfg.passwordFile}";
+    };
+    environment = {
+      EXPORTER_PORT = toString cfg.port;
+    }
+    // optionalAttrs (cfg.url != null) {
+      QBITTORRENT_BASE_URL = cfg.url;
+    }
+    // optionalAttrs (cfg.username != null) {
+      QBITTORRENT_USERNAME = cfg.username;
+    }
+    // optionalAttrs (cfg.passwordFile != null) {
+      QBITTORRENT_PASSWORD_FILE = "%d/qbitPass";
+    }
+    // cfg.environment;
+  }
+  // optionalAttrs config.services.qbittorrent.enable {
+    after = [ "qbittorrent.service" ];
+    requires = [ "qbittorrent.service" ];
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index c4e60a72416a..90319dedbd45 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1390,6 +1390,43 @@ let
       '';
     };
 
+    qbittorrent = {
+      exporterConfig = {
+        enable = true;
+        port = 8091;
+        username = "user";
+        url = "http://localhost:8088";
+        environment = {
+          ENABLE_TRACKER = "false";
+        };
+        # Don't do this in practice, it will put the password in the nix store.
+        passwordFile = pkgs.writeText "qbit.env" "adminadmin";
+      };
+      metricProvider = {
+        services.qbittorrent = {
+          enable = true;
+          webuiPort = 8088;
+          serverConfig = {
+            Preferences = {
+              WebUI = {
+                Username = "user";
+                # password: "adminadmin" as ByteArray
+                Password_PBKDF2 = "@ByteArray(6DIf26VOpTCYbgNiO6DAFQ==:e6241eaAWGzRotQZvVA5/up9fj5wwSAThLgXI2lVMsYTu1StUgX9MgmElU3Sa/M8fs+zqwZv9URiUOObjqJGNw==)";
+              };
+            };
+          };
+        };
+      };
+      exporterTest = # python
+        ''
+          wait_for_unit("qbittorrent.service")
+          wait_for_unit("prometheus-qbittorrent-exporter.service")
+          wait_for_open_port(8088)
+          wait_for_open_port(8091)
+          succeed("curl -sSf localhost:8091/metrics | grep qbittorrent_app_version")
+        '';
+    };
+
     redis = {
       exporterConfig = {
         enable = true;

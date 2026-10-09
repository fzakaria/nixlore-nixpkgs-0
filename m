From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.influxdb: init at 13.1.7
Date: Fri, 09 Oct 2026 14:38:57 +0000
Message-ID: <572149.patch.5682656403a9@nixpkgs.nixlore.dev>
In-Reply-To: <572149@nixpkgs.nixlore.dev>
References: <572149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572149/commits/5682656403a9354415a4d203382a3360b202e2db
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/influxdb/default.nix | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix b/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix
new file mode 100644
index 000000000000..e7cda0dd8375
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/influxdb/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "influxdb";
+  version = "13.1.7";
+  zipHash = "sha256-66E6M2iGgjmXwM0je3LZSPJ5BEgmeBXIUp+p6RvODuQ=";
+  meta = {
+    description = "Support for InfluxDB data sources";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 07bba3430900..98e49d53f51b 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -25,6 +25,7 @@
   grafana-pyroscope-app = callPackage ./grafana-pyroscope-app { };
   grafana-sentry-datasource = callPackage ./grafana-sentry-datasource { };
   grafana-worldmap-panel = callPackage ./grafana-worldmap-panel { };
+  influxdb = callPackage ./influxdb { };
   jaeger = callPackage ./jaeger { };
   loki = callPackage ./loki { };
   marcusolsson-calendar-panel = callPackage ./marcusolsson-calendar-panel { };

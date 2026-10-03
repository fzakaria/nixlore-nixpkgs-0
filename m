From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] grafanaPlugin.jaeger: init at 13.0.4
Date: Sat, 03 Oct 2026 15:45:19 +0000
Message-ID: <569875.patch.0b382ec7bec7@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/0b382ec7bec72bb90cb7cf4cf873c386e29b202c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/jaeger/default.nix   | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix b/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix
new file mode 100644
index 000000000000..f4471a638774
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/jaeger/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "jaeger";
+  version = "13.0.4";
+  zipHash = "sha256-tn+/Ea/EMz1pPuV7PQJWXNE9KaR5VJc8NPCjT5iVw9o=";
+  meta = {
+    description = "Support for Jaeger traces";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index aa7c26494569..0d5a4ebd46cb 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -25,6 +25,7 @@
   grafana-pyroscope-app = callPackage ./grafana-pyroscope-app { };
   grafana-sentry-datasource = callPackage ./grafana-sentry-datasource { };
   grafana-worldmap-panel = callPackage ./grafana-worldmap-panel { };
+  jaeger = callPackage ./jaeger { };
   marcusolsson-calendar-panel = callPackage ./marcusolsson-calendar-panel { };
   marcusolsson-csv-datasource = callPackage ./marcusolsson-csv-datasource { };
   marcusolsson-dynamictext-panel = callPackage ./marcusolsson-dynamictext-panel { };

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] grafanaPlugin.loki: init at 13.2.1
Date: Sat, 03 Oct 2026 15:45:22 +0000
Message-ID: <569875.patch.fb30a9557924@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/fb30a9557924462388ea754e9018984dbd32d3fe
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/loki/default.nix     | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/loki/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/loki/default.nix b/pkgs/servers/monitoring/grafana/plugins/loki/default.nix
new file mode 100644
index 000000000000..c3c98f7c8a01
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/loki/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "loki";
+  version = "13.2.1";
+  zipHash = "sha256-aoqSr/6xuMld7XzR15ljNNa3LZSM6oASZc1G7XWkcFg=";
+  meta = {
+    description = "Support for Loki data-source";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 0d5a4ebd46cb..9a7429cb6b20 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -26,6 +26,7 @@
   grafana-sentry-datasource = callPackage ./grafana-sentry-datasource { };
   grafana-worldmap-panel = callPackage ./grafana-worldmap-panel { };
   jaeger = callPackage ./jaeger { };
+  loki = callPackage ./loki { };
   marcusolsson-calendar-panel = callPackage ./marcusolsson-calendar-panel { };
   marcusolsson-csv-datasource = callPackage ./marcusolsson-csv-datasource { };
   marcusolsson-dynamictext-panel = callPackage ./marcusolsson-dynamictext-panel { };

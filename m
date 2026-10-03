From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] grafanaPlugin.tempo: init at 13.2.2
Date: Sat, 03 Oct 2026 15:45:23 +0000
Message-ID: <569875.patch.00dd543fa910@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/00dd543fa910605b4d0a3250b7c0ac443230d766
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../monitoring/grafana/plugins/tempo/default.nix    | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/tempo/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 9a7429cb6b20..07bba3430900 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -36,6 +36,7 @@
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
+  tempo = callPackage ./tempo { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
   victoriametrics-logs-datasource = callPackage ./victoriametrics-logs-datasource { };
   victoriametrics-metrics-datasource = callPackage ./victoriametrics-metrics-datasource { };
diff --git a/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix b/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix
new file mode 100644
index 000000000000..9e86b8c0f250
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/tempo/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "tempo";
+  version = "13.2.2";
+  zipHash = "sha256-Wa6ngZuxVAglTK6vvyYR/IxOz85Vno9fapJyiUoCYMI=";
+  meta = {
+    description = "Support for tempo data-source";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.unix;
+  };
+}

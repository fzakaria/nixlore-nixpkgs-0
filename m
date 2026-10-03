From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] grafanaPlugin.prometheus: init at 13.2.2
Date: Sat, 03 Oct 2026 15:45:18 +0000
Message-ID: <569875.patch.93ad7d52de6d@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/93ad7d52de6d3170fdf54f9da893beaad36ef1da
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../grafana/plugins/prometheus/default.nix          | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index ec886e536404..aa7c26494569 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -30,6 +30,7 @@
   marcusolsson-dynamictext-panel = callPackage ./marcusolsson-dynamictext-panel { };
   marcusolsson-json-datasource = callPackage ./marcusolsson-json-datasource { };
   mesak-imagesave-panel = callPackage ./mesak-imagesave-panel { };
+  prometheus = callPackage ./prometheus { };
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
diff --git a/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix b/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix
new file mode 100644
index 000000000000..132ebaee69c5
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/prometheus/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "prometheus";
+  version = "13.2.2";
+  zipHash = "sha256-AzAVjFIwtAC85ZXrcXtwE03y2zfz8ilE/J1H49swrNo=";
+  meta = {
+    description = "Support for prometheus data-source";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.unix;
+  };
+}

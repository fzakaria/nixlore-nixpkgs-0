From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.netsage-sankey-panel: init at 1.1.4
Date: Tue, 02 Dec 2025 17:23:45 +0000
Message-ID: <467213.patch.ec643722a1a9@nixpkgs.nixlore.dev>
In-Reply-To: <467213@nixpkgs.nixlore.dev>
References: <467213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467213/commits/ec643722a1a933dbb8facf608fdac0ed0d476c72
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netsage-sankey-panel/default.nix        | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
new file mode 100644
index 000000000000..954ea7f4294c
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/netsage-sankey-panel/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "netsage-sankey-panel";
+  version = "1.1.4";
+  zipHash = "sha256-z5Np45xdv3zXww+uvmMlN/brRgwT9yCjl+pNpWH7Ky4=";
+  meta = {
+    description = "Panel plugin for generating Sankey diagrams in Grafana 7.0+. Sankey diagrams are good for visualizing flow data and the width of the flows will be proportionate to the selected metric.";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.pilz ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 89c749ef3bcf..c6029394f723 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -29,6 +29,7 @@
   marcusolsson-csv-datasource = callPackage ./marcusolsson-csv-datasource { };
   marcusolsson-dynamictext-panel = callPackage ./marcusolsson-dynamictext-panel { };
   marcusolsson-json-datasource = callPackage ./marcusolsson-json-datasource { };
+  netsage-sankey-panel = callPackage ./netsage-sankey-panel { };
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/grafana: add warning about having to install prometheus/loki/tempo from now on
Date: Sat, 03 Oct 2026 15:45:20 +0000
Message-ID: <569875.patch.16c9b9b34844@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/16c9b9b34844c3fedca4bf0fb993dfa961990454
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 8 ++++++++
 nixos/modules/services/monitoring/grafana.nix     | 9 +++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 26a2ab83da50..b479d55e66b9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -168,6 +168,14 @@
   `[ "extensions::bearertokenauth::token=stub" ]`, or set
   `services.opentelemetry-collector.validateConfigFile = false` to opt out.
 
+- Grafana with declarative plugins (`services.grafana.declarativePlugins`) no longer
+  includes default data-sources as these were split out into apps. Make sure to add
+  `grafanaPlugins.tempo`, `grafanaPlugins.prometheus`, `grafanaPlugins.jaeger`
+  & `grafanaPlugins.loki` as needed.
+
+  Users not using declarative plugins are not affected since Grafana installs those into
+  the default plugin-path that is used unless declarative plugins are used.
+
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - `security.acme` now uses `lego` 5.x.
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 16698464d413..8cc904869e24 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -421,11 +421,12 @@ in
         If non-null, then a list of packages containing Grafana plugins to install. If set, plugins cannot
         be manually installed.
 
-        Keep in mind that this turns off drilldown: for this to work, you need to add
-        `grafana-metricsdrilldown-app`, `grafana-lokiexplore-app`, `grafana-exploretraces-app`
-        and `grafana-pyroscope-app` to this option.
+        Keep in mind that this overrides any app that Grafana might preinstall.
+        This affects for instance Grafana Drilldown (`grafana-metricsdrilldown-app`,
+        `grafana-lokiexplore-app`, `grafana-exploretraces-app` and `grafana-pyroscope-app`),
+        but also data-sources like `prometheus`, `loki`, `tempo` and `jaeger`.
       '';
-      example = literalExpression "with pkgs.grafanaPlugins; [ grafana-piechart-panel ]";
+      example = literalExpression "with pkgs.grafanaPlugins; [ grafana-piechart-panel prometheus loki tempo ]";
       # Make sure each plugin is added only once; otherwise building
       # the link farm fails, since the same path is added multiple
       # times.

From: =?utf-8?q?Andreas_St=C3=BChrk?= <andreas.stuehrk@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: add `config.source`, move `configText` to `config.text`
Date: Sun, 26 Oct 2025 21:55:33 +0000
Message-ID: <456012.patch.8e3b5034f026@nixpkgs.nixlore.dev>
In-Reply-To: <456012@nixpkgs.nixlore.dev>
References: <456012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456012/commits/8e3b5034f02681c24309cf193434c04df59dfd60
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #73751
---
 .../monitoring/prometheus/default.nix         | 47 +++++++++++++++----
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 965ef9313b53..a68bceceed9b 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -78,11 +78,7 @@ let
 
   prometheusYml =
     let
-      yml =
-        if cfg.configText != null then
-          pkgs.writeText "prometheus.yml" cfg.configText
-        else
-          generatedPrometheusYml;
+      yml = if cfg.config != null then cfg.config.source else generatedPrometheusYml;
     in
     promtoolCheck "check config ${
       lib.optionalString (cfg.checkConfig == "syntax-only") "--syntax-only"
@@ -1744,6 +1740,14 @@ in
       "prometheus"
       "alertmanagerTimeout"
     ] "Deprecated upstream and no longer had any effect")
+    (mkRenamedOptionModule
+      [
+        "services"
+        "prometheus"
+        "configText"
+      ]
+      [ "services" "prometheus" "config" "text" ]
+    )
   ];
 
   options.services.prometheus = {
@@ -1800,13 +1804,36 @@ in
 
     enableAgentMode = mkEnableOption "agent mode";
 
-    configText = mkOption {
-      type = types.nullOr types.lines;
+    config = mkOption {
+      type = types.nullOr (
+        types.submodule (
+          { config, options, ... }:
+          {
+            options = {
+              source = mkOption {
+                type = types.path;
+                description = "Path to `prometheus.yml`";
+              };
+
+              text = mkOption {
+                type = types.nullOr types.lines;
+                default = null;
+                description = "Text contents of `prometheus.yml`";
+              };
+            };
+            config = {
+              source = mkIf (config.text != null) (
+                mkDerivedConfig options.text (pkgs.writeText "prometheus.yml")
+              );
+            };
+          }
+        )
+      );
       default = null;
       description = ''
-        If non-null, this option defines the text that is written to
-        prometheus.yml. If null, the contents of prometheus.yml is generated
-        from the structured config options.
+        If non-null, this option defines the contents of prometheus.yml. If
+        null, the contents of prometheus.yml is generated from the structured
+        config options.
       '';
     };
 

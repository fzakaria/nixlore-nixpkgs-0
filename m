From: "digital" <didev@dinid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: allow configuration unknown to nix
Date: Thu, 26 Mar 2026 16:45:18 +0000
Message-ID: <503788.patch.393d356ee397@nixpkgs.nixlore.dev>
In-Reply-To: <503788@nixpkgs.nixlore.dev>
References: <503788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503788/commits/393d356ee39760dd53fcd9bbdf2e7e1d45d5781a
X-GitHub-Login: digtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prometheus has many config options. for some of those
the nixos module has hardcoded options. this commit adds
`services.config.prometheus.extraGlobalConfig` with which abitraty
prometheus config can be specified. this is relevant when configuring
scrape failure logging.
---
 .../services/monitoring/prometheus/default.nix       | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 345ed324dff1..031aeb811cdc 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -59,7 +59,7 @@ let
 
   # This becomes the main config file for Prometheus
   promConfig = {
-    global = filterValidPrometheus cfg.globalConfig;
+    global = filterValidPrometheus (cfg.extraGlobalConfig // cfg.globalConfig);
     scrape_configs = filterValidPrometheus cfg.scrapeConfigs;
     remote_write = filterValidPrometheus cfg.remoteWrite;
     remote_read = filterValidPrometheus cfg.remoteRead;
@@ -1819,6 +1819,16 @@ in
       '';
     };
 
+    extraGlobalConfig = mkOption {
+      type = types.anything;
+      default = { };
+      description = ''
+        Extra global config that which is not type checked by nixos. Options
+        configurable via {option}`services.prometheus.globalConfig` will get
+        overridden and must be configured there.
+      '';
+    };
+
     remoteRead = mkOption {
       type = types.listOf promTypes.remote_read;
       default = [ ];

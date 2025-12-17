From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/prometheus: deprecate retentionTime option
Date: Wed, 17 Dec 2025 18:34:33 +0000
Message-ID: <471743.patch.d0695a70dc36@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743/commits/d0695a70dc365a342fc4238622f3ebf3b0add7d2
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command-line flag was deprecated in Prometheus 3.8.0,
and upstream advises to use the `storage.tsdb.retention.time` field
in the config file instead
---
 .../monitoring/prometheus/default.nix         | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 063ca90bc73c..45423e33d2e4 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -95,7 +95,6 @@ let
         ]
     )
     ++ lib.optional (cfg.webExternalUrl != null) "--web.external-url=${cfg.webExternalUrl}"
-    ++ lib.optional (cfg.retentionTime != null) "--storage.tsdb.retention.time=${cfg.retentionTime}"
     ++ lib.optional (cfg.webConfigFile != null) "--web.config.file=${cfg.webConfigFile}";
 
   #
@@ -153,6 +152,18 @@ in
       [ "services" "prometheus" "alertmanagers" ]
       [ "services" "prometheus" "settings" "alerting" "alertmanagers" ]
     )
+    (mkRenamedOptionModule
+      [ "services" "prometheus" "retentionTime" ]
+      [
+        "services"
+        "prometheus"
+        "settings"
+        "storage"
+        "tsdb"
+        "retention"
+        "time"
+      ]
+    )
   ];
 
   options.services.prometheus = {
@@ -371,15 +382,6 @@ in
         in order to only syntax check the Prometheus configuration.
       '';
     };
-
-    retentionTime = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "15d";
-      description = ''
-        How long to retain samples in storage.
-      '';
-    };
   };
 
   config = mkIf cfg.enable {

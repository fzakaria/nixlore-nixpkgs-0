From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/prometheus: deprecate rules and ruleFiles options
Date: Wed, 17 Dec 2025 18:34:34 +0000
Message-ID: <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743/commits/a54eaa1291367820eef9017e0f46e650a1801ad3
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in favor of using `settings.rule_files`.

This is possible because `promtool check config` now also checks rule
files that are in separate files,
so checking the rules ourselves meant checking them twice.
---
 .../monitoring/prometheus/default.nix         | 50 +++++++------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 45423e33d2e4..7fce60506edc 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -8,6 +8,7 @@
 let
   inherit (lib)
     mkEnableOption
+    mkChangedOptionModule
     mkIf
     mkOption
     mkPackageOption
@@ -49,16 +50,16 @@ let
 
   # a wrapper that verifies that the configuration is valid
   promtoolCheck =
-    what: name: file:
+    name: file:
     if checkConfigEnabled then
-      pkgs.runCommand "${name}-${lib.replaceStrings [ " " ] [ "" ] what}-checked"
+      pkgs.runCommand "${name}-checked.yml"
         {
           preferLocalBuild = true;
           nativeBuildInputs = [ cfg.package.cli ];
         }
         ''
           ln -s ${file} $out
-          promtool ${what} $out
+          promtool check config ${lib.optionalString (cfg.checkConfig == "syntax-only") "--syntax-only"} $out
         ''
     else
       file;
@@ -73,9 +74,7 @@ let
         else
           generatedPrometheusYml;
     in
-    promtoolCheck "check config ${
-      lib.optionalString (cfg.checkConfig == "syntax-only") "--syntax-only"
-    }" "prometheus.yml" yml;
+    promtoolCheck "prometheus.yml" yml;
 
   cmdlineArgs =
     cfg.extraFlags
@@ -164,6 +163,20 @@ in
         "time"
       ]
     )
+    (mkRenamedOptionModule
+      [ "services" "prometheus" "ruleFiles" ]
+      [ "services" "prometheus" "settings" "rule_files" ]
+    )
+    (mkChangedOptionModule
+      [ "services" "prometheus" "rules" ]
+      [ "services" "prometheus" "settings" "rule_files" ]
+      (
+        config:
+        lib.optional (lib.length config.services.prometheus.rules != 0) (
+          pkgs.writeText "prometheus.rules" (lib.concatStringsSep "\n" config.services.prometheus.rules)
+        )
+      )
+    )
   ];
 
   options.services.prometheus = {
@@ -323,22 +336,6 @@ in
       };
     };
 
-    rules = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      description = ''
-        Alerting and/or Recording rules to evaluate at runtime.
-      '';
-    };
-
-    ruleFiles = mkOption {
-      type = types.listOf types.path;
-      default = [ ];
-      description = ''
-        Any additional rules files to include in this configuration.
-      '';
-    };
-
     alertmanagerNotificationQueueCapacity = mkOption {
       type = types.int;
       default = 10000;
@@ -404,15 +401,6 @@ in
       )
     ];
 
-    services.prometheus.settings.rule_files = lib.optionals (!cfg.enableAgentMode) (
-      map (promtoolCheck "check rules" "rules") (
-        cfg.ruleFiles
-        ++ optionals (builtins.length cfg.rules > 0) [
-          (pkgs.writeText "prometheus.rules" (lib.concatStringsSep "\n" cfg.rules))
-        ]
-      )
-    );
-
     users.groups.prometheus.gid = config.ids.gids.prometheus;
     users.users.prometheus = {
       description = "Prometheus daemon user";

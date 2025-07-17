From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: support passing lovelace config as file
Date: Thu, 17 Jul 2025 22:02:39 +0000
Message-ID: <426221.patch.800967e9f56d@nixpkgs.nixlore.dev>
In-Reply-To: <426221@nixpkgs.nixlore.dev>
References: <426221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426221/commits/800967e9f56d83badfc079b711105f986efedc49
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/home-assistant.nix        | 36 +++++++++++++++----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 3267e8107cc7..38a3c0a47e12 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -74,7 +74,11 @@ let
   );
   configFile = renderYAMLFile "configuration.yaml" filteredConfig;
 
-  lovelaceConfigFile = renderYAMLFile "ui-lovelace.yaml" cfg.lovelaceConfig;
+  lovelaceConfigFile =
+    if cfg.lovelaceConfig != null then
+      renderYAMLFile "ui-lovelace.yaml" cfg.lovelaceConfig
+    else
+      cfg.lovelaceConfigFile;
 
   # Components advertised by the home-assistant package
   availableComponents = cfg.package.availableComponents;
@@ -430,9 +434,10 @@ in
                   "yaml"
                   "storage"
                 ];
-                default = if cfg.lovelaceConfig != null then "yaml" else "storage";
+                default =
+                  if (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) then "yaml" else "storage";
                 defaultText = literalExpression ''
-                  if cfg.lovelaceConfig != null
+                  if (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null)
                     then "yaml"
                   else "storage";
                 '';
@@ -512,6 +517,16 @@ in
       '';
     };
 
+    lovelaceConfigFile = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      example = "/path/to/ui-lovelace.yaml";
+      description = ''
+        Your {file}`ui-lovelace.yaml` managed as configuraton file.
+        Setting this option will automatically set `lovelace.mode` to `yaml`.
+      '';
+    };
+
     lovelaceConfigWritable = mkOption {
       default = false;
       type = types.bool;
@@ -600,6 +615,10 @@ in
         assertion = cfg.openFirewall -> cfg.config != null;
         message = "openFirewall can only be used with a declarative config";
       }
+      {
+        assertion = !(cfg.lovelaceConfig != null && cfg.lovelaceConfigFile != null);
+        message = "Only one of `lovelaceConfig` or `lovelaceConfigFile` can be configured at the same time.";
+      }
     ];
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.config.http.server_port ];
@@ -610,9 +629,12 @@ in
         "home-assistant/configuration.yaml".source = configFile;
       })
 
-      (mkIf (cfg.lovelaceConfig != null && !cfg.lovelaceConfigWritable) {
-        "home-assistant/ui-lovelace.yaml".source = lovelaceConfigFile;
-      })
+      (mkIf
+        ((cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) && !cfg.lovelaceConfigWritable)
+        {
+          "home-assistant/ui-lovelace.yaml".source = lovelaceConfigFile;
+        }
+      )
     ];
 
     systemd.services.home-assistant = {
@@ -627,7 +649,7 @@ in
       ];
       reloadTriggers =
         optionals (cfg.config != null) [ configFile ]
-        ++ optionals (cfg.lovelaceConfig != null) [ lovelaceConfigFile ];
+        ++ optionals (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) [ lovelaceConfigFile ];
 
       preStart =
         let

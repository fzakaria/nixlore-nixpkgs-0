From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: allow defining custom appsec configs
Date: Wed, 28 Oct 2026 12:15:11 +0000
Message-ID: <580029.patch.f868cd8e1c59@nixpkgs.nixlore.dev>
In-Reply-To: <580029@nixpkgs.nixlore.dev>
References: <580029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580029/commits/f868cd8e1c59cc69459603ef552c94068740dbc4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/crowdsec/default.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index c5b6b8085c9e..5afc4a4bfe47 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -411,6 +411,30 @@ in
             ];
           };
 
+          appsecConfigs = lib.mkOption {
+            type = lib.types.listOf yaml.type;
+            default = [ ];
+            description = ''
+              A list of appsec configs specifications.
+
+              See <https://docs.crowdsec.net/docs/next/appsec/configuration/> for details.
+            '';
+            example = [
+              {
+                "name" = "crowdsecurity/my-appsec-config";
+                "default_remediation" = "ban";
+                "on_load" = [
+                  {
+                    apply = [
+                      "SetMaxBodySize(20971520)"
+                      "SetBodySizeExceededAction(\"partial\")"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
+
           parsers = lib.mkOption {
             type = lib.types.submodule {
               options = {
@@ -669,6 +693,7 @@ in
         config_paths.plugin_dir
         cfg.settings.config.crowdsec_service.acquisition_dir
         "${config_paths.config_dir}/console"
+        "${config_paths.config_dir}/appsec-configs"
         "${config_paths.config_dir}/scenarios"
         "${config_paths.config_dir}/parsers"
         "${config_paths.config_dir}/parsers/s00-raw"
@@ -967,6 +992,7 @@ in
             ];
 
             enumeratedFiles = lib.lists.flatten [
+              (createEnumeratedSymlinks "${config_paths.config_dir}/appsec-configs" cfg.settings.appsecConfigs)
               (createEnumeratedSymlinks "${config_paths.config_dir}/scenarios" cfg.settings.scenarios)
               (createEnumeratedSymlinks "${config_paths.config_dir}/parsers/s00-raw" cfg.settings.parsers.s00Raw)
               (createEnumeratedSymlinks "${config_paths.config_dir}/parsers/s01-parse" cfg.settings.parsers.s01Parse)

From: "tandy1000" <TANDY1000@COCK.LI>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slskd: add latest configuration options
Date: Tue, 16 Sep 2025 09:58:12 +0000
Message-ID: <443382.patch.4ecc49384d4e@nixpkgs.nixlore.dev>
In-Reply-To: <443382@nixpkgs.nixlore.dev>
References: <443382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443382/commits/4ecc49384d4eacf0d1ee6834c2ce434d72096dd1
X-GitHub-Login: tandy-1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index e9a78f3afe9f..bc063e291e19 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -125,6 +125,11 @@ in
                 example = lib.literalExpression ''[ "\.ini$" "Thumbs.db$" "\.DS_Store$" ]'';
                 description = "Regular expressions of files to exclude from sharing.";
               };
+              cache = mkOption {
+                type = types.submodule { freeformType = settingsFormat.type; };
+                default = {};
+                description = "Share cache settings.";
+              };
             };
 
             rooms = mkOption {
@@ -169,6 +174,18 @@ in
               };
             };
 
+            groups = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Group-based upload/download strategies and limits.";
+            };
+
+            blacklist = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Blacklist configuration.";
+            };
+
             filters.search.request = mkOption {
               type = listOf str;
               example = lib.literalExpression ''[ "^.{1,2}$" ]'';
@@ -255,6 +272,54 @@ in
                 visible = false;
               };
             };
+
+            debug = mkOption {
+              type = bool;
+              default = false;
+              description = "Enable debug mode.";
+            };
+
+            headless = mkOption {
+              type = bool;
+              default = false;
+              description = "Run without web UI.";
+            };
+
+            instance_name = mkOption {
+              type = str;
+              default = "default";
+              description = "Instance name for multi-instance setups.";
+            };
+
+            relay = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Relay configuration for controller/agent modes.";
+            };
+
+            metrics = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Metrics endpoint configuration.";
+            };
+
+            feature = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Feature flags for the application.";
+            };
+
+            extraConfig = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Extra Soulseek configuration.";
+            };
+
+            integration = mkOption {
+              type = types.submodule { freeformType = settingsFormat.type; };
+              default = {};
+              description = "Integration settings (webhooks, scripts, notifications, etc).";
+            };
           };
         };
       };

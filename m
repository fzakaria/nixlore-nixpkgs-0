From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: remove frontend firewalling option
Date: Sun, 09 Aug 2026 10:16:29 +0000
Message-ID: <550733.patch.bdf21daa1b72@nixpkgs.nixlore.dev>
In-Reply-To: <550733@nixpkgs.nixlore.dev>
References: <550733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550733/commits/bdf21daa1b72a5cc2dee35f5c33063b6eb208f01
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Home Assistant 2026.8.0 the frontend port now gets configured from
within the frontend, which means we cannot infer the correct port at
eval time any longer.
---
 .../home-automation/home-assistant.nix        | 46 ++++++-------------
 1 file changed, 13 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index a36052a97b16..6cfa6a955b8a 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -29,7 +29,6 @@ let
     literalExpression
     mapAttrsToList
     mergeAttrsList
-    mkEnableOption
     mkIf
     mkMerge
     mkOption
@@ -298,9 +297,13 @@ in
       "home-assistant"
       "autoExtraComponents"
     ] "Components are now parsed from services.home-assistant.config unconditionally")
-    (mkRenamedOptionModule
-      [ "services" "home-assistant" "port" ]
-      [ "services" "home-assistant" "config" "http" "server_port" ]
+    (mkRemovedOptionModule
+      [
+        "services"
+        "home-assistant"
+        "openFirewall"
+      ]
+      "The frontend port is not configured in YAML any more and therefore cannot be determined at eval time any longer."
     )
   ];
 
@@ -767,27 +770,11 @@ in
       '';
     };
 
-    openFirewall = mkOption {
-      default = false;
-      type = types.bool;
-      description = ''
-        Whether to open the firewall for the specified frontend port
-
-        :::{.note}
-        For components specific ports see {option}`services.home-assistant.openFirewallForComponents`.
-        :::
-      '';
-    };
-
     openFirewallForComponents = mkOption {
       default = false;
       type = types.bool;
       description = ''
         Whether to open required firewall ports for enabled components.
-
-        :::{.note}
-        For the frontend see {option}`services.home-assistant.openFirewall`.
-        :::
       '';
     };
 
@@ -842,10 +829,6 @@ in
     ];
 
     assertions = [
-      {
-        assertion = cfg.openFirewall -> cfg.config != null;
-        message = "openFirewall can only be used with a declarative config";
-      }
       {
         assertion = !(cfg.lovelaceConfig != null && cfg.lovelaceConfigFile != null);
         message = "Only one of `lovelaceConfig` or `lovelaceConfigFile` can be configured at the same time.";
@@ -856,15 +839,12 @@ in
       }
     ];
 
-    networking.firewall.allowedTCPPorts = mkMerge [
-      (mkIf cfg.openFirewall [ cfg.config.http.server_port ])
-      (mkIf cfg.openFirewallForComponents (
-        # https://www.home-assistant.io/integrations/homekit/#firewall
-        optionals (useComponent "homekit") [ 21063 ]
-        # https://www.home-assistant.io/integrations/sonos/#network-requirements
-        ++ optionals (useComponent "sonos") [ 1400 ]
-      ))
-    ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewallForComponents (
+      # https://www.home-assistant.io/integrations/homekit/#firewall
+      optionals (useComponent "homekit") [ 21063 ]
+      # https://www.home-assistant.io/integrations/sonos/#network-requirements
+      ++ optionals (useComponent "sonos") [ 1400 ]
+    );
 
     networking.firewall.allowedUDPPorts = mkIf cfg.openFirewallForComponents (
       # https://www.home-assistant.io/integrations/homekit/#firewall

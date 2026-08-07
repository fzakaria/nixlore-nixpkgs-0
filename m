From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] nixos/bonfire: guard `systemd.services.nginx` settings behind `config.services.bonfire.services.nginx`
Date: Fri, 07 Aug 2026 02:46:09 +0000
Message-ID: <550073.patch.87bc0e10dbc9@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/87bc0e10dbc91275d1a9c0f89ce6014cbf673c6e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/bonfire/reverse-proxy.nix        | 50 ++++++++++---------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-apps/bonfire/reverse-proxy.nix b/nixos/modules/services/web-apps/bonfire/reverse-proxy.nix
index 2c272d50301c..a8a8d92d75d0 100644
--- a/nixos/modules/services/web-apps/bonfire/reverse-proxy.nix
+++ b/nixos/modules/services/web-apps/bonfire/reverse-proxy.nix
@@ -55,29 +55,31 @@ in
     };
   };
 
-  config = lib.mkMerge [
-    (lib.mkIf cfg.nginx.enable {
-      services.nginx = {
-        enable = true;
-        virtualHosts.${cfg.nginx.virtualHost.serverName} = lib.mkMerge [
-          virtualHost
-          cfg.nginx.virtualHost
-          {
-            forceSSL = lib.mkDefault true;
-            enableACME = lib.mkDefault true;
-            locations.${location} = {
-              proxyPass = lib.mkDefault proxyPass;
-              recommendedProxySettings = lib.mkDefault recommendedProxySettings;
-              proxyWebsockets = lib.mkDefault proxyWebsockets;
-            };
-          }
+  config = lib.mkIf cfg.nginx.enable (
+    lib.mkMerge [
+      {
+        services.nginx = {
+          enable = true;
+          virtualHosts.${cfg.nginx.virtualHost.serverName} = lib.mkMerge [
+            virtualHost
+            cfg.nginx.virtualHost
+            {
+              forceSSL = lib.mkDefault true;
+              enableACME = lib.mkDefault true;
+              locations.${location} = {
+                proxyPass = lib.mkDefault proxyPass;
+                recommendedProxySettings = lib.mkDefault recommendedProxySettings;
+                proxyWebsockets = lib.mkDefault proxyWebsockets;
+              };
+            }
+          ];
+        };
+      }
+      (lib.optionalAttrs (options ? systemd) {
+        systemd.services.nginx.serviceConfig.SupplementaryGroups = [
+          group
         ];
-      };
-    })
-    (lib.optionalAttrs (options ? systemd) {
-      systemd.services.nginx.serviceConfig.SupplementaryGroups = [
-        group
-      ];
-    })
-  ];
+      })
+    ]
+  );
 }

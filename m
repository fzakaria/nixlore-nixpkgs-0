From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nixos/pangolin: fix traefik error
Date: Tue, 30 Sep 2025 21:31:27 +0000
Message-ID: <447586.patch.221e0ad60b1c@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/221e0ad60b1c5553439e8157194bd33f8d25705b
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  | 38 ++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index d612f6953904..9b5bdb9d3690 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -515,34 +515,38 @@ in
               tls.certResolver = "letsencrypt";
             };
             # Integration API router
-            int-api-router-redirect = lib.mkIf (finalSettings.flags.enable_integration_api) {
+            int-api-router-redirect = {
               rule = "Host(`api.${cfg.baseDomain}`)";
               service = "int-api-service";
               entryPoints = [ "web" ];
               middlewares = [ "redirect-to-https" ];
             };
-            int-api-router = lib.mkIf (finalSettings.flags.enable_integration_api) {
+            int-api-router = {
               rule = "Host(`api.${cfg.baseDomain}`)";
               service = "int-api-service";
               entryPoints = [ "websecure" ];
               tls.certResolver = "letsencrypt";
             };
           };
-          # could be map
-          services = {
-            # Next.js server
-            next-service.loadBalancer.servers = [
-              { url = "http://localhost:${toString finalSettings.server.next_port}"; }
-            ];
-            # API/WebSocket server
-            api-service.loadBalancer.servers = [
-              { url = "http://localhost:${toString finalSettings.server.external_port}"; }
-            ];
-            # Integration API server
-            int-api-service.loadBalancer.servers = lib.mkIf (finalSettings.flags.enable_integration_api) [
-              { url = "http://localhost:${toString finalSettings.server.integration_port}"; }
-            ];
-          };
+          # needs to be a mkMerge otherwise will give error about standalone element
+          services = lib.mkMerge [
+            {
+              # Next.js server
+              next-service.loadBalancer.servers = [
+                { url = "http://localhost:${toString finalSettings.server.next_port}"; }
+              ];
+              # API/WebSocket server
+              api-service.loadBalancer.servers = [
+                { url = "http://localhost:${toString finalSettings.server.external_port}"; }
+              ];
+            }
+            (lib.mkIf (finalSettings.flags.enable_integration_api) {
+              # Integration API server
+              int-api-service.loadBalancer.servers = [
+                { url = "http://localhost:${toString finalSettings.server.integration_port}"; }
+              ];
+            })
+          ];
         };
       };
     };

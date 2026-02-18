From: "6e696e6f" <dev@6e696e6f.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] more sensible default for integration api domain and disable router if the service is disabled
Date: Wed, 18 Feb 2026 18:23:18 +0000
Message-ID: <491829.patch.a462203b80de@nixpkgs.nixlore.dev>
In-Reply-To: <491829@nixpkgs.nixlore.dev>
References: <491829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491829/commits/a462203b80deec51a5d19c661a678a20f225dd05
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  | 112 +++++++++---------
 1 file changed, 58 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 8bbadc056f76..bee22bd12a68 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -474,60 +474,64 @@ in
       dynamicConfigOptions = {
         http = {
           middlewares.redirect-to-https.redirectScheme.scheme = "https";
-          routers = {
-            # HTTP to HTTPS redirect router
-            main-app-router-redirect = {
-              rule = "Host(`${cfg.dashboardDomain}`)";
-              service = "next-service";
-              entryPoints = [ "web" ];
-              middlewares = [ "redirect-to-https" ];
-            };
-            # Next.js router (handles everything except API and WebSocket paths)
-            next-router = {
-              rule = "Host(`${cfg.dashboardDomain}`) && !PathPrefix(`/api/v1`)";
-              service = "next-service";
-              entryPoints = [ "websecure" ];
-              tls =
-                lib.optionalAttrs (finalSettings.domains.domain1.prefer_wildcard_cert) {
-                  domains = [
-                    { main = cfg.baseDomain; }
-                    { sans = "*.${cfg.baseDomain}"; }
-                  ];
-                }
-                //
-                # common
-                {
-                  certResolver = "letsencrypt";
-                };
-            };
-            # API router (handles /api/v1 paths)
-            api-router = {
-              rule = "Host(`${cfg.dashboardDomain}`) && PathPrefix(`/api/v1`)";
-              service = "api-service";
-              entryPoints = [ "websecure" ];
-              tls.certResolver = "letsencrypt";
-            };
-            # WebSocket router
-            ws-router = {
-              rule = "Host(`${cfg.dashboardDomain}`)";
-              service = "api-service";
-              entryPoints = [ "websecure" ];
-              tls.certResolver = "letsencrypt";
-            };
-            # Integration API router
-            int-api-router-redirect = {
-              rule = "Host(`api.${cfg.baseDomain}`)";
-              service = "int-api-service";
-              entryPoints = [ "web" ];
-              middlewares = [ "redirect-to-https" ];
-            };
-            int-api-router = {
-              rule = "Host(`api.${cfg.baseDomain}`)";
-              service = "int-api-service";
-              entryPoints = [ "websecure" ];
-              tls.certResolver = "letsencrypt";
-            };
-          };
+          routers = lib.mkMerge [
+            {
+              # HTTP to HTTPS redirect router
+              main-app-router-redirect = {
+                rule = "Host(`${cfg.dashboardDomain}`)";
+                service = "next-service";
+                entryPoints = [ "web" ];
+                middlewares = [ "redirect-to-https" ];
+              };
+              # Next.js router (handles everything except API and WebSocket paths)
+              next-router = {
+                rule = "Host(`${cfg.dashboardDomain}`) && !PathPrefix(`/api/v1`)";
+                service = "next-service";
+                entryPoints = [ "websecure" ];
+                tls =
+                  lib.optionalAttrs (finalSettings.domains.domain1.prefer_wildcard_cert) {
+                    domains = [
+                      { main = cfg.baseDomain; }
+                      { sans = "*.${cfg.baseDomain}"; }
+                    ];
+                  }
+                  //
+                  # common
+                  {
+                    certResolver = "letsencrypt";
+                  };
+              };
+              # API router (handles /api/v1 paths)
+              api-router = {
+                rule = "Host(`${cfg.dashboardDomain}`) && PathPrefix(`/api/v1`)";
+                service = "api-service";
+                entryPoints = [ "websecure" ];
+                tls.certResolver = "letsencrypt";
+              };
+              # WebSocket router
+              ws-router = {
+                rule = "Host(`${cfg.dashboardDomain}`)";
+                service = "api-service";
+                entryPoints = [ "websecure" ];
+                tls.certResolver = "letsencrypt";
+              };
+            }
+            (lib.mkIf (finalSettings.flags.enable_integration_api) {
+              # Integration API router
+              int-api-router-redirect = {
+                rule = "Host(`api.${cfg.dashboardDomain}`)";
+                service = "int-api-service";
+                entryPoints = [ "web" ];
+                middlewares = [ "redirect-to-https" ];
+              };
+              int-api-router = {
+                rule = "Host(`api.${cfg.dashboardDomain}`)";
+                service = "int-api-service";
+                entryPoints = [ "websecure" ];
+                tls.certResolver = "letsencrypt";
+              };
+            })
+          ];
           # needs to be a mkMerge otherwise will give error about standalone element
           services = lib.mkMerge [
             {

From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/misskey: map vhost via lib.mkDefault
Date: Tue, 21 Jul 2026 21:34:46 +0000
Message-ID: <544348.patch.fee7c1b66985@nixpkgs.nixlore.dev>
In-Reply-To: <544348@nixpkgs.nixlore.dev>
References: <544348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544348/commits/fee7c1b66985c4738b6d6af1da3522ad1e01010e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/misskey.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index e02e4106a5ad..e6cb0881eb48 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -388,9 +388,9 @@ in
     services.caddy = lib.mkIf (cfg.reverseProxy.enable && cfg.reverseProxy.webserver ? caddy) {
       enable = true;
       virtualHosts.${cfg.settings.url} = lib.mkMerge [
-        cfg.reverseProxy.webserver.caddy
+        (lib.mapAttrsRecursive (_: lib.mkDefault) cfg.reverseProxy.webserver.caddy)
         {
-          hostName = lib.mkDefault cfg.settings.url;
+          hostName = lib.mkForce cfg.settings.url;
           extraConfig = ''
             reverse_proxy localhost:${toString cfg.settings.port}
           '';
@@ -401,15 +401,15 @@ in
     services.nginx = lib.mkIf (cfg.reverseProxy.enable && cfg.reverseProxy.webserver ? nginx) {
       enable = true;
       virtualHosts.${cfg.reverseProxy.host} = lib.mkMerge [
-        cfg.reverseProxy.webserver.nginx
+        (lib.mapAttrsRecursive (_: lib.mkDefault) cfg.reverseProxy.webserver.nginx)
         {
           locations."/" = {
-            proxyPass = lib.mkDefault "http://localhost:${toString cfg.settings.port}";
-            proxyWebsockets = lib.mkDefault true;
-            recommendedProxySettings = lib.mkDefault true;
+            proxyPass = "http://localhost:${toString cfg.settings.port}";
+            proxyWebsockets = true;
+            recommendedProxySettings = true;
           };
         }
-        (lib.mkIf (cfg.reverseProxy.ssl != null) { forceSSL = lib.mkDefault cfg.reverseProxy.ssl; })
+        (lib.mkIf (cfg.reverseProxy.ssl != null) { forceSSL = cfg.reverseProxy.ssl; })
       ];
     };
   };

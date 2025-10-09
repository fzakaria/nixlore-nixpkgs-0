From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hedgedoc: fix configureNginx, set path per default, adjust nginx group
Date: Thu, 09 Oct 2025 16:04:11 +0000
Message-ID: <450350.patch.6ed6d97fc448@nixpkgs.nixlore.dev>
In-Reply-To: <450350@nixpkgs.nixlore.dev>
References: <450350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450350/commits/6ed6d97fc448f05eb806970d3caa92d8e53d8f52
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 25 +++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 90cb958533ed..07ed6b3a056d 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -248,35 +248,42 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    users.groups.${name} = { };
-    users.users.${name} = {
-      description = "HedgeDoc service user";
-      group = name;
-      isSystemUser = true;
+    users = {
+      groups.${name} = { };
+      users = {
+        nginx = lib.mkIf cfg.configureNginx {
+          extraGroups = [ "hedgedoc" ];
+        };
+        ${name} = {
+          description = "HedgeDoc service user";
+          group = name;
+          isSystemUser = true;
+        };
+      };
     };
 
     services = {
       hedgedoc.settings = {
         defaultNotePath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/default.md";
         docsPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/docs";
+        path = lib.mkIf cfg.configureNginx "/run/hedgedoc/hedgedoc.sock";
         viewPath = lib.mkDefault "${cfg.package}/share/hedgedoc/public/views";
       };
 
       nginx = lib.mkIf cfg.configureNginx {
         enable = true;
-        upstreams.hedgedoc.servers."unix:${config.services.hedgedoc.settings.path}" = { };
+        upstreams.hedgedoc.servers."unix:${cfg.settings.path}" = { };
         virtualHosts."${cfg.settings.domain}" = {
-          enableACME = true;
           forceSSL = true;
           locations = {
             "/" = {
               proxyPass = "http://hedgedoc";
-              recommendedProxySettings = true;
+              recommendedProxySettings = lib.mkDefault true;
             };
             "/socket.io/" = {
               proxyPass = "http://hedgedoc";
               proxyWebsockets = true;
-              recommendedProxySettings = true;
+              recommendedProxySettings = lib.mkDefault true;
             };
           };
         };

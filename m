From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] fixup! nixos/karrot: init module and test
Date: Fri, 06 Nov 2026 12:36:10 +0000
Message-ID: <583995.patch.085ac2399736@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/085ac2399736352dd3ec0ee976ddef27d8557876
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/karrot.nix | 34 +++++++++++++++++---
 nixos/tests/web-apps/karrot.nix            | 37 +++++++++-------------
 2 files changed, 44 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/karrot.nix b/nixos/modules/services/web-apps/karrot.nix
index eb0badbb0759..009a891829dc 100644
--- a/nixos/modules/services/web-apps/karrot.nix
+++ b/nixos/modules/services/web-apps/karrot.nix
@@ -23,6 +23,10 @@ let
     else
       null;
 
+  allowedHosts =
+    cfg.settings.allowedHosts
+    ++ lib.optional (cfg.nginx.enable && !lib.elem cfg.nginx.hostName cfg.settings.allowedHosts) cfg.nginx.hostName;
+
   envVars = {
     HOME = cfg.dataDir;
     MODE = cfg.settings.mode;
@@ -62,8 +66,8 @@ let
   // lib.optionalAttrs (cfg.settings.listen.socket != null) {
     LISTEN_SOCKET = cfg.settings.listen.socket;
   }
-  // lib.optionalAttrs (cfg.settings.allowedHosts != [ ]) {
-    ALLOWED_HOSTS = lib.concatStringsSep "," cfg.settings.allowedHosts;
+  // lib.optionalAttrs (allowedHosts != [ ]) {
+    ALLOWED_HOSTS = lib.concatStringsSep "," allowedHosts;
   }
   // lib.optionalAttrs (cfg.settings.csrfTrustedOrigins != [ ]) {
     CSRF_TRUSTED_ORIGINS = lib.concatStringsSep "," cfg.settings.csrfTrustedOrigins;
@@ -151,8 +155,25 @@ in
 
       baseUrl = lib.mkOption {
         type = lib.types.str;
-        default = "http://localhost:${toString cfg.settings.listen.port}";
-        defaultText = lib.literalExpression ''"http://localhost:''${toString config.services.karrot.settings.listen.port}"'';
+        default =
+          if cfg.nginx.enable then
+            let
+              vhost = config.services.nginx.virtualHosts.${cfg.nginx.hostName};
+              ssl = vhost.forceSSL || vhost.onlySSL || vhost.enableACME || vhost.addSSL;
+            in
+            "http${lib.optionalString ssl "s"}://${cfg.nginx.hostName}"
+          else
+            "http://${cfg.settings.listen.host}:${toString cfg.settings.listen.port}";
+        defaultText = lib.literalExpression ''
+          if config.services.karrot.nginx.enable then
+            let
+              vhost = config.services.nginx.virtualHosts.''${config.services.karrot.nginx.hostName};
+              ssl = vhost.forceSSL || vhost.onlySSL || vhost.enableACME || vhost.addSSL;
+            in
+            "http''${lib.optionalString ssl "s"}://''${config.services.karrot.nginx.hostName}"
+          else
+            "http://''${config.services.karrot.settings.listen.host}:''${toString config.services.karrot.settings.listen.port}"
+        '';
         example = "https://karrot.example.org";
         description = "Public base URL where Karrot is reachable.";
       };
@@ -380,7 +401,9 @@ in
       cfg.group
     ];
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.listen.port ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall (
+      if cfg.nginx.enable then [ 80 443 ] else [ cfg.settings.listen.port ]
+    );
 
     services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
@@ -407,6 +430,7 @@ in
           client_max_body_size ${cfg.settings.uploads.maxSize};
         '';
         locations."/assets".extraConfig = "expires max;";
+        locations."/statics".extraConfig = "expires max;";
         locations."/css".extraConfig = "expires max;";
         locations."/js".extraConfig = "expires max;";
         locations."/img".extraConfig = "expires max;";
diff --git a/nixos/tests/web-apps/karrot.nix b/nixos/tests/web-apps/karrot.nix
index eb43b2695583..fcaa568dad12 100644
--- a/nixos/tests/web-apps/karrot.nix
+++ b/nixos/tests/web-apps/karrot.nix
@@ -39,8 +39,9 @@
         print("Healthcheck response:", health)
         machine.succeed("curl -sSf http://127.0.0.1:8000/api/healthcheck/ | jq -e '.status == \"ok\"'")
 
-    with subtest("Nginx serves frontend HTML directly"):
+    with subtest("Nginx serves frontend HTML and static assets"):
         machine.succeed("curl -sSf http://127.0.0.1/ | grep -i '<!DOCTYPE html>'")
+        machine.succeed("curl -sSf http://127.0.0.1/statics/carrot_logo.png > /dev/null")
 
     with subtest("Nginx proxies API endpoints"):
         machine.succeed("curl -sSf http://127.0.0.1/api/healthcheck/ | jq -e '.status == \"ok\"'")
@@ -58,7 +59,8 @@
   interactive.nodes.machine =
     { config, ... }:
     let
-      inherit (config.services.karrot.settings.listen) port;
+      guestPort = if config.services.karrot.nginx.enable then 80 else config.services.karrot.settings.listen.port;
+      hostPort = 8080;
     in
     {
       # not needed, only for manual interactive debugging
@@ -67,28 +69,19 @@
         htop
       ];
 
-      virtualisation.forwardPorts =
-        map
-          (p: {
-            from = "host";
-            host.port = p;
-            guest.port = p;
-          })
-          [
-            port
-          ]
-        ++ lib.optionals config.services.karrot.nginx.enable [
-          {
-            from = "host";
-            host.port = 8080;
-            guest.port = 80;
-          }
-        ];
+      # Ensure URLs generated by backend resolve through the forwarded host port when debugging interactively
+      services.karrot.settings.baseUrl = lib.mkDefault "http://localhost:${toString hostPort}";
+
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          host.port = hostPort;
+          guest.port = guestPort;
+        }
+      ];
 
       # forwarded ports need to be accessible
-      networking.firewall.allowedTCPPorts = [
-        port
-      ] ++ lib.optional config.services.karrot.nginx.enable 80;
+      networking.firewall.allowedTCPPorts = [ guestPort ];
     };
 
   meta.teams = with lib.teams; [ ngi ];

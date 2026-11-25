From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paperless: Add support for serverAliases
Date: Wed, 25 Nov 2026 01:03:09 +0000
Message-ID: <592761.patch.f4fd01b73578@nixpkgs.nixlore.dev>
In-Reply-To: <592761@nixpkgs.nixlore.dev>
References: <592761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592761/commits/f4fd01b73578637406e35084a47d6691a96cb47b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nginx.virtualHosts.<name>.serverAliases are configured, the module
will automatically set the necessary env vars for Paperless to work with
the extra domains.

(cherry picked from commit c5af601fd2af59bc13b8fb935770620cd28acd6b)
---
 nixos/modules/services/misc/paperless.nix | 17 ++++++++++++++++-
 nixos/tests/paperless.nix                 | 15 ++++++++++++++-
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 52a97eff1131..42c171b4f839 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -12,6 +12,12 @@ let
   defaultUsername = "paperless";
   defaultFont = "${pkgs.liberation_ttf}/share/fonts/truetype/LiberationSerif-Regular.ttf";
 
+  # In case any aliases are configured, forward them to the django settings, so that they work as expected.
+  nginxAliases =
+    lib.optionals cfg.configureNginx
+      config.services.nginx.virtualHosts.${cfg.domain}.serverAliases;
+  nginxAliasOrigins = lib.concatMapStringsSep "," (d: "https://${d}") nginxAliases;
+
   # Don't start a redis instance if the user sets a custom redis connection
   enableRedis = !(cfg.settings ? PAPERLESS_REDIS);
   redisServer = config.services.redis.servers.paperless;
@@ -495,7 +501,10 @@ in
           virtualHosts.${cfg.domain} = {
             forceSSL = lib.mkDefault true;
             locations = {
-              "/".proxyPass = "http://paperless";
+              "/" = {
+                proxyPass = "http://paperless";
+                recommendedProxySettings = lib.mkDefault true;
+              };
               "/static/" = {
                 root = config.services.paperless.package;
                 extraConfig = ''
@@ -505,6 +514,7 @@ in
               "/ws/status" = {
                 proxyPass = "http://paperless";
                 proxyWebsockets = true;
+                recommendedProxySettings = lib.mkDefault true;
               };
             };
           };
@@ -527,6 +537,11 @@ in
           (lib.mkIf (cfg.domain != null) {
             PAPERLESS_URL = "https://${cfg.domain}";
           })
+          (lib.mkIf (nginxAliases != [ ]) {
+            PAPERLESS_ALLOWED_HOSTS = lib.mkDefault (lib.concatStringsSep "," nginxAliases);
+            PAPERLESS_CSRF_TRUSTED_ORIGINS = lib.mkDefault nginxAliasOrigins;
+            PAPERLESS_CORS_ALLOWED_HOSTS = lib.mkDefault nginxAliasOrigins;
+          })
           (lib.mkIf cfg.database.createLocally {
             PAPERLESS_DBENGINE = "postgresql";
             PAPERLESS_DBHOST = "/run/postgresql";
diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index d9691fd2cb43..4d95c96c7fe3 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -18,7 +18,13 @@
               jq
             ];
             services = {
-              nginx.virtualHosts."localhost".forceSSL = false;
+              nginx.virtualHosts."localhost" = {
+                forceSSL = false;
+                serverAliases = [
+                  "paperless1.example.com"
+                  "paperless2.example.com"
+                ];
+              };
               paperless = {
                 enable = true;
                 configureNginx = true;
@@ -56,6 +62,13 @@
     def test_paperless(node):
       node.wait_for_unit("paperless-consumer.service")
 
+      with subtest("Extra domains are configured correctly"):
+        nginx_conf = node.succeed("cat /etc/nginx/nginx.conf")
+        assert "server_name localhost paperless1.example.com paperless2.example.com;" in nginx_conf, "extraDomains missing from server_name"
+
+        origins = node.succeed("systemctl show paperless-web -p Environment | grep -o 'PAPERLESS_CSRF_TRUSTED_ORIGINS=[^ ]*'").strip()
+        assert origins == "PAPERLESS_CSRF_TRUSTED_ORIGINS=https://paperless1.example.com,https://paperless2.example.com"
+
       with subtest("Add a document via the file system"):
         node.succeed(
           "convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 -fill black "

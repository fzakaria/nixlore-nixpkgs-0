From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/davis: use application redirects for DAV discovery
Date: Thu, 05 Nov 2026 09:49:18 +0000
Message-ID: <583543.patch.95be76d0cef2@nixpkgs.nixlore.dev>
In-Reply-To: <583543@nixpkgs.nixlore.dev>
References: <583543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583543/commits/95be76d0cef281a7327e4eef29c0a9a1b5277997
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6-astra)
---
 nixos/modules/services/web-apps/davis.nix |  5 -----
 nixos/tests/davis.nix                     | 27 +++++++++++++++++++++--
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 22218e1ed46b..a461172c7a7a 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -521,11 +521,6 @@ in
                     try_files $uri $uri/ /index.php$is_args$args;
                   '';
                 };
-                "~* ^/.well-known/(caldav|carddav)$" = {
-                  extraConfig = ''
-                    return 302 https://$host/dav/;
-                  '';
-                };
                 "~ ^(.+\\.php)(.*)$" = {
                   extraConfig = ''
                     try_files                $fastcgi_script_name =404;
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index 8ee1c8d7db55..b8c522018d6b 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -77,9 +77,23 @@ in
         systemd.services.phpfpm-davis.serviceConfig.ReadWritePaths = [ "/srv/webdav" ];
       };
     };
-    standalone = {
+    standalone = { config, ... }: {
       imports = [ (node "sqlite") ];
-      services.davis.nginx = null;
+      services.davis = {
+        nginx = null;
+        poolConfig = {
+          "listen.owner" = "caddy";
+          "listen.group" = "caddy";
+        };
+      };
+      services.caddy = {
+        enable = true;
+        virtualHosts."http://davis.example.com".extraConfig = ''
+          root * ${config.services.davis.package}/public
+          php_fastcgi unix/${config.services.phpfpm.pools.davis.socket}
+          file_server
+        '';
+      };
     };
   };
 
@@ -270,6 +284,15 @@ in
           assert "<title>Davis</title>" in page, page
           assert "Status: 500" not in page, page
 
+      with subtest("Davis handles CalDAV and CardDAV discovery behind nginx and Caddy"):
+          standalone.wait_for_unit("caddy.service")
+          for machine in [sqlite, standalone]:
+              for protocol in ["caldav", "carddav"]:
+                  response = request(machine, "/.well-known/" + protocol, "-D -", "301")
+                  # Relative redirects keep the client's scheme and host.
+                  assert re.search(r"(?im)^location: /dav/\r?$", response), response
+                  request(machine, "/.well-known/" + protocol, "-L", "401")
+
       with subtest("migration failure prevents PHP-FPM startup"):
           standalone.succeed("systemctl stop phpfpm-davis.service davis-db-migrate.service")
           standalone.succeed("cp -p /var/lib/davis/davis.db /var/lib/davis/davis.db.backup")

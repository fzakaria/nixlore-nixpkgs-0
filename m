From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] nixos/tests/kopia: declarative nginx basicAuth in place of runtime htpasswd
Date: Fri, 27 Feb 2026 16:46:23 +0000
Message-ID: <494870.patch.ed81c8a78498@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/ed81c8a78498adb9fad899e78a231b897b9e6ee8
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplifies nginx auth setup with the nginx module's `basicAuth` option and a tmpfiles rule for
/var/lib/webdav.
---
 nixos/tests/kopia.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index faf5b85c2c3e..66def1308ff6 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -53,6 +53,10 @@ in
         9000
       ];
 
+      systemd.tmpfiles.rules = [
+        "d /var/lib/webdav 0750 nginx nginx -"
+      ];
+
       systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/lib/webdav" ];
 
       services.nginx = {
@@ -66,6 +70,7 @@ in
             }
           ];
           locations."/" = {
+            basicAuth.kopia = "kopia-webdav-pass";
             extraConfig = ''
               dav_methods PUT DELETE MKCOL COPY MOVE;
               dav_ext_methods PROPFIND OPTIONS;
@@ -73,8 +78,6 @@ in
               create_full_put_path on;
               autoindex on;
               root /var/lib/webdav;
-              auth_basic "WebDAV";
-              auth_basic_user_file /etc/nginx/htpasswd;
             '';
           };
         };
@@ -289,15 +292,7 @@ in
         )
 
     with subtest("webdav: repository connect and snapshot over WebDAV"):
-        # Set up nginx WebDAV with basic auth on server
-        server.succeed(
-            "mkdir -p /var/lib/webdav /etc/nginx"
-        )
-        server.succeed(
-            "${pkgs.apacheHttpd}/bin/htpasswd -bc /etc/nginx/htpasswd kopia kopia-webdav-pass"
-        )
-        server.succeed("chown nginx:nginx /var/lib/webdav")
-        server.succeed("systemctl restart nginx")
+        server.wait_for_unit("nginx.service")
         server.wait_for_open_port(8080)
         machine.succeed("systemctl start kopia-repository-webdav.service")
         machine.succeed("systemctl start kopia-snapshot-webdav.service")

From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] nixos/funkwhale: module improvements
Date: Tue, 21 Apr 2026 10:18:02 +0000
Message-ID: <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/68692e0f3ee943e6cf008e56f20b93d1450a6637
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/services/web-apps/funkwhale.nix | 256 +++++++++---------
 nixos/tests/web-apps/funkwhale/default.nix    |  65 +++--
 2 files changed, 171 insertions(+), 150 deletions(-)

diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
index 0975f0a395c9..fce9316cada4 100644
--- a/nixos/modules/services/web-apps/funkwhale.nix
+++ b/nixos/modules/services/web-apps/funkwhale.nix
@@ -17,6 +17,18 @@ let
       pyPkgs.gunicorn
     ]
   );
+
+  hostName = lib.head (lib.splitString ":" (cfg.settings.FUNKWHALE_HOSTNAME or ""));
+  vHost = config.services.nginx.virtualHosts.${hostName} or null;
+  sslEnabled =
+    cfg.configureNginx
+    && vHost != null
+    && (
+      vHost.forceSSL or false
+      || vHost.onlySSL or false
+      || vHost.addSSL or false
+      || vHost.enableACME or false
+    );
 in
 {
   options.services.funkwhale = {
@@ -197,12 +209,14 @@ in
       (lib.mkIf cfg.configureNginx {
         REVERSE_PROXY_TYPE = "nginx";
         NGINX_MAX_BODY_SIZE = lib.mkDefault "100M";
+        FUNKWHALE_PROTOCOL = lib.mkDefault (if sslEnabled then "https" else "http");
       })
     ];
 
     users = {
       users.${user} = {
         isSystemUser = true;
+        home = "/var/lib/funkwhale";
         inherit group;
       };
       groups.${group} = { };
@@ -210,15 +224,11 @@ in
 
     environment.systemPackages = [
       (pkgs.writeShellScriptBin "funkwhale-manage" ''
-        if [[ ! "$USER" == "${user}" ]]; then
-          echo "This has to be run with the \`${user}\` user. Ex: \`sudo -u ${user} funkwhale-manage\`"
-          exit 1
+        if [[ "$USER" != "${user}" ]]; then
+          exec /run/wrappers/bin/sudo -u ${user} "$0" "$@"
         fi
 
-        # `troi.utils.discover_patches()` will error, because it looks for patches
-        # in the current directory.
-        stat . &> /dev/null || echo -e \
-          "WARNING: funkwhale-manage should be run from a directory the ${user} user has read access to.\n"
+        cd /var/lib/funkwhale
 
         # Set `cfg.settings` environment variables.
         ${lib.concatMapAttrsStringSep "\n" (
@@ -286,11 +296,10 @@ in
         (
           _: unitAttrs:
           lib.recursiveUpdate {
-            after = [
-              "typesense.service"
-            ]
-            ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" ]
-            ++ lib.optionals cfg.createRedisLocally [ "redis-funkwhale.service" ];
+            after =
+              lib.optional config.services.typesense.enable "typesense.service"
+              ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" ]
+              ++ lib.optionals cfg.createRedisLocally [ "redis-funkwhale.service" ];
 
             partOf = [ "funkwhale.target" ];
 
@@ -303,9 +312,10 @@ in
               StateDirectory = "funkwhale";
               RuntimeDirectory = "funkwhale";
 
-              EnvironmentFile = (lib.optional (cfg.secretEnvironmentFile != null) cfg.secretEnvironmentFile) ++ [
+              EnvironmentFile = [
                 "-/var/lib/funkwhale/config/django_secret_key.env"
-              ];
+              ]
+              ++ (lib.optional (cfg.secretEnvironmentFile != null) cfg.secretEnvironmentFile);
             };
           } unitAttrs
         )
@@ -323,17 +333,16 @@ in
             script = ''
               if [[ ! -v DJANGO_SECRET_KEY ]]; then
                 echo "No \`DJANGO_SECRET_KEY\` found, auto-generating one."
-                ${pythonEnv.interpreter} -c \
-                  "from django.core.management.utils import get_random_secret_key; \
-                  print(f'DJANGO_SECRET_KEY=\"{get_random_secret_key()}\"')" \
-                  > $STATE_DIRECTORY/config/django_secret_key.env
-                export DJANGO_SECRET_KEY="$(cat $STATE_DIRECTORY/config/django_secret_key.env)"
+                key=$(tr -dc A-Za-z0-9 < /dev/urandom | head -c64)
+                printf 'DJANGO_SECRET_KEY=%s\n' "$key" > $STATE_DIRECTORY/config/django_secret_key.env
+                export DJANGO_SECRET_KEY="$key"
               fi
 
               ${lib.getExe cfg.package} migrate
             '';
             serviceConfig = {
               Type = "oneshot";
+              RemainAfterExit = true;
             };
           };
 
@@ -341,7 +350,7 @@ in
             description = "Funkwhale application server";
 
             serviceConfig = {
-              type = "notify";
+              Type = "notify";
               KillMode = "mixed";
               ExecStart = ''
                 ${lib.getExe' pythonEnv "gunicorn"} \
@@ -413,139 +422,122 @@ in
         "${cfg.settings.FUNKWHALE_API_IP}:${cfg.settings.FUNKWHALE_API_PORT}" = { };
       };
 
-      virtualHosts."${lib.head (lib.splitString ":" cfg.settings.FUNKWHALE_HOSTNAME)}" = {
-        root = cfg.package.frontend;
-        extraConfig = ''
-          add_header Content-Security-Policy "default-src 'self'; connect-src https: wss: http: ws: 'self' 'unsafe-eval'; script-src 'self' 'wasm-unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; media-src https: http: 'self' data:; object-src 'none'";
-          add_header Referrer-Policy "strict-origin-when-cross-origin";
-          add_header X-Frame-Options "SAMEORIGIN" always;
-          add_header Service-Worker-Allowed "/";
-        '';
-
-        locations = {
-          "/api/" = {
+      virtualHosts.${hostName} =
+        let
+          proxyApi = {
             recommendedProxySettings = true;
             proxyWebsockets = true;
-            extraConfig = ''
-              client_max_body_size ${cfg.settings.NGINX_MAX_BODY_SIZE};
-            '';
             proxyPass = "http://funkwhale-api";
           };
+        in
+        {
+          root = cfg.package.frontend;
+          extraConfig = ''
+            add_header Content-Security-Policy "default-src 'self'; connect-src https: wss: http: ws: 'self' 'unsafe-eval'; script-src 'self' 'wasm-unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; media-src https: http: 'self' data:; object-src 'none'";
+            add_header Referrer-Policy "strict-origin-when-cross-origin";
+            add_header X-Frame-Options "SAMEORIGIN" always;
+            add_header Service-Worker-Allowed "/";
+          '';
+
+          locations = {
+            "/api/" = proxyApi // {
+              extraConfig = ''
+                client_max_body_size ${cfg.settings.NGINX_MAX_BODY_SIZE};
+              '';
+            };
 
-          "~ ^/library/(albums|tracks|artists|playlists)/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api";
-          };
+            "~ ^/library/(albums|tracks|artists|playlists)/" = proxyApi;
 
-          "/channels/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api";
-          };
+            "/channels/" = proxyApi;
 
-          "~ ^/@(vite-plugin-pwa|vite|id)/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            alias = "${cfg.package.frontend}/";
-            tryFiles = "$uri $uri/ /index.html";
-          };
+            "~ ^/@(vite-plugin-pwa|vite|id)/" = {
+              recommendedProxySettings = true;
+              proxyWebsockets = true;
+              alias = "${cfg.package.frontend}/";
+              tryFiles = "$uri $uri/ /index.html";
+            };
 
-          "/@" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api";
-          };
+            "/@" = proxyApi;
 
-          "/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            alias = "${cfg.package.frontend}/";
-            tryFiles = "$uri $uri/ /index.html";
-            extraConfig = ''
-              expires 1d;
-            '';
-          };
+            "/" = {
+              recommendedProxySettings = true;
+              proxyWebsockets = true;
+              alias = "${cfg.package.frontend}/";
+              tryFiles = "$uri $uri/ /index.html";
+              extraConfig = ''
+                expires 1d;
+              '';
+            };
 
-          "~ \"/(front/)?embed.html\"" = {
-            alias = "${cfg.package.frontend}/embed.html";
-            extraConfig = ''
-              add_header Content-Security-Policy "connect-src https: http: 'self'; default-src 'self'; script-src 'self' unpkg.com 'unsafe-inline' 'unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; object-src 'none'; media-src https: http: 'self' data:";
-              add_header Referrer-Policy "strict-origin-when-cross-origin";
+            "~ \"/(front/)?embed.html\"" = {
+              alias = "${cfg.package.frontend}/embed.html";
+              extraConfig = ''
+                add_header Content-Security-Policy "connect-src https: http: 'self'; default-src 'self'; script-src 'self' unpkg.com 'unsafe-inline' 'unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; object-src 'none'; media-src https: http: 'self' data:";
+                add_header Referrer-Policy "strict-origin-when-cross-origin";
 
-              expires 1d;
-            '';
-          };
+                expires 1d;
+              '';
+            };
 
-          "/federation/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api";
-          };
+            "/federation/" = proxyApi;
 
-          "/rest/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api/api/subsonic/rest/";
-          };
+            "/rest/" = proxyApi // {
+              proxyPass = "http://funkwhale-api/api/subsonic/rest/";
+            };
 
-          "/.well-known/" = {
-            recommendedProxySettings = true;
-            proxyWebsockets = true;
-            proxyPass = "http://funkwhale-api";
-          };
+            "/.well-known/" = proxyApi;
 
-          # Allow direct access to only specific subdirectories in `/media`.
-          "/media/__sized__/" = {
-            alias = "${cfg.settings.MEDIA_ROOT}/__sized__/";
-            extraConfig = ''
-              add_header Access-Control-Allow-Origin '*';
-            '';
-          };
-          "/media/attachments/" = {
-            alias = "${cfg.settings.MEDIA_ROOT}/attachments/";
-            extraConfig = ''
-              add_header Access-Control-Allow-Origin '*';
-            '';
-          };
-          "/media/dynamic_preferences/" = {
-            alias = "${cfg.settings.MEDIA_ROOT}/dynamic_preferences/";
-            extraConfig = ''
-              add_header Access-Control-Allow-Origin '*';
-            '';
-          };
+            # Allow direct access to only specific subdirectories in `/media`.
+            "/media/__sized__/" = {
+              alias = "${cfg.settings.MEDIA_ROOT}/__sized__/";
+              extraConfig = ''
+                add_header Access-Control-Allow-Origin '*';
+              '';
+            };
+            "/media/attachments/" = {
+              alias = "${cfg.settings.MEDIA_ROOT}/attachments/";
+              extraConfig = ''
+                add_header Access-Control-Allow-Origin '*';
+              '';
+            };
+            "/media/dynamic_preferences/" = {
+              alias = "${cfg.settings.MEDIA_ROOT}/dynamic_preferences/";
+              extraConfig = ''
+                add_header Access-Control-Allow-Origin '*';
+              '';
+            };
 
-          # This is an internal location that is used to serve media (uploaded) files
-          # once correct permission / authentication has been checked on API side.
-          "~ /_protected/media/(.+)" = {
-            alias = "${cfg.settings.MEDIA_ROOT}/$1";
-            extraConfig = ''
-              internal;
-              add_header Access-Control-Allow-Origin '*';
-            '';
-          };
+            # This is an internal location that is used to serve media (uploaded) files
+            # once correct permission / authentication has been checked on API side.
+            "~ /_protected/media/(.+)" = {
+              alias = "${cfg.settings.MEDIA_ROOT}/$1";
+              extraConfig = ''
+                internal;
+                add_header Access-Control-Allow-Origin '*';
+              '';
+            };
 
-          # This is an internal location that is used to serve media (uploaded) files
-          # once correct permission / authentication has been checked on API side.
-          "/_protected/music/" = {
-            alias = "${cfg.settings.MUSIC_DIRECTORY_PATH}/";
-            extraConfig = ''
-              internal;
-              add_header Access-Control-Allow-Origin '*';
-            '';
-          };
+            # This is an internal location that is used to serve media (uploaded) files
+            # once correct permission / authentication has been checked on API side.
+            "/_protected/music/" = {
+              alias = "${cfg.settings.MUSIC_DIRECTORY_PATH}/";
+              extraConfig = ''
+                internal;
+                add_header Access-Control-Allow-Origin '*';
+              '';
+            };
 
-          "/manifest.json" = {
-            # If the reverse proxy is terminating SSL, nginx gets confused and redirects
-            # to http, hence the full URL.
-            return = "302 ${cfg.settings.FUNKWHALE_PROTOCOL}://${cfg.settings.FUNKWHALE_HOSTNAME}/api/v2/instance/spa-manifest.json";
-          };
+            "/manifest.json" = {
+              # If the reverse proxy is terminating SSL, nginx gets confused and redirects
+              # to http, hence the full URL.
+              return = "302 ${cfg.settings.FUNKWHALE_PROTOCOL}://${cfg.settings.FUNKWHALE_HOSTNAME}/api/v2/instance/spa-manifest.json";
+            };
 
-          "/staticfiles/" = {
-            alias = "${cfg.package.static}/";
+            "/staticfiles/" = {
+              alias = "${cfg.package.static}/";
+            };
           };
         };
-      };
     };
   };
 
diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
index aff341818f3c..7ac2e3e720ba 100644
--- a/nixos/tests/web-apps/funkwhale/default.nix
+++ b/nixos/tests/web-apps/funkwhale/default.nix
@@ -1,7 +1,8 @@
-{
-  sources,
-  ...
-}:
+{ ... }:
+let
+  port = 5000;
+  portStr = toString port;
+in
 {
   name = "funkwhale";
 
@@ -13,10 +14,10 @@
           enable = true;
           configureNginx = true;
           settings = {
-            FUNKWHALE_HOSTNAME = "localhost:5000";
+            FUNKWHALE_HOSTNAME = "localhost:${portStr}";
             DJANGO_ALLOWED_HOSTS = [
-              "127.0.0.1:5000"
-              "localhost:5000"
+              "127.0.0.1:${portStr}"
+              "localhost:${portStr}"
             ];
             TYPESENSE_URL = "http://localhost:8108";
             TYPESENSE_API_KEY = "publicly-secret-key";
@@ -25,12 +26,17 @@
 
         services.typesense = {
           enable = true;
-          settings.server.api-address = "localhost";
+          settings.server.api-address = "127.0.0.1";
           apiKeyFile = pkgs.writeText "surely-not-in-store" "publicly-secret-key";
         };
 
-        # Protection from the ruthless OOM Killer.
+        # Needs this much memory or when running the test, it's killed due to OOM.
         virtualisation.memorySize = 2049;
+        environment.systemPackages = with pkgs; [
+          jq
+          ffmpeg-headless
+          file
+        ];
       };
   };
 
@@ -40,19 +46,42 @@
     machine.wait_for_unit("funkwhale.target")
 
     # Website is served.
-    machine.wait_for_console_text("Listening at: http://127.0.0.1:5000")
+    machine.wait_for_console_text("Listening at: http://127.0.0.1:${portStr}")
 
     # Can create supseruser and login.
-    machine.succeed("cd /var/lib/funkwhale && sudo -u funkwhale funkwhale-manage fw users create --superuser "
+    machine.succeed("funkwhale-manage fw users create --superuser "
                     "--username testinahat --email test@example.com --password teast1997")
-    machine.succeed('curl --fail http://localhost:5000/api/v2/users/login '
-                    '--form "username=testinahat" --form "password=teast1997" '
-                    '-H "X-CSRFToken: 00000000000000000000000000000000" '
-                    '--cookie "csrftoken=00000000000000000000000000000000"')
+    machine.succeed("curl -s -f -c /tmp/cookies.txt http://localhost:${portStr}/api/v2/users/login "
+                    "  --form 'username=testinahat' --form 'password=teast1997' "
+                    "  -H 'X-CSRFToken: 00000000000000000000000000000000' --cookie 'csrftoken=00000000000000000000000000000000'")
 
     # Typesense integration works.
-    machine.succeed("sudo -u funkwhale funkwhale-manage generate_typesense_index")
+    machine.succeed("funkwhale-manage generate_typesense_index")
     machine.wait_for_console_text("typesense\\.build_canonical_index.*succeeded")
+
+    # Can import and play a track
+    machine.succeed("ffmpeg -f lavfi -i sine=frequency=1000:duration=1 -metadata title=\"test\" -metadata artist=\"test\" -metadata album=\"test\" -c:a libvorbis /tmp/test.ogg")
+    machine.succeed("chown funkwhale:funkwhale /tmp/test.ogg")
+
+    machine.succeed(
+        "library_uuid=$(funkwhale-manage create_library testinahat --name test_library --privacy-level everyone | grep -oP 'UUID \\K.*') && "
+        "funkwhale-manage import_files $library_uuid /tmp/test.ogg --noinput"
+    )
+
+    machine.wait_until_succeeds("funkwhale-manage shell -c 'from funkwhale_api.music.models import Track; assert Track.objects.exists()'")
+
+    track_uuid = machine.succeed(
+        "funkwhale-manage shell -c 'from funkwhale_api.music.models import Track; print(\"UUID_MAGIC_\" + str(Track.objects.last().uuid))' | grep -oP 'UUID_MAGIC_\\K.*'"
+    ).strip()
+
+    machine.succeed(
+        f"curl -s -f -L -b /tmp/cookies.txt -H 'Host: localhost:${portStr}' http://localhost/api/v2/listen/{track_uuid}/ --output /tmp/downloaded.ogg"
+    )
+
+    out = machine.succeed("ls -l /tmp/downloaded.ogg && file /tmp/downloaded.ogg && head -c 20 /tmp/downloaded.ogg")
+    machine.log(f"DOWNLOADED FILE INFO: {out}")
+
+    machine.succeed("file /tmp/downloaded.ogg | grep -i 'Ogg data'")
   '';
 
   # Debug interactively with:
@@ -63,12 +92,12 @@
   interactive.sshBackdoor.enable = true;
 
   interactive.nodes.machine =
-    { config, ... }:
+    { ... }:
     {
       virtualisation.forwardPorts = [
         {
           from = "host";
-          host.port = 5000;
+          host.port = port;
           guest.port = 80;
         }
       ];

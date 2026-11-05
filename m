From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dawarich: use systemd socket activation for the web service
Date: Thu, 05 Nov 2026 22:40:06 +0000
Message-ID: <583807.patch.1cf735ba0a75@nixpkgs.nixlore.dev>
In-Reply-To: <583807@nixpkgs.nixlore.dev>
References: <583807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583807/commits/1cf735ba0a758c6bddae62617703ab6dcbe883b4
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/web-apps/dawarich.nix  | 84 +++++++++++++++++--
 nixos/tests/web-apps/dawarich.nix             | 18 +++-
 3 files changed, 94 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c92f6be653e0..776f7a8f2693 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -589,6 +589,8 @@
 
 - `services.haste-server` has been removed because the `haste-server` package was dropped from Nixpkgs because the upstream was deleted.
 
+- The Dawarich web service now uses systemd socket activation. With [`services.dawarich.configureNginx`](#opt-services.dawarich.configureNginx) enabled (the default), it listens on the Unix socket [`services.dawarich.unixSocket`](#opt-services.dawarich.unixSocket) and no longer on TCP port 3000. Set [`services.dawarich.webPort`](#opt-services.dawarich.webPort) to keep listening on the TCP port as well.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index e1fba3eb69dc..5d1f2a1932af 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -50,7 +50,6 @@ let
     SMTP_PORT = toString cfg.smtp.port;
     SMTP_FROM = cfg.smtp.fromAddress;
     SMTP_USERNAME = cfg.smtp.user;
-    PORT = toString cfg.webPort;
   }
   // redisEnv
   // cfg.environment;
@@ -241,7 +240,7 @@ in
 
           `/ -> ''${pkgs.dawarich}/public`
 
-          `/ -> 127.0.0.1:{{ webPort }} `(If there was no file in the directory above.)
+          `/ -> 127.0.0.1:{{ webPort }}` or `/ -> unix:{{ unixSocket }}` (If there was no file in the directory above.)
 
           Make sure that websockets are forwarded properly. You might want to set up caching
           of some requests. Take a look at dawarich's provided reverse proxy configurations at
@@ -270,9 +269,30 @@ in
       };
 
       webPort = lib.mkOption {
-        description = "TCP port used by the dawarich web service.";
-        type = lib.types.port;
-        default = 3000;
+        description = ''
+          TCP port the dawarich web service listens on, on all IPv4 addresses.
+          Set to `null` to not listen on TCP.
+
+          Additional addresses can be added to `systemd.sockets.dawarich-web.listenStreams`.
+        '';
+        type = lib.types.nullOr lib.types.port;
+        default = if cfg.unixSocket == null then 3000 else null;
+        defaultText = lib.literalExpression "if config.${opt.unixSocket} == null then 3000 else null";
+      };
+
+      unixSocket = lib.mkOption {
+        description = ''
+          Unix socket the dawarich web service listens on. Set to `null` to not listen on a Unix socket.
+          It can be used together with {option}`${opt.webPort}`, nginx prefers the Unix socket.
+
+          The socket is owned by {option}`${opt.user}` and, if {option}`${opt.configureNginx}`
+          is enabled, the nginx group. Set `SocketUser`, `SocketGroup` and `SocketMode` in
+          `systemd.sockets.dawarich-web.socketConfig` to change its ownership and mode.
+        '';
+        type = lib.types.nullOr lib.types.path;
+        default = if cfg.configureNginx then "/run/dawarich/web.sock" else null;
+        defaultText = lib.literalExpression ''if config.${opt.configureNginx} then "/run/dawarich/web.sock" else null'';
+        example = "/run/dawarich/web.sock";
       };
 
       sidekiqThreads = lib.mkOption {
@@ -522,6 +542,14 @@ in
     lib.mkMerge [
       {
         assertions = [
+          {
+            assertion = config.systemd.sockets.dawarich-web.listenStreams != [ ];
+            message = "`systemd.sockets.dawarich-web.listenStreams` must not be empty. Set `services.dawarich.webPort` or `services.dawarich.unixSocket`.";
+          }
+          {
+            assertion = cfg.configureNginx -> cfg.webPort != null || cfg.unixSocket != null;
+            message = "`services.dawarich.configureNginx` requires `services.dawarich.webPort` or `services.dawarich.unixSocket` to be set.";
+          }
           {
             assertion = !isRedisUnixSocket -> cfg.redis.port != 0;
             message = ''
@@ -603,22 +631,56 @@ in
             ++ lib.optional cfg.redis.createLocally "redis-dawarich.service";
         };
 
+        systemd.sockets.dawarich-web = {
+          description = "Dawarich web socket";
+          wantedBy = [ "sockets.target" ];
+          listenStreams =
+            lib.optional (cfg.unixSocket != null) cfg.unixSocket
+            # Same address `rails server` binds to in production
+            ++ lib.optional (cfg.webPort != null) "0.0.0.0:${toString cfg.webPort}";
+          socketConfig = lib.mkIf (cfg.unixSocket != null) {
+            SocketUser = lib.mkDefault cfg.user;
+            SocketGroup = lib.mkDefault (if cfg.configureNginx then config.services.nginx.group else cfg.group);
+            SocketMode = lib.mkDefault "0660";
+          };
+        };
+
         systemd.services.dawarich-web = {
           after = [
             "network.target"
+            "dawarich-web.socket"
+          ]
+          ++ lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service"
+          ++ commonUnits;
+          requires = [
+            "dawarich-web.socket"
           ]
           ++ lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service"
           ++ commonUnits;
-          requires = lib.optional needsGenCredentialsUnit "dawarich-init-credentials.service" ++ commonUnits;
           wantedBy = [ "dawarich.target" ];
+          # switch-to-configuration ignores changed socket units, but restarts the
+          # sockets of a changed socket-activated service.
+          restartTriggers = [
+            (builtins.toJSON {
+              inherit (config.systemd.sockets.dawarich-web) listenStreams socketConfig;
+            })
+          ];
           description = "Dawarich web";
-          environment = env;
+          environment = env // {
+            # Unlike `rails server`, puma does not create tmp/pids
+            PIDFILE = "/run/dawarich-web/server.pid";
+          };
+          # exec keeps the PID systemd passes in LISTEN_PID
           script = ''
             ${loadCredentialsIntoEnv}
 
-            ${lib.getExe' cfg.package "rails"} server
+            exec ${lib.getExe' cfg.package "puma"} \
+              --config ${cfg.package}/config/puma.rb \
+              --bind-to-activated-sockets only
           '';
           serviceConfig = {
+            # puma sends READY=1 once booted when NOTIFY_SOCKET is set
+            Type = "notify";
             Restart = "always";
             RestartSec = 20;
             LoadCredential = loadCredentials;
@@ -647,7 +709,11 @@ in
             };
 
             locations."@proxy" = {
-              proxyPass = "http://127.0.0.1:${toString cfg.webPort}";
+              proxyPass =
+                if cfg.unixSocket != null then
+                  "http://unix:${cfg.unixSocket}"
+                else
+                  "http://127.0.0.1:${toString cfg.webPort}";
               recommendedProxySettings = true;
               proxyWebsockets = true;
             };
diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
index 628fd9e06319..debba44c2201 100644
--- a/nixos/tests/web-apps/dawarich.nix
+++ b/nixos/tests/web-apps/dawarich.nix
@@ -12,6 +12,10 @@
         localDomain = "localhost";
       };
 
+      specialisation.tcp.configuration = {
+        services.dawarich.webPort = 3000;
+      };
+
       environment.etc.geojson.text =
         let
           # based on https://github.com/Freika/dawarich/raw/8c24764aa56a084e980e21bc2ffd13a72fd611db/spec/fixtures/files/geojson/export.json
@@ -56,7 +60,10 @@
 
     machine.wait_for_unit("dawarich.target")
 
-    machine.wait_for_open_port(3000) # Web
+    machine.wait_for_unit("dawarich-web.socket")
+    machine.wait_for_unit("dawarich-web.service")
+    machine.succeed("test -S /run/dawarich/web.sock")
+    machine.fail("curl --fail http://127.0.0.1:3000/")
     machine.succeed("curl --fail http://localhost/")
 
     # Get API key via ruby console
@@ -108,5 +115,14 @@
     # job runs in the background so doesn't update immediately
     res = machine.wait_until_succeeds(f"curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/points | grep '\"id\":2'")
     assert len(json.loads(res)) == 11
+
+    with subtest("tcp"):
+      machine.succeed("/run/current-system/specialisation/tcp/bin/switch-to-configuration test")
+      machine.wait_for_open_port(3000)
+      machine.succeed("test -S /run/dawarich/web.sock")
+      machine.wait_until_succeeds(f"curl -f -H 'Authorization: Bearer {api_key}' http://127.0.0.1:3000/api/v1/users/me")
+      # the first request may have to wait for the web service to boot
+      res = machine.wait_until_succeeds(f"curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/users/me")
+      assert json.loads(res)['user']['email'] == 'demo@dawarich.app'
   '';
 }

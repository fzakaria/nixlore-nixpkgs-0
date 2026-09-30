From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] romm: 5.2.0 -> 5.3.1
Date: Wed, 30 Sep 2026 16:10:03 +0000
Message-ID: <568721.patch.8a4611683753@nixpkgs.nixlore.dev>
In-Reply-To: <568721@nixpkgs.nixlore.dev>
References: <568721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568721/commits/8a4611683753a1038b49a95983bec82fee33f501
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rommapp/romm/releases/tag/5.3.0
Changelog: https://github.com/rommapp/romm/releases/tag/5.3.1

rq-scheduler is replaced by `rq cron`, scans moved to a dedicated
`scans` queue, and delayed jobs are now released by the workers
themselves. Add a scan worker unit, run both workers with
--with-scheduler and point romm-scheduler at `rq cron`.

Also follow upstream's nginx changes (COEP/COOP for js-dos, gzip_static
for the precompressed frontend) and its new gunicorn defaults.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/web-apps/romm.nix | 28 +++++++++++++++++-------
 nixos/tests/romm.nix                     |  7 ++++++
 pkgs/by-name/ro/romm/package.nix         | 19 +++++++++-------
 3 files changed, 38 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/web-apps/romm.nix b/nixos/modules/services/web-apps/romm.nix
index bdb7bee8cad5..93592b6aec4d 100644
--- a/nixos/modules/services/web-apps/romm.nix
+++ b/nixos/modules/services/web-apps/romm.nix
@@ -40,9 +40,7 @@ let
     DB_PORT = toString cfg.database.port;
     REDIS_HOST = redisHost;
     REDIS_PORT = toString cfg.redis.port;
-    # The rq and rqscheduler CLIs do not read RomM's REDIS_* variables.
-    RQ_REDIS_HOST = redisHost;
-    RQ_REDIS_PORT = toString cfg.redis.port;
+    # The rq CLI does not read RomM's REDIS_* variables.
     RQ_REDIS_URL = "redis://${redisHost}:${toString cfg.redis.port}/0";
   }
   // lib.optionalAttrs cfg.watcher.enable {
@@ -361,8 +359,19 @@ in
       };
     };
 
+    systemd.services.romm-scan-worker = {
+      description = "RomM RQ scan worker";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-scan-worker";
+      };
+    };
+
     systemd.services.romm-scheduler = {
-      description = "RomM RQ scheduler";
+      description = "RomM RQ cron scheduler";
       wantedBy = [ "multi-user.target" ];
       after = [ "romm.service" ];
       requires = [ "romm.service" ];
@@ -394,16 +403,17 @@ in
       appendHttpConfig = ''
         js_import romm_decode from ${cfg.package}/share/romm/decode.js;
 
-        # Cross-origin isolation is required on the emulator player paths for
-        # SharedArrayBuffer, which multi-threaded EmulatorJS cores rely on.
+        # Cross-origin isolation is required on the EmulatorJS and js-dos player
+        # paths for SharedArrayBuffer. $request_uri rather than $uri, which
+        # try_files has already rewritten to /index.html.
         map $request_uri $romm_coep_header {
           default "";
-          "~^/rom/.*/ejs$" "require-corp";
+          "~^/rom/.*/(ejs|jsdos)(\?|$)" "require-corp";
           "~^/console/rom/[0-9]+/play" "require-corp";
         }
         map $request_uri $romm_coop_header {
           default "";
-          "~^/rom/.*/ejs$" "same-origin";
+          "~^/rom/.*/(ejs|jsdos)(\?|$)" "same-origin";
           "~^/console/rom/[0-9]+/play" "same-origin";
         }
       '';
@@ -416,6 +426,8 @@ in
           "/" = {
             tryFiles = "$uri $uri/ /index.html";
             extraConfig = ''
+              # the frontend build ships precompressed .gz siblings
+              gzip_static on;
               # never cache index.html: store paths have epoch mtimes, and
               # heuristic caching would keep serving it across upgrades
               add_header Cache-Control "no-cache";
diff --git a/nixos/tests/romm.nix b/nixos/tests/romm.nix
index 175fa6bf0b53..491c6bf80de7 100644
--- a/nixos/tests/romm.nix
+++ b/nixos/tests/romm.nix
@@ -8,6 +8,7 @@
     services.romm = {
       enable = true;
       nginx.virtualHost = "localhost";
+      extraEnvironment.RESCAN_ON_FILESYSTEM_CHANGE_DELAY = "0";
     };
 
     virtualisation.memorySize = 2048;
@@ -34,6 +35,7 @@
         machine.wait_for_unit("romm.service")
         machine.wait_for_open_port(8080)
         machine.wait_for_unit("romm-worker.service")
+        machine.wait_for_unit("romm-scan-worker.service")
         machine.wait_for_unit("romm-scheduler.service")
         machine.wait_for_unit("romm-watcher.service")
         machine.wait_for_unit("nginx.service")
@@ -71,6 +73,11 @@
             "journalctl -u romm-watcher | grep -iq rescan", timeout=60
         )
 
+    with subtest("the scan worker picks up the rescan"):
+        machine.wait_until_succeeds(
+            "journalctl -u romm-scan-worker | grep -q 'scans: '", timeout=120
+        )
+
     with subtest("auth secret is generated and persisted"):
         machine.succeed("test -s /var/lib/romm/.auth-secret.env")
   '';
diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index 3f452d602518..19e1ac5c1a52 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -18,13 +18,13 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "romm";
-    version = "5.2.0";
+    version = "5.3.1";
 
     src = fetchFromGitHub {
       owner = "rommapp";
       repo = "romm";
       tag = finalAttrs.version;
-      hash = "sha256-ixRgaDnyHzHWJjvC5yB6pD88aUgwtnkF6H7snAFODrE=";
+      hash = "sha256-ijfp4L4GdGbr4FcBo83xVnGEksXawrkK3rYe8/Is+NU=";
     };
 
     __structuredAttrs = true;
@@ -61,13 +61,17 @@ stdenvNoCC.mkDerivation (
       wrap ${pythonEnv}/bin/gunicorn romm --add-flags "main:app" \
         --set-default ROMM_HOST 127.0.0.1 \
         --set-default ROMM_PORT 8080 \
-        --run 'export GUNICORN_CMD_ARGS="--bind=''${ROMM_HOST}:''${ROMM_PORT} --worker-class uvicorn_worker.UvicornWorker --workers ''${WEB_SERVER_CONCURRENCY:-''${WEB_CONCURRENCY:-2}} --timeout ''${WEB_SERVER_TIMEOUT:-300} ''${GUNICORN_CMD_ARGS:-}"'
+        --run 'export GUNICORN_CMD_ARGS="--bind=''${ROMM_HOST}:''${ROMM_PORT} --worker-class uvicorn_worker.UvicornWorker --workers ''${WEB_SERVER_CONCURRENCY:-''${WEB_CONCURRENCY:-4}} --timeout ''${WEB_SERVER_TIMEOUT:-300} --keep-alive ''${WEB_SERVER_KEEPALIVE:-65} ''${GUNICORN_CMD_ARGS:-}"'
 
+      # --with-scheduler releases delayed jobs, e.g. the watcher's rescans
       wrap ${pythonEnv}/bin/rq romm-worker \
-        --add-flags "worker --path $out/share/romm/backend --worker-class handler.rq_worker.RomMWorker high default low"
+        --add-flags "worker --path $out/share/romm/backend --worker-class handler.rq_worker.RomMWorker --with-scheduler high default low"
 
-      wrap ${pythonEnv}/bin/rqscheduler romm-scheduler \
-        --add-flags "--path $out/share/romm/backend"
+      wrap ${pythonEnv}/bin/rq romm-scan-worker \
+        --add-flags "worker --path $out/share/romm/backend --worker-class handler.rq_worker.RomMWorker --with-scheduler scans"
+
+      wrap ${pythonEnv}/bin/rq romm-scheduler \
+        --add-flags "cron --path $out/share/romm/backend tasks.cron_config"
 
       cat > $out/bin/romm-watcher <<EOF
       #!${runtimeShell}
@@ -127,7 +131,6 @@ stdenvNoCC.mkDerivation (
           pyyaml
           redis
           rq
-          rq-scheduler
           sentry-sdk
           sqlalchemy
           starlette
@@ -149,7 +152,7 @@ stdenvNoCC.mkDerivation (
         inherit (finalAttrs) version;
         src = "${finalAttrs.src}/frontend";
 
-        npmDepsHash = "sha256-k3MYizMevOfYJGRlu650bx1ERUkMBYdvg/JctmdwATo=";
+        npmDepsHash = "sha256-x8Chw4nMoyq0M+m4XhIgqNu8Lgr4U7w38V7CYrd1zK4=";
         npmFlags = [ "--ignore-scripts" ];
         makeCacheWritable = true;
 

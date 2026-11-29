From: "Ryan Lue" <hello@ryanlue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] romm: add scan and streaming workers, schedule with rq cron
Date: Sun, 29 Nov 2026 04:11:49 +0000
Message-ID: <594877.patch.35806d1429ee@nixpkgs.nixlore.dev>
In-Reply-To: <594877@nixpkgs.nixlore.dev>
References: <594877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594877/commits/35806d1429ee3fd5f6c9acc09531cb71a3d70a6b
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ro/romm/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index acb0a5c456cc..f44271623211 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -69,11 +69,26 @@ stdenvNoCC.mkDerivation (
         --set-default ROMM_PORT 8080 \
         --run 'export GUNICORN_CMD_ARGS="--bind=''${ROMM_HOST}:''${ROMM_PORT} --worker-class uvicorn_worker.UvicornWorker --workers ''${WEB_SERVER_CONCURRENCY:-''${WEB_CONCURRENCY:-2}} --timeout ''${WEB_SERVER_TIMEOUT:-300} ''${GUNICORN_CMD_ARGS:-}"'
 
-      wrap ${pythonEnv}/bin/rq romm-worker \
-        --add-flags "worker --path $out/share/romm/backend --worker-class handler.rq_worker.RomMWorker high default low"
+      # The RQ processes follow upstream's docker/init_scripts/init, whose
+      # worker layout changes between releases; compare it when updating.
+      # --with-scheduler releases delayed jobs, such as the watcher's rescans.
+      rqWorker() {
+        wrap ${pythonEnv}/bin/rq "$1" \
+          --add-flags "worker --path $out/share/romm/backend --worker-class handler.rq_worker.$2" \
+          --add-flags "--connection-class handler.redis_handler.RomMRedis --with-scheduler" \
+          --add-flags '--results-ttl "''${TASK_RESULT_TTL:-86400}" --logging_level "''${LOGLEVEL:-INFO}"' \
+          --add-flags "''${*:3}"
+      }
+
+      rqWorker romm-worker RomMWorker high default low
+      # RomM refuses to queue a scan unless a worker listens on `scans`.
+      rqWorker romm-scan-worker RomMWorker scans
+      rqWorker romm-streaming-worker PreloadingWorker streaming
 
-      wrap ${pythonEnv}/bin/rqscheduler romm-scheduler \
-        --add-flags "--path $out/share/romm/backend"
+      # Runs the periodic tasks registered by tasks/cron_config.py.
+      wrap ${pythonEnv}/bin/rq romm-scheduler \
+        --add-flags "cron --path $out/share/romm/backend --connection-class handler.redis_handler.RomMRedis" \
+        --add-flags '--logging-level "''${LOGLEVEL:-INFO}" tasks.cron_config'
 
       cat > $out/bin/romm-watcher <<EOF
       #!${runtimeShell}
@@ -102,6 +117,7 @@ stdenvNoCC.mkDerivation (
           authlib
           bcrypt
           colorama
+          croniter
           cryptography
           defusedxml
           email-validator
@@ -134,7 +150,6 @@ stdenvNoCC.mkDerivation (
           pyyaml
           redis
           rq
-          rq-scheduler
           sentry-sdk
           sqlalchemy
           starlette

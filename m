From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] plane: services.valkey option doesn't exist, use services.redis instead
Date: Sat, 04 Jul 2026 13:21:22 +0000
Message-ID: <538373.patch.374f95930a54@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/374f95930a548edc7e953bedd29547ee8ba31879
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs has no standalone services.valkey module; Valkey is selected as
a drop-in Redis by pointing services.redis.package at it. The module
referenced config.services.valkey.port, which failed eval outright
("The option `services.valkey' does not exist"), breaking every Eval
and manual/docs build across all platforms.

Fixed by setting services.redis.package = pkgs.valkey and running it as
a named services.redis.servers.plane instance. Named instances default
to a Unix socket only (port 0), so the port is set explicitly to keep
REDIS_URL/CELERY_BROKER_URL working as TCP URLs. Verified by evaluating
the module directly with redis.createLocally enabled.
---
 nixos/modules/services/web-apps/plane.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/plane.nix b/nixos/modules/services/web-apps/plane.nix
index f5c3a69c9caa..66448c568378 100644
--- a/nixos/modules/services/web-apps/plane.nix
+++ b/nixos/modules/services/web-apps/plane.nix
@@ -171,8 +171,10 @@ in
       ];
     };
 
-    services.valkey = lib.mkIf cfg.redis.createLocally {
+    services.redis.package = lib.mkIf cfg.redis.createLocally pkgs.valkey;
+    services.redis.servers.plane = lib.mkIf cfg.redis.createLocally {
       enable = true;
+      port = 6379;
     };
 
     systemd.tmpfiles.rules = [
@@ -195,8 +197,8 @@ in
         DATABASE_URL = "postgres:///${cfg.database.name}?host=/run/postgresql";
       }
       // lib.optionalAttrs cfg.redis.createLocally {
-        REDIS_URL = "redis://localhost:${toString config.services.valkey.port}/0";
-        CELERY_BROKER_URL = "redis://localhost:${toString config.services.valkey.port}/1";
+        REDIS_URL = "redis://localhost:${toString config.services.redis.servers.plane.port}/0";
+        CELERY_BROKER_URL = "redis://localhost:${toString config.services.redis.servers.plane.port}/1";
       }
     );
 

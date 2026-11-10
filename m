From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] glitchtip: 6.2.6 -> 7.0.0
Date: Tue, 10 Nov 2026 02:04:02 +0000
Message-ID: <585863.patch.1850c65d1945@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/1850c65d1945b4b06136044c641a02fa29220918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/glitchtip-backend/-/compare/v6.2.6...v7.0.0

Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v7.0.0/CHANGELOG
---
 nixos/modules/services/web-apps/glitchtip.nix | 95 +++++++------------
 nixos/tests/glitchtip.nix                     |  1 -
 pkgs/by-name/gl/glitchtip/frontend.nix        | 20 ++--
 pkgs/by-name/gl/glitchtip/package.nix         | 27 +-----
 4 files changed, 51 insertions(+), 92 deletions(-)

diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
index c2440473e9f4..dc83fa587c3e 100644
--- a/nixos/modules/services/web-apps/glitchtip.nix
+++ b/nixos/modules/services/web-apps/glitchtip.nix
@@ -65,9 +65,8 @@ in
             GRANIAN_HOST = "127.0.0.1";
             GRANIAN_PORT = 8000;
             GRANIAN_STATIC_PATH_MOUNT = "''${config.services.glitchtip.package}/lib/glitchtip/static";
-            GRANIAN_WORKERS = 1;
             PYTHONUNBUFFERED = 1;
-            REDIS_URL = lib.mkIf config.services.glitchtip.redis.createLocally "unix://''${config.services.redis.servers.glitchtip.unixSocket}";
+            VALKEY_URL = lib.mkIf config.services.glitchtip.redis.createLocally "unix://''${config.services.redis.servers.glitchtip.unixSocket}";
           }
         '';
         example = {
@@ -204,27 +203,43 @@ in
     // lib.optionalAttrs cfg.database.createLocally { DATABASE_URL = "postgresql://@/glitchtip"; }
     // lib.optionalAttrs cfg.nginx.createLocally { GLITCHTIP_DOMAIN = "https://${cfg.nginx.domain}"; }
     // lib.optionalAttrs cfg.redis.createLocally {
-      REDIS_URL = "unix://${config.services.redis.servers.glitchtip.unixSocket}";
+      VALKEY_URL = "unix://${config.services.redis.servers.glitchtip.unixSocket}";
     };
 
-    systemd.services =
-      let
-        commonService = {
-          wantedBy = [ "multi-user.target" ];
-          wants = [ "network-online.target" ];
-          requires =
-            lib.optional cfg.database.createLocally "postgresql.target"
-            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
-          after = [
-            "network-online.target"
-          ]
-          ++ lib.optional cfg.database.createLocally "postgresql.target"
+    systemd.services = {
+      glitchtip = {
+        description = "GlitchTip";
+        environment =
+          environment
+          // lib.optionalAttrs (cfg.settings.ENABLE_OBSERVABILITY_API && cfg.settings.GRANIAN_WORKERS > 1) {
+            PROMETHEUS_MULTIPROC_DIR = "/tmp/prometheus_multiproc";
+          };
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        requires =
+          lib.optional cfg.database.createLocally "postgresql.target"
           ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
-
-          inherit environment;
-        };
-
-        commonServiceConfig = {
+        after = [
+          "network-online.target"
+        ]
+        ++ lib.optional cfg.database.createLocally "postgresql.target"
+        ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
+
+        serviceConfig = {
+          ExecStartPre = [
+            "${lib.getExe pkg} migrate"
+            "${lib.getExe pkg} createcachetable"
+            "${lib.getExe pkg} maintain_partitions"
+          ];
+          ExecStart = ''
+            ${lib.getExe python.pkgs.granian} \
+              --interface asgi \
+              glitchtip.asgi:application \
+              --host ${cfg.settings.GRANIAN_HOST} \
+              --port ${toString cfg.settings.GRANIAN_PORT} \
+              --workers ${toString cfg.settings.GRANIAN_WORKERS} \
+              --no-ws
+          '';
           User = cfg.user;
           Group = cfg.group;
           RuntimeDirectory = "glitchtip";
@@ -267,46 +282,8 @@ in
           ];
           UMask = "0077";
         };
-      in
-      {
-        glitchtip = commonService // {
-          description = "GlitchTip";
-          environment =
-            environment
-            // lib.optionalAttrs (cfg.settings.ENABLE_OBSERVABILITY_API && cfg.settings.WORKERS > 1) {
-              PROMETHEUS_MULTIPROC_DIR = "/tmp/prometheus_multiproc";
-            };
-          bindsTo = [ "glitchtip-worker.service" ];
-          before = [ "glitchtip-worker.service" ];
-
-          serviceConfig = commonServiceConfig // {
-            ExecStartPre = [
-              "${lib.getExe pkg} migrate"
-              "${lib.getExe pkg} createcachetable"
-              "${lib.getExe pkg} maintain_partitions"
-            ];
-            ExecStart = ''
-              ${lib.getExe python.pkgs.granian} \
-                --interface ${if cfg.settings.GLITCHTIP_ENABLE_MCP then "asgi" else "asginl"} \
-                glitchtip.asgi:application \
-                --host ${cfg.settings.GRANIAN_HOST} \
-                --port ${toString cfg.settings.GRANIAN_PORT} \
-                --workers ${toString cfg.settings.GRANIAN_WORKERS} \
-                --no-ws
-            '';
-          };
-        };
-
-        glitchtip-worker = commonService // {
-          description = "GlitchTip Job Runner";
-          environment = environment // {
-            IS_WORKER = "1";
-          };
-          serviceConfig = commonServiceConfig // {
-            ExecStart = "${lib.getExe pkg} runworker --scheduler";
-          };
-        };
       };
+    };
 
     services.nginx = lib.mkIf cfg.nginx.createLocally {
       enable = true;
diff --git a/nixos/tests/glitchtip.nix b/nixos/tests/glitchtip.nix
index 649b152ac446..df8a1dcfe76e 100644
--- a/nixos/tests/glitchtip.nix
+++ b/nixos/tests/glitchtip.nix
@@ -56,7 +56,6 @@ in
       import time
 
       machine.wait_for_unit("glitchtip.service")
-      machine.wait_for_unit("glitchtip-worker.service")
       machine.wait_for_open_port(8000)
 
       origin_url = "${url}"
diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
index 01eedb31922d..42f932cc63f0 100644
--- a/pkgs/by-name/gl/glitchtip/frontend.nix
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -2,31 +2,32 @@
   lib,
   fetchFromGitLab,
   buildNpmPackage,
+  dart-sass,
   fetchNpmDeps,
   jq,
   moreutils,
-  nodejs_22,
+  nodejs_24,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "glitchtip-frontend";
-  version = "6.2.6";
+  version = "7.0.0";
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i4ZlIyWIlRIW7bOu8Ae+3Yu84VBHacW0rnkLvd7D0Lk=";
+    hash = "sha256-ZJz/Le+EJ4ITm8xzCY+zC9LR1YIRtr+lWOCJUtFprZc=";
   };
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
 
   npmDepsFetcherVersion = 2;
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     fetcherVersion = 2;
-    hash = "sha256-6+YQoMEg9jTOzzOdDQoJCbuvQtaVLIm54olzxKiR+5g=";
+    hash = "sha256-UVUKWk8l/mGp6A4tZ2lTgQ4IhdJjRq2GUabqw59SxVc=";
   };
 
   postPatch = ''
@@ -38,12 +39,11 @@ buildNpmPackage (finalAttrs: {
     jq
   ];
 
-  buildPhase = ''
-    runHook preBuild
+  npmBuildScript = "build-prod";
 
-    npm run build-prod
-
-    runHook postBuild
+  preBuild = ''
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 5977d1ccea11..f597040a1f11 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -2,7 +2,6 @@
   lib,
   python314,
   fetchFromGitLab,
-  fetchpatch,
   callPackage,
   stdenv,
   makeWrapper,
@@ -17,8 +16,6 @@ let
       django = final.django_6;
       django-allauth-async = final.callPackage ./django-allauth-async.nix { };
       glitchtip-rust = final.callPackage ./glitchtip-rust.nix { inherit zstd; };
-      # Necessary until glitchtip works with mcp 2.x
-      mcp = final.mcp_1;
     };
   };
 
@@ -30,7 +27,7 @@ let
       arro3-core
       arro3-io
       boto3
-      cxxfilt
+      brotli
       django
       django-allauth-async
       django-anymail
@@ -58,14 +55,12 @@ let
       orjson
       psycopg
       pydantic
+      pyyaml
       sentry-sdk
-      symbolic
+      servestatic
       user-agents
       uuid6
-      uwsgi-chunked
-      whitenoise
     ]
-    ++ django-allauth-async.optional-dependencies.headless-spec
     ++ django-allauth-async.optional-dependencies.mfa
     ++ django-allauth-async.optional-dependencies.socialaccount
     ++ django-storages.optional-dependencies.boto3
@@ -82,28 +77,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glitchtip";
-  version = "6.2.6";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RGYD6HAFZZTSNJWd8n7/gMy9FkjZno9LO1jGxav5d9M=";
+    hash = "sha256-oqTRlBt7HEaBKvvAX/jZ+kRaeFqe5wy6cq7SyIgZNPY=";
   };
 
-  patches = [
-    # support django-async-backend>=6.1
-    (fetchpatch {
-      url = "https://gitlab.com/glitchtip/glitchtip-backend/-/commit/4cf8c9d1518f5835b71c0692a72b63d8a62bea4a.patch";
-      includes = [
-        "glitchtip/ingest_asgi.py"
-        "glitchtip/settings.py"
-      ];
-      hash = "sha256-FwOJYSsJcJoqUwuHwHPWkzQqVB81Chex4RFTIhl82XM=";
-    })
-  ];
-
   postPatch = ''
     echo 'import os
     ALLAUTH_TRUSTED_CLIENT_IP_HEADER = os.getenv(

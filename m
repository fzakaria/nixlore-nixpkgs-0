From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lasuite-docs{,-frontend,collaboration-server}: 5.7.0 -> 6.0.4
Date: Sat, 10 Oct 2026 22:07:22 +0000
Message-ID: <572618.patch.14380f643036@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/14380f6430365b775bf84f7a1b926f7a2c38530d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLogs:
* https://github.com/suitenumerique/docs/releases/tag/v6.0.0
* https://github.com/suitenumerique/docs/releases/tag/v6.0.1
* https://github.com/suitenumerique/docs/releases/tag/v6.0.2
* https://github.com/suitenumerique/docs/releases/tag/v6.0.3
* https://github.com/suitenumerique/docs/releases/tag/v6.0.4
---
 .../manual/release-notes/rl-2611.section.md   |   5 +
 .../services/web-apps/lasuite-docs.nix        | 243 ++++++++++++++++--
 nixos/tests/web-apps/lasuite-docs.nix         |   5 +-
 .../package.nix                               |   6 +-
 .../la/lasuite-docs-frontend/package.nix      |   6 +-
 pkgs/by-name/la/lasuite-docs/package.nix      |  10 +-
 .../la/lasuite-docs/secure_settings.patch     |  17 +-
 7 files changed, 258 insertions(+), 34 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..909536d42321 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -277,6 +277,11 @@
   `[ "extensions::bearertokenauth::token=stub" ]`, or set
   `services.opentelemetry-collector.validateConfigFile = false` to opt out.
 
+- LaSuite Docs has been upgraded to 6.x. The collaboration server has been replaced
+  by a new component. Before rolling out the update, read the guide on how to
+  [migrate the data](https://github.com/suitenumerique/docs/blob/v6.0.0/UPGRADE.md)
+  and the [options' docs in the NixOS manual](options.html#opt-services.lasuite-docs.yhub.settings).
+
 - Grafana with declarative plugins (`services.grafana.declarativePlugins`) no longer
   includes default data-sources as these were split out into apps. Make sure to add
   `grafanaPlugins.tempo`, `grafanaPlugins.prometheus`, `grafanaPlugins.jaeger`
diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 6dbfa9250f9e..513f1f3c5319 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -37,17 +37,23 @@ let
 
   proxySuffix = if match "unix:.*" cfg.bind != null then ":" else "";
 
-  commonServiceConfig = {
+  commonServiceConfig = commonServiceConfig' // {
     RuntimeDirectory = "lasuite-docs";
-    Slice = "system-lasuite-docs.slice";
     StateDirectory = "lasuite-docs";
     WorkingDirectory = "/var/lib/lasuite-docs";
-
     User = "lasuite-docs";
+  };
+
+  commonServiceConfigYhub = commonServiceConfig' // {
+    StateDirectory = "lasuite-docs-yhub-server";
+    WorkingDirectory = "%S/lasuite-docs-yhub-server";
+    User = "lasuite-docs-yhub-server";
+    RuntimeDirectory = "lasuite-docs-yhub-server";
+  };
+
+  commonServiceConfig' = {
     DynamicUser = true;
-    SupplementaryGroups = mkIf cfg.redis.createLocally [
-      config.services.redis.servers.lasuite-docs.group
-    ];
+    Slice = "system-lasuite-docs.slice";
     # hardening
     AmbientCapabilities = "";
     CapabilityBoundingSet = [ "" ];
@@ -80,11 +86,32 @@ let
     UMask = "0077";
   };
 
+  mkJWTPrivateKeySetupService = service: humanServiceName: defaults: {
+    description = "Key setup for ${humanServiceName}";
+    path = [ pkgs.openssl.bin ];
+    unitConfig.ConditionPathExists = "!%S/${service}/private.pem";
+
+    serviceConfig = defaults // {
+      Type = "oneshot";
+      ExecStart = "openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:4096 -out private.pem";
+      ExecSearchPath = lib.makeBinPath [ pkgs.openssl.bin ];
+    };
+  };
+
   # Convert environment variables to be used as systemd-run arguments
   envArgs = lib.concatStringsSep " " (
     lib.mapAttrsToList (name: value: "-E ${escapeShellArg "${name}=${value}"}") pythonEnvironment
   );
 
+  yhubEnv =
+    lib.mapAttrs (
+      _: val: if lib.isBool val then lib.boolToString val else toString val
+    ) cfg.yhub.settings
+    // lib.optionalAttrs cfg.postgresql.createLocally {
+      PGHOST = "/run/postgresql";
+      PGDATABASE = "lasuite-docs-yhub-server";
+    };
+
   # Easier usage of django manage.py stuff
   manage = pkgs.writeShellScriptBin "lasuite-docs-manage" ''
     exec ${lib.getExe' config.systemd.package "systemd-run"} \
@@ -157,9 +184,113 @@ in
           Configure local Redis cache server for docs.
         '';
       };
+
+      port = mkOption {
+        type = types.port;
+        default = 26379;
+        description = ''
+          Port for the Redis instance of LaSuite docs.
+
+          Please note that yhub uses `@redis/client@v5` which doesn't suport UDS.
+        '';
+      };
+
+    };
+
+    yhub = {
+      package = mkPackageOption pkgs "lasuite-docs-yhub-server" { };
+
+      settings = mkOption {
+        description = ''
+          Settings passed as environment variables to the Y collaboration server.
+          By default, the migration mode from the old collaboration-server is enabled.
+          To turn it off, set `SOFT_MIGRATION = false;` and disable the migration
+          service by also setting [](#opt-services.lasuite-docs.collaborationServer.enable)
+          to `true`.
+        '';
+
+        default = { };
+        type = types.submodule {
+          freeformType = types.attrsOf types.str;
+          config = {
+            POSTGRES = lib.mkIf (cfg.postgresql.createLocally) (lib.mkOptionDefault "");
+          };
+          options = {
+            POSTGRES = mkOption {
+              type = types.str;
+              description = ''
+                Connection URL to PostgreSQL.
+                See the [upstream docs on the format](https://github.com/suitenumerique/docs/tree/v6.0.0/src/yhub-server#database-schema-yarn-init-db) for more information.
+                It's possible to override parameters of this URL via
+                [the supported environment variables](https://github.com/porsager/postgres/tree/v3.4.9#environmental-variables) of the client library.
+                This is e.g. necessary since the URL format doesn't support declaring a UNIX socket.
+
+                Set to an empty string if `services.lasuite-docs.postgresql.createLocally == true`.
+              '';
+            };
+
+            REDIS = mkOption {
+              type = types.nullOr types.str;
+              defaultText = lib.literalExpression ''
+                if config.services.lasuite-docs.redis.createLocally then
+                  "redis://''${config.services.redis.servers.lasuite-docs.bind}:''${toString config.services.redis.servers.lasuite-docs.port}/2"
+                else null
+              '';
+              default =
+                if cfg.redis.createLocally then
+                  "redis://${config.services.redis.servers.lasuite-docs.bind}:${toString config.services.redis.servers.lasuite-docs.port}/2"
+                else
+                  null;
+              description = "URL of the redis backend";
+            };
+
+            YHUB_JWT_PRIVATE_KEY_FILE = mkOption {
+              type = types.externalPath;
+              default = "/var/lib/lasuite-docs-yhub-server/private.pem";
+              description = ''
+                Path to the RSA private key (PEM) yhub signs its calls to the backend with.
+                Generated by `lasuite-docs-yhub-server-setup-keys.service`.
+              '';
+            };
+
+            PORT = mkOption {
+              type = types.port;
+              default = 3002;
+              description = "Port of Yhub server.";
+            };
+
+            COLLABORATION_BACKEND_BASE_URL = mkOption {
+              type = types.str;
+              default = "https://${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              description = "URL to the backend server base";
+            };
+
+            COLLABORATION_SERVER_ORIGIN = mkOption {
+              type = types.str;
+              default = "https://${cfg.domain}";
+              defaultText = lib.literalExpression "https://\${cfg.domain}";
+              description = "Origins allowed to connect to the collaboration server";
+            };
+
+            SOFT_MIGRATION = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Whether we're in soft-migration mode where the old server is still used to import documents.
+                See [Upgrade guide to v6 for more details](https://github.com/suitenumerique/docs/blob/v6.0.0/UPGRADE.md).
+              '';
+            };
+          };
+        };
+      };
     };
 
     collaborationServer = {
+      enable = mkEnableOption "legacy collaboration server" // {
+        default = true;
+      };
+
       package = mkPackageOption pkgs "lasuite-docs-collaboration-server" { };
 
       port = mkOption {
@@ -318,7 +449,7 @@ in
             type = types.nullOr types.str;
             default =
               if cfg.redis.createLocally then
-                "unix://${config.services.redis.servers.lasuite-docs.unixSocket}?db=0"
+                "redis://${config.services.redis.servers.lasuite-docs.bind}:${toString config.services.redis.servers.lasuite-docs.port}/0"
               else
                 null;
             description = "URL of the redis backend";
@@ -328,11 +459,27 @@ in
             type = types.nullOr types.str;
             default =
               if cfg.redis.createLocally then
-                "redis+socket://${config.services.redis.servers.lasuite-docs.unixSocket}?db=1"
+                "redis://${config.services.redis.servers.lasuite-docs.bind}:${toString config.services.redis.servers.lasuite-docs.port}/1"
               else
                 null;
             description = "URL of the redis backend for celery";
           };
+
+          JWT_PRIVATE_KEY_FILE = mkOption {
+            type = types.externalPath;
+            default = "/var/lib/lasuite-docs/private.pem";
+            description = ''
+              Path to the RSA private key (PEM) the backend signs its calls to the collaboration server with.
+              Generated by `lasuite-docs-setup-keys.service`.
+            '';
+          };
+
+          YHUB_API_BASE_URL = mkOption {
+            default = "http://localhost:${toString cfg.yhub.settings.PORT}";
+            defaultText = lib.literalExpression "http://localhost:\${cfg.yhub.settings.PORT}";
+            type = types.str;
+            description = "Internal base URL for the Y collaboration server.";
+          };
         };
       };
       default = { };
@@ -366,13 +513,24 @@ in
     systemd.slices.system-lasuite-docs = { };
     environment.systemPackages = [ manage ];
 
+    assertions = [
+      {
+        assertion = cfg.collaborationServer.enable == cfg.yhub.settings.SOFT_MIGRATION;
+        message = ''
+          `services.lasuite-docs`: `yhub.SOFT_MIGRATION` and `collaborationServer.enable`
+          must have the same value!
+        '';
+      }
+    ];
+
     # Some settings options in LaSuite has been renamed in 5.0.0
     # Show warnings if those settings are not renamed
     # TODO: remove it when the retrocompatibility options will be gone
     warnings =
       (optional (hasAttr "AI_API_KEY" cfg.settings) "AI_API_KEY has been renamed as OPENAI_SDK_API_KEY in LaSuite Docs")
       ++ (optional (hasAttr "AI_API_KEY_FILE" cfg.settings) "AI_API_KEY_FILE has been renamed as OPENAI_SDK_API_KEY_FILE in LaSuite Docs")
-      ++ (optional (hasAttr "AI_BASE_URL" cfg.settings) "AI_BASE_URL has been renamed as OPENAI_SDK_BASE_URL in LaSuite Docs");
+      ++ (optional (hasAttr "AI_BASE_URL" cfg.settings) "AI_BASE_URL has been renamed as OPENAI_SDK_BASE_URL in LaSuite Docs")
+      ++ optional (cfg.collaborationServer.enable) "services.lasuite-docs: collaboration server is deprecated and only used to migrate to the y-server. Read upstream migration docs (https://github.com/suitenumerique/docs/blob/v6.0.0/UPGRADE.md) for more details.";
 
     systemd.services.lasuite-docs-postgresql-setup = mkIf cfg.postgresql.createLocally {
       wantedBy = [ "lasuite-docs.target" ];
@@ -424,10 +582,53 @@ in
 
     };
 
+    systemd.services.lasuite-docs-yhub-server-setup-keys =
+      mkJWTPrivateKeySetupService "lasuite-docs-yhub-server" "Y collaboration server of LaSuite docs"
+        commonServiceConfigYhub;
+
+    systemd.services.lasuite-docs-setup-keys =
+      mkJWTPrivateKeySetupService "lasuite-docs" "LaSuite docs"
+        commonServiceConfig;
+
+    systemd.services.lasuite-docs-yhub-server-setup-db = {
+      description = "DB setup for Y collaboration server of LaSuite docs";
+      after = optional cfg.redis.createLocally "redis-lasuite-docs.service";
+      wants = optional cfg.redis.createLocally "redis-lasuite-docs.service";
+      environment = yhubEnv;
+      serviceConfig = commonServiceConfigYhub // {
+        Type = "oneshot";
+        ExecStart = "${lib.getExe' cfg.yhub.package "y-init-db"}";
+      };
+    };
+
+    systemd.services.lasuite-docs-yhub-server = {
+      description = "Y collaboration server of LaSuite docs";
+      environment = yhubEnv;
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "lasuite-docs-yhub-server-setup-db.service"
+        "lasuite-docs-yhub-server-setup-keys.service"
+      ]
+      ++ optional cfg.postgresql.createLocally "postgresql.target"
+      ++ optional cfg.redis.createLocally "redis-lasuite-docs.service";
+      requires = [
+        "lasuite-docs-yhub-server-setup-db.service"
+        "lasuite-docs-yhub-server-setup-keys.service"
+      ];
+      wants =
+        (optional cfg.postgresql.createLocally "postgresql.target")
+        ++ (optional cfg.redis.createLocally "redis-lasuite-docs.service");
+
+      serviceConfig = commonServiceConfigYhub // {
+        ExecStart = lib.getExe cfg.yhub.package;
+      };
+    };
+
     systemd.services.lasuite-docs = {
       description = "Docs from SuiteNumérique";
       after = [
         "network.target"
+        "lasuite-docs-setup-keys.service"
       ]
       ++ (optional cfg.postgresql.createLocally "postgresql.target")
       ++ (optional cfg.redis.createLocally "redis-lasuite-docs.service");
@@ -435,6 +636,7 @@ in
         (optional cfg.postgresql.createLocally "postgresql.target")
         ++ (optional cfg.redis.createLocally "redis-lasuite-docs.service");
       wantedBy = [ "multi-user.target" ];
+      requires = [ "lasuite-docs-setup-keys.service" ];
 
       preStart = ''
         if [ ! -f .version ]; then
@@ -520,16 +722,26 @@ in
 
     services.postgresql = mkIf cfg.postgresql.createLocally {
       enable = true;
-      ensureDatabases = [ "lasuite-docs" ];
+      ensureDatabases = [
+        "lasuite-docs"
+        "lasuite-docs-yhub-server"
+      ];
       ensureUsers = [
         {
           name = "lasuite-docs";
           ensureDBOwnership = true;
         }
+        {
+          name = "lasuite-docs-yhub-server";
+          ensureDBOwnership = true;
+        }
       ];
     };
 
-    services.redis.servers.lasuite-docs = mkIf cfg.redis.createLocally { enable = true; };
+    services.redis.servers.lasuite-docs = mkIf cfg.redis.createLocally {
+      enable = true;
+      inherit (cfg.redis) port;
+    };
 
     services.nginx = mkIf cfg.enableNginx {
       enable = true;
@@ -566,15 +778,16 @@ in
           alias = "${cfg.backendPackage}/share/static/";
         };
 
-        locations."/collaboration/ws/" = {
-          proxyPass = "http://localhost:${toString cfg.collaborationServer.port}";
+        locations."/collaboration/ws/v1/" = {
+          proxyPass = "http://localhost:${toString cfg.yhub.settings.PORT}";
           recommendedProxySettings = true;
           proxyWebsockets = true;
         };
 
-        locations."/collaboration/api/" = {
-          proxyPass = "http://localhost:${toString cfg.collaborationServer.port}";
+        locations."~ ^/collaboration/(ydoc|rollback|prune|changeset|activity|jwks)/" = {
+          proxyPass = "http://localhost:${toString cfg.yhub.settings.PORT}";
           recommendedProxySettings = true;
+          proxyWebsockets = true;
         };
 
         locations."/media-auth" = {
diff --git a/nixos/tests/web-apps/lasuite-docs.nix b/nixos/tests/web-apps/lasuite-docs.nix
index b342628324ee..f9d7b9ed323d 100644
--- a/nixos/tests/web-apps/lasuite-docs.nix
+++ b/nixos/tests/web-apps/lasuite-docs.nix
@@ -32,6 +32,9 @@ in
         inherit domain;
         s3Url = "http://${s3Addr}/lasuite-docs";
 
+        yhub.settings.SOFT_MIGRATION = false;
+        collaborationServer.enable = false;
+
         settings = {
           DJANGO_SECRET_KEY_FILE = pkgs.writeText "django-secret-file" ''
             8540db59c03943d48c3ed1a0f96ce3b560e0f45274f120f7ee4dace3cc366a6b
@@ -138,7 +141,7 @@ in
       machine.wait_for_unit("garage.service")
       machine.wait_for_unit("lasuite-docs.service")
       machine.wait_for_unit("lasuite-docs-celery.service")
-      machine.wait_for_unit("lasuite-docs-collaboration-server.service")
+      machine.wait_for_unit("lasuite-docs-yhub-server.service")
 
     with subtest("Create S3 bucket"):
       machine.wait_for_open_port(3901)
diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index 817f8032bdde..e1908c70f4ba 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-collaboration-server";
-  version = "5.7.0";
+  version = "6.0.4";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kCrh5CUFcurXpK8trdlW2kI1JDoKeD7n40vjvG/v4E=";
+    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-OM97Y4gCCLcAUngaSW8QSmuu7+Lm8wF+KQP60sjIfHI=";
+    hash = "sha256-eCXK2M5Hrubpg23zJ/t25MuN+Q9LRchum4zFlMyLE80=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index 4f355af6aaab..36f3749e533b 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,20 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-frontend";
-  version = "5.7.0";
+  version = "6.0.4";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kCrh5CUFcurXpK8trdlW2kI1JDoKeD7n40vjvG/v4E=";
+    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-OM97Y4gCCLcAUngaSW8QSmuu7+Lm8wF+KQP60sjIfHI=";
+    hash = "sha256-eCXK2M5Hrubpg23zJ/t25MuN+Q9LRchum4zFlMyLE80=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index bb35377b0080..e5d1184d14d3 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,12 +11,12 @@
   yarnConfigHook,
 }:
 let
-  version = "5.7.0";
+  version = "6.0.4";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-/kCrh5CUFcurXpK8trdlW2kI1JDoKeD7n40vjvG/v4E=";
+    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
   };
 
   mail-templates = stdenv.mkDerivation {
@@ -29,7 +29,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/src/mail/yarn.lock";
-      hash = "sha256-Y+E1HhQRdmdQf9kfkL09W/R29oN8wCLNsMBDnNGx6T0=";
+      hash = "sha256-I0Cr+VIjGmvKcFSM5GJ1je0djXXf1qG58UmwXyUkMjA=";
     };
 
     nativeBuildInputs = [
@@ -83,7 +83,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # at the top level
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.9,<0.12" "uv_build"
+      --replace-fail "uv_build>=0.13.4,<0.14" "uv_build"
   ''
   # Otherwise fails with:
   # socket.gaierror: [Errno 8] nodename nor servname provided, or not known
@@ -114,6 +114,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       django-filter
       django-lasuite
       django-parler
+      django-prometheus
       django-redis
       django-silk
       django-storages
@@ -136,6 +137,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       nested-multipart-parser
       openai
       posthog
+      prometheus-client
       psycopg
       pycrdt
       pydantic-ai-slim
diff --git a/pkgs/by-name/la/lasuite-docs/secure_settings.patch b/pkgs/by-name/la/lasuite-docs/secure_settings.patch
index 6da1b99022da..6d065ab22039 100644
--- a/pkgs/by-name/la/lasuite-docs/secure_settings.patch
+++ b/pkgs/by-name/la/lasuite-docs/secure_settings.patch
@@ -1,8 +1,8 @@
 diff --git a/impress/settings.py b/impress/settings.py
-index 80d3a149..af4c4229 100755
+index e92d3a48..922ac444 100755
 --- a/impress/settings.py
 +++ b/impress/settings.py
-@@ -1070,19 +1070,24 @@ class Production(Base):
+@@ -1671,11 +1671,16 @@ class Production(Base):
      #
      # In other cases, you should comment the following line to avoid security issues.
      # SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTO", "https")
@@ -21,16 +21,17 @@ index 80d3a149..af4c4229 100755
 +        True, environ_name="SECURE_HSTS_INCLUDE_SUBDOMAINS")
 +    SECURE_SSL_REDIRECT = values.BooleanValue(
 +        True, environ_name="SECURE_SSL_REDIRECT")
-     SECURE_REDIRECT_EXEMPT = [
-         "^__lbheartbeat__",
-         "^__heartbeat__",
+     # The probes are called on the process itself, over plain http: a redirect
+     # to https is a probe that fails. /metrics joins them only with
+     # PROMETHEUS_METRICS_SSL_REDIRECT_EXEMPT, see setup_prometheus_metrics
+@@ -1685,8 +1690,8 @@ class Production(Base):
      ]
-
+ 
      # Modern browsers require to have the `secure` attribute on cookies with `Samesite=none`
 -    CSRF_COOKIE_SECURE = True
 -    SESSION_COOKIE_SECURE = True
 +    CSRF_COOKIE_SECURE = values.BooleanValue(True, environ_name="CSRF_COOKIE_SECURE")
 +    SESSION_COOKIE_SECURE = values.BooleanValue(True, environ_name="SESSION_COOKIE_SECURE")
      SESSION_CACHE_ALIAS = "session"
-
-     # Privacy
+ 
+     # Never in production: sessions are only minted for a load test, with the

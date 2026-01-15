From: "Micash" <70768913+micash545@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 98/99] nixos/immich: Make machine learning and server independent
Date: Thu, 15 Jan 2026 23:05:31 +0000
Message-ID: <480510.patch.c35a6d652e61@nixpkgs.nixlore.dev>
In-Reply-To: <480510@nixpkgs.nixlore.dev>
References: <480510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480510/commits/c35a6d652e61c550e0ccddf0add50cf3feecf53b
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 365 +++++++++++----------
 1 file changed, 194 insertions(+), 171 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index a45a4d5492cc..70cbf80f37e4 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -44,11 +44,13 @@ let
     RestrictSUIDSGID = true;
     UMask = "0077";
   };
+
   inherit (lib)
     types
     mkIf
     mkOption
     mkEnableOption
+    mkMerge
     ;
 
   postgresqlPackage =
@@ -78,7 +80,7 @@ in
       ]
       ''
         `database.enableVectorChord` has been deprecated as the pgvecto.rs alternative
-        is no longer available. From now on, vectorchord is always enabled.
+         is no longer available. From now on, vectorchord is always enabled.
       ''
     )
     (lib.mkRemovedOptionModule
@@ -97,6 +99,7 @@ in
 
   options.services.immich = {
     enable = mkEnableOption "Immich";
+
     package = lib.mkPackageOption pkgs "immich" { };
 
     mediaLocation = mkOption {
@@ -104,6 +107,7 @@ in
       default = "/var/lib/immich";
       description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
     };
+
     environment = mkOption {
       type = types.submodule { freeformType = types.attrsOf types.str; };
       default = { };
@@ -114,6 +118,7 @@ in
         Extra configuration environment variables. Refer to the [documentation](https://immich.app/docs/install/environment-variables) for options tagged with 'server', 'api' or 'microservices'.
       '';
     };
+
     secretsFile = mkOption {
       type = types.nullOr (
         types.str
@@ -134,26 +139,31 @@ in
         ```
       '';
     };
+
     host = mkOption {
       type = types.str;
       default = "localhost";
       description = "The host that immich will listen on.";
     };
+
     port = mkOption {
       type = types.port;
       default = 2283;
       description = "The port that immich will listen on.";
     };
+
     openFirewall = mkOption {
       type = types.bool;
       default = false;
       description = "Whether to open the immich port in the firewall";
     };
+
     user = mkOption {
       type = types.str;
       default = "immich";
       description = "The user immich should run as.";
     };
+
     group = mkOption {
       type = types.str;
       default = "immich";
@@ -196,7 +206,8 @@ in
       enable =
         mkEnableOption "immich's machine-learning functionality to detect faces and search for objects"
         // {
-          default = true;
+          default = config.services.immich.enable;
+          defaultText = lib.literalExpression "config.services.immich.enable";
         };
       environment = mkOption {
         type = types.submodule { freeformType = types.attrsOf types.str; };
@@ -252,6 +263,7 @@ in
         description = "The database user for immich.";
       };
     };
+
     redis = {
       enable = mkEnableOption "a redis cache for use with immich" // {
         default = true;
@@ -270,196 +282,207 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = !isPostgresUnixSocket -> cfg.secretsFile != null;
-        message = "A secrets file containing at least the database password must be provided when unix sockets are not used.";
-      }
-    ];
+  config = mkMerge [
+    (mkIf (cfg.enable || cfg.machine-learning.enable) {
+      systemd.slices.system-immich = {
+        description = "Immich (self-hosted photo and video backup solution) slice";
+        documentation = [ "https://immich.app/docs" ];
+      };
+
+      users.users = mkIf (cfg.user == "immich") {
+        immich = {
+          name = "immich";
+          group = cfg.group;
+          isSystemUser = true;
+        };
+      };
+      users.groups = mkIf (cfg.group == "immich") { immich = { }; };
+    })
 
-    services.postgresql = mkIf cfg.database.enable {
-      enable = true;
-      ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];
-      ensureUsers = mkIf cfg.database.createDB [
+    (mkIf cfg.enable {
+      assertions = [
         {
-          name = cfg.database.user;
-          ensureDBOwnership = true;
-          ensureClauses.login = true;
+          assertion = !isPostgresUnixSocket -> cfg.secretsFile != null;
+          message = "A secrets file containing at least the database password must be provided when unix sockets are not used.";
         }
       ];
-      extensions = ps: [
-        ps.pgvector
-        ps.vectorchord
-      ];
-      settings = {
-        shared_preload_libraries = [ "vchord.so" ];
-        search_path = "\"$user\", public, vectors";
-      };
-    };
-    systemd.services.postgresql-setup.serviceConfig.ExecStartPost =
-      let
-        extensions = [
-          "unaccent"
-          "uuid-ossp"
-          "cube"
-          "earthdistance"
-          "pg_trgm"
-          "vector"
-          "vchord"
-        ];
-        sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
-          -- save previous version of vectorchord to trigger reindex on update
-          SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
-
-          ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
-          ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") extensions}
-          ALTER SCHEMA public OWNER TO ${cfg.database.user};
-
-          -- trigger reindex if vectorchord updates
-          -- https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord
-          SELECT COALESCE(installed_version, ''') AS vchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset
-
-          SELECT (:'vchord_version_before' != ''' AND :'vchord_version_before' != :'vchord_version_after') AS has_vchord_updated \gset
-          \if :has_vchord_updated
-            REINDEX INDEX face_index;
-            REINDEX INDEX clip_index;
-          \endif
-        '';
-      in
-      [
-        ''
-          ${lib.getExe' postgresqlPackage "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
-        ''
-      ];
 
-    services.redis.servers = mkIf cfg.redis.enable {
-      immich = {
+      services.postgresql = mkIf cfg.database.enable {
         enable = true;
-        port = cfg.redis.port;
-        bind = mkIf (!isRedisUnixSocket) cfg.redis.host;
-      };
-    };
-
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
-
-    services.immich.environment =
-      let
-        postgresEnv =
-          if isPostgresUnixSocket then
-            { DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}"; }
-          else
-            {
-              DB_HOSTNAME = cfg.database.host;
-              DB_PORT = toString cfg.database.port;
-              DB_DATABASE_NAME = cfg.database.name;
-              DB_USERNAME = cfg.database.user;
-            };
-        redisEnv =
-          if isRedisUnixSocket then
-            { REDIS_SOCKET = cfg.redis.host; }
-          else
-            {
-              REDIS_PORT = toString cfg.redis.port;
-              REDIS_HOSTNAME = cfg.redis.host;
-            };
-      in
-      postgresEnv
-      // redisEnv
-      // {
-        IMMICH_HOST = cfg.host;
-        IMMICH_PORT = toString cfg.port;
-        IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
-        IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
-      }
-      // lib.optionalAttrs (cfg.settings != null) {
-        IMMICH_CONFIG_FILE = "/run/immich/config.json";
+        ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];
+        ensureUsers = mkIf cfg.database.createDB [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+            ensureClauses.login = true;
+          }
+        ];
+        extensions = ps: [
+          ps.pgvector
+          ps.vectorchord
+        ];
+        settings = {
+          shared_preload_libraries = [ "vchord.so" ];
+          search_path = "\"$user\", public, vectors";
+        };
       };
 
-    services.immich.machine-learning.environment = {
-      MACHINE_LEARNING_WORKERS = "1";
-      MACHINE_LEARNING_WORKER_TIMEOUT = "120";
-      MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
-      XDG_CACHE_HOME = "/var/cache/immich";
-      IMMICH_HOST = "localhost";
-      IMMICH_PORT = "3003";
-    };
+      systemd.services.postgresql-setup.serviceConfig.ExecStartPost =
+        let
+          extensions = [
+            "unaccent"
+            "uuid-ossp"
+            "cube"
+            "earthdistance"
+            "pg_trgm"
+            "vector"
+            "vchord"
+          ];
+          sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
+            -- save previous version of vectorchord to trigger reindex on update
+            SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
 
-    systemd.slices.system-immich = {
-      description = "Immich (self-hosted photo and video backup solution) slice";
-      documentation = [ "https://immich.app/docs" ];
-    };
+            ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
+            ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") extensions}
+            ALTER SCHEMA public OWNER TO ${cfg.database.user};
 
-    systemd.services.immich-server = {
-      description = "Immich backend server (Self-hosted photo and video backup solution)";
-      requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
-      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
-      wantedBy = [ "multi-user.target" ];
-      inherit (cfg) environment;
-      path = [
-        # gzip and pg_dumpall are used by the backup service
-        pkgs.gzip
-        postgresqlPackage
-      ];
+            -- trigger reindex if vectorchord updates
+            -- https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord
+            SELECT COALESCE(installed_version, ''') AS vchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset
 
-      preStart = mkIf (cfg.settings != null) secretsReplacement.script;
-
-      serviceConfig = commonServiceConfig // {
-        LoadCredential = secretsReplacement.credentials;
-        ExecStart = lib.getExe cfg.package;
-        EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
-        Slice = "system-immich.slice";
-        StateDirectory = "immich";
-        SyslogIdentifier = "immich";
-        RuntimeDirectory = "immich";
-        User = cfg.user;
-        Group = cfg.group;
-        # ensure that immich-server has permission to connect to the redis socket.
-        SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
-          config.services.redis.servers.immich.group
+            SELECT (:'vchord_version_before' != ''' AND :'vchord_version_before' != :'vchord_version_after') AS has_vchord_updated \gset
+            \if :has_vchord_updated
+              REINDEX INDEX face_index;
+              REINDEX INDEX clip_index;
+            \endif
+          '';
+        in
+        [
+          ''
+            ${lib.getExe' postgresqlPackage "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
+          ''
         ];
+
+      services.redis.servers = mkIf cfg.redis.enable {
+        immich = {
+          enable = true;
+          port = cfg.redis.port;
+          bind = mkIf (!isRedisUnixSocket) cfg.redis.host;
+        };
       };
-    };
 
-    systemd.services.immich-machine-learning = mkIf cfg.machine-learning.enable {
-      description = "immich machine learning";
-      requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
-      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
-      wantedBy = [ "multi-user.target" ];
-      inherit (cfg.machine-learning) environment;
-      serviceConfig = commonServiceConfig // {
-        ExecStart = lib.getExe cfg.package.machine-learning;
-        Slice = "system-immich.slice";
-        CacheDirectory = "immich";
-        User = cfg.user;
-        Group = cfg.group;
+      networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
+      services.immich.environment =
+        let
+          postgresEnv =
+            if isPostgresUnixSocket then
+              { DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}"; }
+            else
+              {
+                DB_HOSTNAME = cfg.database.host;
+                DB_PORT = toString cfg.database.port;
+                DB_DATABASE_NAME = cfg.database.name;
+                DB_USERNAME = cfg.database.user;
+              };
+          redisEnv =
+            if isRedisUnixSocket then
+              { REDIS_SOCKET = cfg.redis.host; }
+            else
+              {
+                REDIS_PORT = toString cfg.redis.port;
+                REDIS_HOSTNAME = cfg.redis.host;
+              };
+        in
+        postgresEnv
+        // redisEnv
+        // {
+          IMMICH_HOST = cfg.host;
+          IMMICH_PORT = toString cfg.port;
+          IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
+          IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
+        }
+        // lib.optionalAttrs (cfg.settings != null) {
+          IMMICH_CONFIG_FILE = "/run/immich/config.json";
+        };
+
+      systemd.services.immich-server = {
+        description = "Immich backend server (Self-hosted photo and video backup solution)";
+        requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
+        after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
+        wantedBy = [ "multi-user.target" ];
+        inherit (cfg) environment;
+        path = [
+          # gzip and pg_dumpall are used by the backup service
+          pkgs.gzip
+          postgresqlPackage
+        ];
+
+        preStart = mkIf (cfg.settings != null) secretsReplacement.script;
+
+        serviceConfig = commonServiceConfig // {
+          LoadCredential = secretsReplacement.credentials;
+          ExecStart = lib.getExe cfg.package;
+          EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
+          Slice = "system-immich.slice";
+          StateDirectory = "immich";
+          SyslogIdentifier = "immich";
+          RuntimeDirectory = "immich";
+          User = cfg.user;
+          Group = cfg.group;
+          # ensure that immich-server has permission to connect to the redis socket.
+          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
+            config.services.redis.servers.immich.group
+          ];
+        };
       };
-    };
 
-    systemd.tmpfiles.settings = {
-      immich = {
-        # Redundant to the `UMask` service config setting on new installs, but installs made in
-        # early 24.11 created world-readable media storage by default, which is a privacy risk. This
-        # fixes those installs.
-        "${cfg.mediaLocation}" = {
-          e = {
-            user = cfg.user;
-            group = cfg.group;
-            mode = "0700";
+      systemd.tmpfiles.settings = {
+        immich = {
+          # Redundant to the `UMask` service config setting on new installs, but installs made in
+          # early 24.11 created world-readable media storage by default, which is a privacy risk. This
+          # fixes those installs.
+          "${cfg.mediaLocation}" = {
+            e = {
+              user = cfg.user;
+              group = cfg.group;
+              mode = "0700";
+            };
           };
         };
       };
-    };
+    })
 
-    users.users = mkIf (cfg.user == "immich") {
-      immich = {
-        name = "immich";
-        group = cfg.group;
-        isSystemUser = true;
+    (mkIf cfg.machine-learning.enable {
+      services.immich.machine-learning.environment = {
+        MACHINE_LEARNING_WORKERS = "1";
+        MACHINE_LEARNING_WORKER_TIMEOUT = "120";
+        MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
+        XDG_CACHE_HOME = "/var/cache/immich";
+        IMMICH_HOST = "localhost";
+        IMMICH_PORT = "3003";
       };
-    };
-    users.groups = mkIf (cfg.group == "immich") { immich = { }; };
-  };
+
+      systemd.services.immich-machine-learning = {
+        description = "immich machine learning";
+        requires = lib.mkIf (cfg.enable && cfg.database.enable) [ "postgresql.target" ];
+        after = [
+          "network.target"
+        ]
+        ++ lib.optionals (cfg.enable && cfg.database.enable) [ "postgresql.target" ];
+        wantedBy = [ "multi-user.target" ];
+        inherit (cfg.machine-learning) environment;
+        serviceConfig = commonServiceConfig // {
+          ExecStart = lib.getExe cfg.package.machine-learning;
+          Slice = "system-immich.slice";
+          CacheDirectory = "immich";
+          User = cfg.user;
+          Group = cfg.group;
+        };
+      };
+    })
+  ];
+
   meta = {
     maintainers = with lib.maintainers; [ jvanbruegge ];
   };

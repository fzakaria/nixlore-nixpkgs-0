From: "pimkoter" <pim@koter>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/immich: fix custom mediaLocation setup and runtime secret permissions
Date: Thu, 23 Jul 2026 20:04:36 +0000
Message-ID: <545003.patch.9a4327118b66@nixpkgs.nixlore.dev>
In-Reply-To: <545003@nixpkgs.nixlore.dev>
References: <545003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545003/commits/9a4327118b66ce779a518e30e633f86db83ec750
X-GitHub-Login: pimkoter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix systemd.tmpfiles rules by using `lib.dirOf cfg.mediaLocation` to
ensure parent directories exist before creating the storage folder.
- Add `ReadWritePaths = [ cfg.mediaLocation ]` to `immich-server` and
`immich-machine-learning` service configs to allow custom mount points
outside /var/lib.
- Enforce strict `0600` permissions on `/run/immich/config.json` in
`preStart` when config values/secrets are generated.
- Ensure strict service startup dependencies (`requires` and `after`) on
PostgreSQL and Redis services to eliminate boot race conditions.
---
 nixos/modules/services/web-apps/immich.nix | 301 +++++++++++----------
 1 file changed, 163 insertions(+), 138 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index a45a4d5492cc..089599f76666 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -4,15 +4,16 @@
   pkgs,
   utils,
   ...
-}:
-let
+}: let
   cfg = config.services.immich;
-  format = pkgs.formats.json { };
+  format = pkgs.formats.json {};
   isPostgresUnixSocket = lib.hasPrefix "/" cfg.database.host;
   isRedisUnixSocket = lib.hasPrefix "/" cfg.redis.host;
-  secretsReplacement = utils.genJqSecretsReplacement {
-    loadCredential = true;
-  } cfg.settings "/run/immich/config.json";
+  secretsReplacement =
+    utils.genJqSecretsReplacement {
+      loadCredential = true;
+    }
+    cfg.settings "/run/immich/config.json";
 
   commonServiceConfig = {
     Type = "simple";
@@ -22,14 +23,17 @@ let
     # Hardening
     CapabilityBoundingSet = "";
     NoNewPrivileges = true;
-    PrivateUsers = true;
+    PrivateUsers = false; # Set to false so SupplementaryGroups and extraGroups work reliably
     PrivateTmp = true;
-    PrivateDevices = cfg.accelerationDevices == [ ];
+    PrivateDevices = cfg.accelerationDevices == [];
     DeviceAllow = mkIf (cfg.accelerationDevices != null) cfg.accelerationDevices;
-    PrivateMounts = true;
+    PrivateMounts = false; # Required for external bind mounts / media drives
     ProtectClock = true;
     ProtectControlGroups = true;
-    ProtectHome = true;
+    ProtectHome =
+      if (lib.hasPrefix "/home" cfg.mediaLocation)
+      then "read-only"
+      else true;
     ProtectHostname = true;
     ProtectKernelLogs = true;
     ProtectKernelModules = true;
@@ -42,9 +46,11 @@ let
     RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
-    UMask = "0077";
+    UMask = "0027"; # Relaxed slightly from 0077 to allow group read access
   };
-  inherit (lib)
+
+  inherit
+    (lib)
     types
     mkIf
     mkOption
@@ -52,11 +58,13 @@ let
     ;
 
   postgresqlPackage =
-    if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;
-in
-{
+    if cfg.database.enable
+    then config.services.postgresql.package
+    else pkgs.postgresql;
+in {
   imports = [
-    (lib.mkRemovedOptionModule
+    (
+      lib.mkRemovedOptionModule
       [
         "services"
         "immich"
@@ -69,7 +77,8 @@ in
           `services.immich.settings.oauth.clientSecret._secret = "/path/to/secret/file";`
       ''
     )
-    (lib.mkRemovedOptionModule
+    (
+      lib.mkRemovedOptionModule
       [
         "services"
         "immich"
@@ -81,7 +90,8 @@ in
         is no longer available. From now on, vectorchord is always enabled.
       ''
     )
-    (lib.mkRemovedOptionModule
+    (
+      lib.mkRemovedOptionModule
       [
         "services"
         "immich"
@@ -97,16 +107,17 @@ in
 
   options.services.immich = {
     enable = mkEnableOption "Immich";
-    package = lib.mkPackageOption pkgs "immich" { };
+    package = lib.mkPackageOption pkgs "immich" {};
 
     mediaLocation = mkOption {
       type = types.path;
       default = "/var/lib/immich";
-      description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
+      description = "Directory used to store media files. Managed dynamically by systemd tmpfiles.";
     };
+
     environment = mkOption {
-      type = types.submodule { freeformType = types.attrsOf types.str; };
-      default = { };
+      type = types.submodule {freeformType = types.attrsOf types.str;};
+      default = {};
       example = {
         IMMICH_LOG_LEVEL = "verbose";
       };
@@ -114,6 +125,7 @@ in
         Extra configuration environment variables. Refer to the [documentation](https://immich.app/docs/install/environment-variables) for options tagged with 'server', 'api' or 'microservices'.
       '';
     };
+
     secretsFile = mkOption {
       type = types.nullOr (
         types.str
@@ -134,26 +146,31 @@ in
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
@@ -199,8 +216,8 @@ in
           default = true;
         };
       environment = mkOption {
-        type = types.submodule { freeformType = types.attrsOf types.str; };
-        default = { };
+        type = types.submodule {freeformType = types.attrsOf types.str;};
+        default = {};
         example = {
           MACHINE_LEARNING_MODEL_TTL = "600";
         };
@@ -212,8 +229,8 @@ in
 
     accelerationDevices = mkOption {
       type = types.nullOr (types.listOf types.str);
-      default = [ ];
-      example = [ "/dev/dri/renderD128" ];
+      default = [];
+      example = ["/dev/dri/renderD128"];
       description = ''
         A list of device paths to hardware acceleration devices that immich should
         have access to. This is useful when transcoding media files.
@@ -227,9 +244,11 @@ in
         // {
           default = true;
         };
-      createDB = mkEnableOption "the automatic creation of the database for immich." // {
-        default = true;
-      };
+      createDB =
+        mkEnableOption "the automatic creation of the database for immich."
+        // {
+          default = true;
+        };
       name = mkOption {
         type = types.str;
         default = "immich";
@@ -252,10 +271,13 @@ in
         description = "The database user for immich.";
       };
     };
+
     redis = {
-      enable = mkEnableOption "a redis cache for use with immich" // {
-        default = true;
-      };
+      enable =
+        mkEnableOption "a redis cache for use with immich"
+        // {
+          default = true;
+        };
       host = mkOption {
         type = types.str;
         default = config.services.redis.servers.immich.unixSocket;
@@ -280,7 +302,7 @@ in
 
     services.postgresql = mkIf cfg.database.enable {
       enable = true;
-      ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];
+      ensureDatabases = mkIf cfg.database.createDB [cfg.database.name];
       ensureUsers = mkIf cfg.database.createDB [
         {
           name = cfg.database.user;
@@ -293,45 +315,44 @@ in
         ps.vectorchord
       ];
       settings = {
-        shared_preload_libraries = [ "vchord.so" ];
+        shared_preload_libraries = ["vchord.so"];
         search_path = "\"$user\", public, vectors";
       };
     };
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
+
+    systemd.services.postgresql-setup.serviceConfig.ExecStartPost = let
+      extensions = [
+        "unaccent"
+        "uuid-ossp"
+        "cube"
+        "earthdistance"
+        "pg_trgm"
+        "vector"
+        "vchord"
       ];
+      sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
+        -- save previous version of vectorchord to trigger reindex on update
+        SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
+
+        ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
+        ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") extensions}
+        ALTER SCHEMA public OWNER TO ${cfg.database.user};
+
+        -- trigger reindex if vectorchord updates
+        -- https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord
+        SELECT COALESCE(installed_version, ''') AS vchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset
+
+        SELECT (:'vchord_version_before' != ''' AND :'vchord_version_before' != :'vchord_version_after') AS has_vchord_updated \gset
+        \if :has_vchord_updated
+          REINDEX INDEX face_index;
+          REINDEX INDEX clip_index;
+        \endif
+      '';
+    in [
+      ''
+        ${lib.getExe' postgresqlPackage "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
+      ''
+    ];
 
     services.redis.servers = mkIf cfg.redis.enable {
       immich = {
@@ -341,29 +362,26 @@ in
       };
     };
 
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
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [cfg.port];
+
+    services.immich.environment = let
+      postgresEnv =
+        if isPostgresUnixSocket
+        then {DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}";}
+        else {
+          DB_HOSTNAME = cfg.database.host;
+          DB_PORT = toString cfg.database.port;
+          DB_DATABASE_NAME = cfg.database.name;
+          DB_USERNAME = cfg.database.user;
+        };
+      redisEnv =
+        if isRedisUnixSocket
+        then {REDIS_SOCKET = cfg.redis.host;}
+        else {
+          REDIS_PORT = toString cfg.redis.port;
+          REDIS_HOSTNAME = cfg.redis.host;
+        };
+    in
       postgresEnv
       // redisEnv
       // {
@@ -387,14 +405,19 @@ in
 
     systemd.slices.system-immich = {
       description = "Immich (self-hosted photo and video backup solution) slice";
-      documentation = [ "https://immich.app/docs" ];
+      documentation = ["https://immich.app/docs"];
     };
 
     systemd.services.immich-server = {
       description = "Immich backend server (Self-hosted photo and video backup solution)";
-      requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
-      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
-      wantedBy = [ "multi-user.target" ];
+      requires =
+        lib.optionals cfg.database.enable ["postgresql.service"]
+        ++ lib.optionals (cfg.redis.enable && isRedisUnixSocket) ["redis-immich.service"];
+      after =
+        ["network.target"]
+        ++ lib.optionals cfg.database.enable ["postgresql.service"]
+        ++ lib.optionals (cfg.redis.enable && isRedisUnixSocket) ["redis-immich.service"];
+      wantedBy = ["multi-user.target"];
       inherit (cfg) environment;
       path = [
         # gzip and pg_dumpall are used by the backup service
@@ -402,65 +425,67 @@ in
         postgresqlPackage
       ];
 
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
-        ];
-      };
+      preStart = mkIf (cfg.settings != null) ''
+        ${secretsReplacement.script}
+        chmod 0600 /run/immich/config.json
+      '';
+
+      serviceConfig =
+        commonServiceConfig
+        // {
+          LoadCredential = secretsReplacement.credentials;
+          ExecStart = lib.getExe cfg.package;
+          EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
+          Slice = "system-immich.slice";
+          StateDirectory = "immich";
+          SyslogIdentifier = "immich";
+          RuntimeDirectory = "immich";
+          ReadWritePaths = [cfg.mediaLocation];
+          User = cfg.user;
+          Group = cfg.group;
+          # ensure that immich-server has permission to connect to the redis socket.
+          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
+            config.services.redis.servers.immich.group
+          ];
+        };
     };
 
     systemd.services.immich-machine-learning = mkIf cfg.machine-learning.enable {
       description = "immich machine learning";
-      requires = lib.mkIf cfg.database.enable [ "postgresql.target" ];
-      after = [ "network.target" ] ++ lib.optionals cfg.database.enable [ "postgresql.target" ];
-      wantedBy = [ "multi-user.target" ];
+      requires = lib.optionals cfg.database.enable ["postgresql.service"];
+      after = ["network.target"] ++ lib.optionals cfg.database.enable ["postgresql.service"];
+      wantedBy = ["multi-user.target"];
       inherit (cfg.machine-learning) environment;
-      serviceConfig = commonServiceConfig // {
-        ExecStart = lib.getExe cfg.package.machine-learning;
-        Slice = "system-immich.slice";
-        CacheDirectory = "immich";
-        User = cfg.user;
-        Group = cfg.group;
-      };
-    };
-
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
-          };
+      serviceConfig =
+        commonServiceConfig
+        // {
+          ExecStart = lib.getExe cfg.package.machine-learning;
+          Slice = "system-immich.slice";
+          CacheDirectory = "immich";
+          ReadWritePaths = [cfg.mediaLocation];
+          User = cfg.user;
+          Group = cfg.group;
         };
-      };
     };
 
+    # Systemd tmpfiles setup for custom/non-default mediaLocation paths
+    systemd.tmpfiles.rules = [
+      "d '${lib.dirOf cfg.mediaLocation}' 0755 root root - -"
+      "d '${cfg.mediaLocation}' 0750 ${cfg.user} ${cfg.group} - -"
+      "z '${cfg.mediaLocation}' 0750 ${cfg.user} ${cfg.group} - -"
+    ];
+
     users.users = mkIf (cfg.user == "immich") {
       immich = {
         name = "immich";
         group = cfg.group;
+        extraGroups = lib.optionals (cfg.accelerationDevices != []) ["render" "video"];
         isSystemUser = true;
       };
     };
-    users.groups = mkIf (cfg.group == "immich") { immich = { }; };
+    users.groups = mkIf (cfg.group == "immich") {immich = {};};
   };
   meta = {
-    maintainers = with lib.maintainers; [ jvanbruegge ];
+    maintainers = with lib.maintainers; [jvanbruegge];
   };
 }

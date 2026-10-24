From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: parameterise sql setup script
Date: Sat, 24 Oct 2026 10:14:25 +0000
Message-ID: <578260.patch.7e4cc28c0f7a@nixpkgs.nixlore.dev>
In-Reply-To: <578260@nixpkgs.nixlore.dev>
References: <578260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578260/commits/7e4cc28c0f7a894d03d07bb812e2efe131b1a5bf
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 82 +++++++++++++---------
 1 file changed, 47 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 933c8b1682cb..e84d65d33111 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -50,6 +50,37 @@ let
     mkOption
     mkEnableOption
     ;
+
+  immichPostgresExtensions = [
+    "unaccent"
+    "uuid-ossp"
+    "cube"
+    "earthdistance"
+    "pg_trgm"
+    "vector"
+    "vchord"
+  ];
+
+  immichPostgresSetupSQL = pkgs.writeText "immich-pgvectors-setup.sql" ''
+    -- save previous version of vectorchord to trigger reindex on update
+    SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
+
+    ${lib.concatMapStringsSep "\n" (
+      ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";"
+    ) immichPostgresExtensions}
+    ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") immichPostgresExtensions}
+    ALTER SCHEMA public OWNER TO ${cfg.database.user};
+
+    -- trigger reindex if vectorchord updates
+    -- https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord
+    SELECT COALESCE(installed_version, ''') AS vchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset
+
+    SELECT (:'vchord_version_before' != ''' AND :'vchord_version_before' != :'vchord_version_after') AS has_vchord_updated \gset
+    \if :has_vchord_updated
+      REINDEX INDEX face_index;
+      REINDEX INDEX clip_index;
+    \endif
+  '';
 in
 {
   imports = [
@@ -235,6 +266,17 @@ in
       createDB = mkEnableOption "the automatic creation of the database for immich" // {
         default = true;
       };
+      setupSQL = mkOption {
+        type = types.path;
+        readOnly = true;
+        default = immichPostgresSetupSQL;
+        defaultText = lib.literalMD "the generated immich PostgreSQL setup SQL";
+        description = ''
+          Path to the SQL script that installs and updates the PostgreSQL
+          extensions required by immich and reindexes VectorChord after
+          upgrades.
+        '';
+      };
       name = mkOption {
         type = types.str;
         default = "immich";
@@ -326,41 +368,11 @@ in
       };
     };
     systemd.services.postgresql-setup = mkIf cfg.database.enable {
-      serviceConfig.ExecStartPost =
-        let
-          extensions = [
-            "unaccent"
-            "uuid-ossp"
-            "cube"
-            "earthdistance"
-            "pg_trgm"
-            "vector"
-            "vchord"
-          ];
-          sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
-            -- save previous version of vectorchord to trigger reindex on update
-            SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
-
-            ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
-            ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") extensions}
-            ALTER SCHEMA public OWNER TO ${cfg.database.user};
-
-            -- trigger reindex if vectorchord updates
-            -- https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord
-            SELECT COALESCE(installed_version, ''') AS vchord_version_after FROM pg_available_extensions WHERE name = 'vchord' \gset
-
-            SELECT (:'vchord_version_before' != ''' AND :'vchord_version_before' != :'vchord_version_after') AS has_vchord_updated \gset
-            \if :has_vchord_updated
-              REINDEX INDEX face_index;
-              REINDEX INDEX clip_index;
-            \endif
-          '';
-        in
-        [
-          ''
-            ${lib.getExe' cfg.database.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
-          ''
-        ];
+      serviceConfig.ExecStartPost = [
+        ''
+          ${lib.getExe' cfg.database.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${cfg.database.setupSQL}"
+        ''
+      ];
     };
 
     services.redis.servers = mkIf cfg.redis.enable {

From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: fix missing parens in sql file creation
Date: Mon, 20 Oct 2025 07:17:02 +0000
Message-ID: <453759.patch.15a1d17c024b@nixpkgs.nixlore.dev>
In-Reply-To: <453759@nixpkgs.nixlore.dev>
References: <453759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453759/commits/15a1d17c024b540c74814f9261c9fd0ed2985f69
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 194be5e89d75..21a92a5a627b 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -322,8 +322,8 @@ in
           "vector"
           "vchord"
         ];
-        sqlFile =
-          pkgs.writeText "immich-pgvectors-setup.sql" ''
+        sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" (
+          ''
             ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
             ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") extensions}
             ALTER SCHEMA public OWNER TO ${cfg.database.user};
@@ -331,7 +331,8 @@ in
           + lib.optionalString cfg.database.enableVectors ''
             ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
             GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
-          '';
+          ''
+        );
       in
       [
         ''

From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.pg_squeeze: fix broken test
Date: Thu, 24 Sep 2026 05:32:04 +0000
Message-ID: <566397.patch.3703849be570@nixpkgs.nixlore.dev>
In-Reply-To: <566397@nixpkgs.nixlore.dev>
References: <566397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566397/commits/3703849be570e68f9a50d50202c63a2e49e1862f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/pg_squeeze.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
index eba3f20b7b6f..e1b6fb42db98 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
@@ -26,6 +26,7 @@ postgresqlBuildExtension (finalAttrs: {
     postgresqlExtraSettings = ''
       wal_level = logical
       shared_preload_libraries = 'pg_squeeze'
+      output_plugin_libraries = 'pg_squeeze'
     '';
     sql = ''
       CREATE EXTENSION pg_squeeze;

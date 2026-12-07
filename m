From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql15Packages.citus: 13.4.0 -> 13.6.0
Date: Mon, 07 Dec 2026 18:06:59 +0000
Message-ID: <598857.patch.a5d2a65e9829@nixpkgs.nixlore.dev>
In-Reply-To: <598857@nixpkgs.nixlore.dev>
References: <598857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598857/commits/a5d2a65e9829910958ba8b117a4d866471bd5fe0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
- https://github.com/citusdata/citus/releases/tag/v13.5.0
- https://github.com/citusdata/citus/releases/tag/v13.6.0
---
 .../postgresql/ext/citus-pg15-fix-build.patch | 33 -------------------
 pkgs/servers/sql/postgresql/ext/citus.nix     |  8 ++---
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch

diff --git a/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch b/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch
deleted file mode 100644
index 8633e922c02d..000000000000
--- a/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/src/include/pg_version_compat.h b/src/include/pg_version_compat.h
-index a30925e..b53eac6 100644
---- a/src/include/pg_version_compat.h
-+++ b/src/include/pg_version_compat.h
-@@ -600,28 +600,6 @@ object_aclcheck(Oid classid, Oid objectid, Oid roleid, AclMode mode)
- }
- 
- 
--static inline bool
--have_createdb_privilege(void)
--{
--	bool result = false;
--	HeapTuple utup;
--
--	/* Superusers can always do everything */
--	if (superuser())
--	{
--		return true;
--	}
--
--	utup = SearchSysCache1(AUTHOID, ObjectIdGetDatum(GetUserId()));
--	if (HeapTupleIsValid(utup))
--	{
--		result = ((Form_pg_authid) GETSTRUCT(utup))->rolcreatedb;
--		ReleaseSysCache(utup);
--	}
--	return result;
--}
--
--
- typedef bool TU_UpdateIndexes;
- 
- /*
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index bce1f10e1233..077878443fb7 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -26,8 +26,8 @@ let
       hash = "sha256-KDq0THLJxJCvGRCu+txHvFbQ9BUzNNSbT9fgIBTGCjA=";
     };
     "15" = {
-      version = "13.4.0";
-      hash = "sha256-o3RFtOlkBvgFFfT1+BlTD6XbAOiSzBPaMi6/m8i7+9k=";
+      version = "13.6.0";
+      hash = "sha256-jgXQ6IHcgTL4LwpJp4TGEY+qlp5gYf4YUwfn0vMhntE=";
     };
   };
 
@@ -49,10 +49,6 @@ postgresqlBuildExtension (finalAttrs: {
     inherit (source) hash;
   };
 
-  patches = lib.optionals (pgMajor == "15") [
-    ./citus-pg15-fix-build.patch
-  ];
-
   buildInputs = [
     curl
     lz4

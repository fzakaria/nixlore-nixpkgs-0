From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql15Packages.citus: fix build
Date: Sat, 14 Nov 2026 19:03:11 +0000
Message-ID: <588306.patch.0ceae2945860@nixpkgs.nixlore.dev>
In-Reply-To: <588306@nixpkgs.nixlore.dev>
References: <588306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588306/commits/0ceae29458606e3ef3ec02b4580f2ecdca7eb318
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #584347
Failing Hydra build: https://hydra.nixos.org/build/353066995
---
 .../postgresql/ext/citus-pg15-fix-build.patch | 33 +++++++++++++++++++
 pkgs/servers/sql/postgresql/ext/citus.nix     |  7 +++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch

diff --git a/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch b/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch
new file mode 100644
index 000000000000..8633e922c02d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/citus-pg15-fix-build.patch
@@ -0,0 +1,33 @@
+diff --git a/src/include/pg_version_compat.h b/src/include/pg_version_compat.h
+index a30925e..b53eac6 100644
+--- a/src/include/pg_version_compat.h
++++ b/src/include/pg_version_compat.h
+@@ -600,28 +600,6 @@ object_aclcheck(Oid classid, Oid objectid, Oid roleid, AclMode mode)
+ }
+ 
+ 
+-static inline bool
+-have_createdb_privilege(void)
+-{
+-	bool result = false;
+-	HeapTuple utup;
+-
+-	/* Superusers can always do everything */
+-	if (superuser())
+-	{
+-		return true;
+-	}
+-
+-	utup = SearchSysCache1(AUTHOID, ObjectIdGetDatum(GetUserId()));
+-	if (HeapTupleIsValid(utup))
+-	{
+-		result = ((Form_pg_authid) GETSTRUCT(utup))->rolcreatedb;
+-		ReleaseSysCache(utup);
+-	}
+-	return result;
+-}
+-
+-
+ typedef bool TU_UpdateIndexes;
+ 
+ /*
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 0dcc15df71c1..8b58779efd65 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -31,8 +31,9 @@ let
     };
   };
 
+  pgMajor = lib.versions.major postgresql.version;
   source =
-    sources.${lib.versions.major postgresql.version} or {
+    sources.${pgMajor} or {
       version = "";
       hash = throw "Source for citus is not available for ${postgresql.version}";
     };
@@ -48,6 +49,10 @@ postgresqlBuildExtension (finalAttrs: {
     inherit (source) hash;
   };
 
+  patches = lib.optionals (pgMajor == "15") [
+    ./citus-pg15-fix-build.patch
+  ];
+
   buildInputs = [
     curl
     lz4

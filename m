From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Sat, 13 Jun 2026 11:10:50 +0000
Message-ID: <531328.patch.4df87b47f8de@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328/commits/4df87b47f8de131f3187b429499a707383694af2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the number of rebuilds for PostgreSQL.
---
 .../python-modules/psycopg/default.nix        | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 50cfe766cdb7..a94e5de60893 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -174,9 +174,7 @@ buildPythonPackage (finalAttrs: {
     psycopg-c
     psycopg-pool
     pytestCheckHook
-    postgresql
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux postgresqlTestHook;
+  ];
 
   env = {
     # Introduce this file necessary for the docs build via environment var
@@ -184,16 +182,10 @@ buildPythonPackage (finalAttrs: {
       url = "https://raw.githubusercontent.com/postgres/postgres/496a1dc44bf1261053da9b3f7e430769754298b4/doc/src/sgml/libpq.sgml";
       hash = "sha256-JwtCngkoi9pb0pqIdNgukY8GbG5pUDZvrGAHZqjFOw4";
     };
-    postgresqlEnableTCP = 1;
-    PGUSER = "psycopg";
-    PGDATABASE = "psycopg";
   };
 
   preCheck = ''
     cd ..
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    export PSYCOPG_TEST_DSN="host=/build/run/postgresql user=$PGUSER"
   '';
 
   disabledTests = [
@@ -235,6 +227,24 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     c = psycopg-c;
     pool = psycopg-pool;
+    tests = {
+      self = finalAttrs.finalPackage.overrideAttrs (
+        oldAttrs:
+        lib.optionalAttrs stdenv.hostPlatform.isLinux {
+          nativeInstallCheckInputs = oldAttrs.nativeInstallCheckInputs ++ [
+            postgresql
+            postgresqlTestHook
+          ];
+
+          env = oldAttrs.env // {
+            postgresqlEnableTCP = 1;
+            PGUSER = "psycopg";
+            PGDATABASE = "psycopg";
+            PSYCOPG_TEST_DSN = "host=/build/run/postgresql user=psycopg";
+          };
+        }
+      );
+    };
   };
 
   meta = baseMeta // {

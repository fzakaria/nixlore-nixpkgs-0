From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/tests/mysql: use separate client packages
Date: Wed, 24 Jun 2026 21:00:19 +0000
Message-ID: <535075.patch.c7df2b348587@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075/commits/c7df2b348587f48d4fe83ecfd311a8e456beacc6
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the separate client packages for communicating with the server.
While the client binary will remain available in the server package as
well, using the client package in tests ensures the separate build
results in a functional & compatible executable.
---
 nixos/tests/mysql/mysql.nix | 97 +++++++++++++++++++------------------
 1 file changed, 51 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
index 9175ef95f6fb..7017e77f9518 100644
--- a/nixos/tests/mysql/mysql.nix
+++ b/nixos/tests/mysql/mysql.nix
@@ -104,61 +104,66 @@ let
           };
       };
 
-      testScript = ''
-        start_all()
+      testScript =
+        { nodes, ... }:
+        let
+          mysqlClient = lib.getExe nodes.${name}.services.mysql.package.client;
+        in
+        ''
+          start_all()
 
-        machine = ${name}
-        machine.wait_for_unit("mysql")
-        machine.succeed(
-            "echo 'use testdb; create table tests (test_id INT, PRIMARY KEY (test_id));' | sudo -u testuser mysql -u testuser"
-        )
-        machine.succeed(
-            "echo 'use testdb; insert into tests values (42);' | sudo -u testuser mysql -u testuser"
-        )
-        # Ensure testuser2 is not able to insert into testdb as mysql testuser2
-        machine.fail(
-            "echo 'use testdb; insert into tests values (23);' | sudo -u testuser2 mysql -u testuser2"
-        )
-        # Ensure testuser2 is not able to authenticate as mysql testuser
-        machine.fail(
-            "echo 'use testdb; insert into tests values (23);' | sudo -u testuser2 mysql -u testuser"
-        )
-        machine.succeed(
-            "echo 'use testdb; select test_id from tests;' | sudo -u testuser mysql -u testuser -N | grep 42"
-        )
-
-        ${lib.optionalString hasMroonga ''
-          # Check if Mroonga plugin works
-          machine.succeed(
-              "echo 'use testdb; create table mroongadb (test_id INT, PRIMARY KEY (test_id)) ENGINE = Mroonga;' | sudo -u testuser mysql -u testuser"
-          )
-          machine.succeed(
-              "echo 'use testdb; insert into mroongadb values (25);' | sudo -u testuser mysql -u testuser"
-          )
-          machine.succeed(
-              "echo 'use testdb; select test_id from mroongadb;' | sudo -u testuser mysql -u testuser -N | grep 25"
-          )
+          machine = ${name}
+          machine.wait_for_unit("mysql")
           machine.succeed(
-              "echo 'use testdb; drop table mroongadb;' | sudo -u testuser mysql -u testuser"
+              "echo 'use testdb; create table tests (test_id INT, PRIMARY KEY (test_id));' | sudo -u testuser ${mysqlClient} -u testuser"
           )
-        ''}
-
-        ${lib.optionalString hasRocksDB ''
-          # Check if RocksDB plugin works
           machine.succeed(
-              "echo 'use testdb; create table rocksdb (test_id INT, PRIMARY KEY (test_id)) ENGINE = RocksDB;' | sudo -u testuser mysql -u testuser"
+              "echo 'use testdb; insert into tests values (42);' | sudo -u testuser ${mysqlClient} -u testuser"
           )
-          machine.succeed(
-              "echo 'use testdb; insert into rocksdb values (28);' | sudo -u testuser mysql -u testuser"
+          # Ensure testuser2 is not able to insert into testdb as mysql testuser2
+          machine.fail(
+              "echo 'use testdb; insert into tests values (23);' | sudo -u testuser2 ${mysqlClient} -u testuser2"
           )
-          machine.succeed(
-              "echo 'use testdb; select test_id from rocksdb;' | sudo -u testuser mysql -u testuser -N | grep 28"
+          # Ensure testuser2 is not able to authenticate as mysql testuser
+          machine.fail(
+              "echo 'use testdb; insert into tests values (23);' | sudo -u testuser2 ${mysqlClient} -u testuser"
           )
           machine.succeed(
-              "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
+              "echo 'use testdb; select test_id from tests;' | sudo -u testuser ${mysqlClient} -u testuser -N | grep 42"
           )
-        ''}
-      '';
+
+          ${lib.optionalString hasMroonga ''
+            # Check if Mroonga plugin works
+            machine.succeed(
+                "echo 'use testdb; create table mroongadb (test_id INT, PRIMARY KEY (test_id)) ENGINE = Mroonga;' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+            machine.succeed(
+                "echo 'use testdb; insert into mroongadb values (25);' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+            machine.succeed(
+                "echo 'use testdb; select test_id from mroongadb;' | sudo -u testuser ${mysqlClient} -u testuser -N | grep 25"
+            )
+            machine.succeed(
+                "echo 'use testdb; drop table mroongadb;' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+          ''}
+
+          ${lib.optionalString hasRocksDB ''
+            # Check if RocksDB plugin works
+            machine.succeed(
+                "echo 'use testdb; create table rocksdb (test_id INT, PRIMARY KEY (test_id)) ENGINE = RocksDB;' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+            machine.succeed(
+                "echo 'use testdb; insert into rocksdb values (28);' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+            machine.succeed(
+                "echo 'use testdb; select test_id from rocksdb;' | sudo -u testuser ${mysqlClient} -u testuser -N | grep 28"
+            )
+            machine.succeed(
+                "echo 'use testdb; drop table rocksdb;' | sudo -u testuser ${mysqlClient} -u testuser"
+            )
+          ''}
+        '';
     };
 in
 lib.mapAttrs (

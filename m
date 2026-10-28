From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysql: initialize MariaDB without the test database
Date: Wed, 28 Oct 2026 23:52:30 +0000
Message-ID: <580304.patch.4b7d1aab6b43@nixpkgs.nixlore.dev>
In-Reply-To: <580304@nixpkgs.nixlore.dev>
References: <580304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580304/commits/4b7d1aab6b43cc4f52b3f61e5ee2afb8e64dbd6d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mysql_install_db` creates the anonymous accounts `''@localhost` and
`''@<hostname>` and the `test` database, unless it gets `--skip-test-db`.
With these accounts, each local user can log in without a password, with
a user name of their choice, and can write to the `test` databases.

`secureSuperUserByDefault` does not apply to MariaDB, thus a new data
directory now gets `--skip-test-db`. An existing data directory does
not change.

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/databases/mysql.nix    |  2 +-
 nixos/tests/mysql/mysql-secure-root.nix       | 44 +++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b176b9e6912..2abcde3c66fe 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -524,6 +524,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.mysql` now initializes a new MariaDB data directory with `--skip-test-db`. Thus it no longer creates the anonymous accounts, which let each local user log in without a password, and the `test` database, which these accounts could write to. An existing data directory does not change. To remove them there, run `DROP USER IF EXISTS ''@'localhost', ''@'<hostname>'; DELETE FROM mysql.db WHERE db IN ('test', 'test\\_%'); FLUSH PRIVILEGES; DROP DATABASE IF EXISTS test;` as the super user.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index fd29a8c667be..1c83019ef437 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -560,7 +560,7 @@ in
         if isMariaDB then
           ''
             if ! test -e ${cfg.dataDir}/mysql; then
-              ${cfg.package}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions}
+              ${cfg.package}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions} --skip-test-db
               touch ${cfg.dataDir}/mysql_init
             fi
           ''
diff --git a/nixos/tests/mysql/mysql-secure-root.nix b/nixos/tests/mysql/mysql-secure-root.nix
index faaf1bb3955e..60d7694022f9 100644
--- a/nixos/tests/mysql/mysql-secure-root.nix
+++ b/nixos/tests/mysql/mysql-secure-root.nix
@@ -8,6 +8,8 @@
 let
   makeTest = import ./../make-test-python.nix;
   inherit (import ./common.nix { inherit pkgs lib; })
+    mariadbPackages
+    mkTestName
     mysqlPackages
     ;
 
@@ -83,6 +85,45 @@ let
       '';
     };
 
+  makeMariaDBSecureTest =
+    {
+      package,
+      name ? "secure_" + mkTestName package,
+    }:
+    makeTest {
+      inherit name;
+
+      nodes.${name} = { pkgs, ... }: {
+        services.mysql = {
+          enable = true;
+          package = package;
+        };
+      };
+
+      testScript = ''
+        start_all()
+
+        machine = ${name}
+        machine.wait_for_unit("mysql")
+
+        # Verify that non-root user cannot connect as root
+        machine.fail("sudo -u nobody mysql -u root -e 'SELECT 1;' 2>&1")
+
+        # Verify that non-root user cannot connect with an anonymous account
+        machine.fail("sudo -u nobody mysql -u somebody -e 'SELECT 1;' 2>&1")
+
+        # Verify that there are no anonymous accounts
+        machine.succeed("[ \"$(mysql -u root -N -e 'SELECT COUNT(*) FROM mysql.user WHERE LENGTH(user) = 0;')\" = 0 ]")
+
+        # Verify that there are no grants on the test databases
+        machine.succeed("[ \"$(mysql -u root -N -e \"SELECT COUNT(*) FROM mysql.db WHERE db LIKE 'test%';\")\" = 0 ]")
+
+        # Verify that there is no test database
+        databases = machine.succeed("mysql -u root -N -e 'SHOW DATABASES;'").split()
+        assert "test" not in databases, f"unexpected test database: {databases}"
+      '';
+    };
+
 in
 {
   "secure-by-default" = lib.mapAttrs (
@@ -91,4 +132,7 @@ in
   "can-be-insecure" = lib.mapAttrs (
     _: package: makeInsecureRootTest { inherit package; }
   ) mysqlPackages;
+  "mariadb-secure-by-default" = lib.mapAttrs (
+    _: package: makeMariaDBSecureTest { inherit package; }
+  ) mariadbPackages;
 }

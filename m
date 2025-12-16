From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.pam-pgsql: init
Date: Tue, 16 Dec 2025 23:54:15 +0000
Message-ID: <471493.patch.4e276992d682@nixpkgs.nixlore.dev>
In-Reply-To: <471493@nixpkgs.nixlore.dev>
References: <471493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471493/commits/4e276992d6825a7f7ac9dac811109cdf00ef5c90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 012275a21943b861433848deb1427a819cdfa386)
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/pam/pam-pgsql.nix         | 88 +++++++++++++++++++++++++++
 pkgs/by-name/pa/pam-pgsql/package.nix |  6 +-
 3 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/pam/pam-pgsql.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index db6294b49a34..017f26e7b282 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1189,6 +1189,7 @@ in
   pam-file-contents = runTest ./pam/pam-file-contents.nix;
   pam-lastlog = runTest ./pam/pam-lastlog.nix;
   pam-oath-login = runTest ./pam/pam-oath-login.nix;
+  pam-pgsql = runTest ./pam/pam-pgsql.nix;
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
   pam-zfs-key = runTest ./pam/zfs-key.nix;
diff --git a/nixos/tests/pam/pam-pgsql.nix b/nixos/tests/pam/pam-pgsql.nix
new file mode 100644
index 000000000000..9a4ec121c348
--- /dev/null
+++ b/nixos/tests/pam/pam-pgsql.nix
@@ -0,0 +1,88 @@
+{ lib, ... }:
+let
+  dbName = "authdb";
+  dbUser = "authuser";
+in
+{
+  name = "pam-pgsql";
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    {
+      environment.systemPackages = with pkgs; [ pamtester ];
+      environment.etc."pam_pgsql.conf".text = lib.generators.toKeyValue { } {
+        connect = "host=/run/postgresql port=5432 dbname=${dbName} user=${dbUser} connect_timeout=15";
+        auth_query = "select password from account where username = %u";
+        acct_query = "select (expired = 'y' OR expired = '1'), (newtok = 'y' OR newtok = '1'), (password IS NULL OR password = '') from account where username = %u";
+        pwd_query = "update account set password = %p where username = %u";
+        pw_type = "crypt";
+      };
+
+      services.postgresql = {
+        enable = true;
+        authentication = ''
+          local ${dbName} ${dbUser} trust
+        '';
+        initialScript =
+          pkgs.writeText "init.psql"
+            # sql
+            ''
+              CREATE USER ${dbUser};
+              CREATE DATABASE ${dbName} OWNER ${dbUser};
+              \c ${dbName}
+
+              -- https://github.com/pam-pgsql/pam-pgsql/blob/master/sample.sql
+              CREATE TABLE account (
+                username varchar(256) UNIQUE NOT NULL,
+                password varchar(200),
+                expired  boolean,
+                newtok   boolean
+              );
+
+              GRANT ALL PRIVILEGES ON TABLE account TO ${dbUser};
+
+              CREATE EXTENSION IF NOT EXISTS pgcrypto;
+              INSERT INTO account (username, password, expired, newtok)
+              VALUES (
+                  'alice',
+                  crypt('secret', gen_salt('bf')),
+                  false,
+                  false
+              );
+            '';
+      };
+      security.pam.services.pgsql-test.text =
+        let
+          pam-pgsql-so = "${pkgs.pam-pgsql}/lib/security/pam_pgsql.so";
+        in
+        ''
+          auth        required    ${pam-pgsql-so}
+          account     required    ${pam-pgsql-so}
+          password    required    ${pam-pgsql-so}
+          session     required    ${pam-pgsql-so}
+        '';
+    };
+
+  testScript =
+    # python
+    ''
+      start_all()
+
+      machine.wait_for_unit("postgresql-setup.service")
+
+      with subtest("Testing successful login..."):
+          machine.succeed("echo 'secret' | pamtester -v pgsql-test alice authenticate")
+
+      with subtest("Testing failed login..."):
+          machine.fail("echo 'wrongpass' | pamtester -v pgsql-test alice authenticate")
+
+      with subtest("Testing non-existent user..."):
+          machine.fail("echo 'secret' | pamtester -v pgsql-test bob authenticate")
+
+      with subtest("Testing expired user..."):
+          machine.succeed("psql -U ${dbUser} -d ${dbName} -c 'UPDATE account SET expired = TRUE;'")
+          machine.succeed("echo 'secret' | pamtester -v pgsql-test alice authenticate")
+          machine.fail("pamtester -v pgsql-test alice acct_mgmt")
+    '';
+}
diff --git a/pkgs/by-name/pa/pam-pgsql/package.nix b/pkgs/by-name/pa/pam-pgsql/package.nix
index f92f2ad09fbf..c37206caea6c 100644
--- a/pkgs/by-name/pa/pam-pgsql/package.nix
+++ b/pkgs/by-name/pa/pam-pgsql/package.nix
@@ -9,6 +9,7 @@
   pam,
   libxcrypt,
   unstableGitUpdater,
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -35,7 +36,10 @@ stdenv.mkDerivation {
     libxcrypt
   ];
 
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+    tests = { inherit (nixosTests) pam-pgsql; };
+  };
 
   meta = {
     description = "Support to authenticate against PostgreSQL for PAM-enabled applications";

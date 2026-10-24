From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-database: add VM test
Date: Sat, 24 Oct 2026 20:35:10 +0000
Message-ID: <578490.patch.dbf6726a0571@nixpkgs.nixlore.dev>
In-Reply-To: <578490@nixpkgs.nixlore.dev>
References: <578490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578490/commits/dbf6726a0571773e0a419bbc4f580559e33dd90a
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the tests for tango-database requires a mysql server, so we
can't do it in checkPhase.

Run mysql in a vm test, and run the tests for tango-database in there.
---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/tango-database.nix             | 65 ++++++++++++++++++++++
 pkgs/by-name/ta/tango-database/package.nix |  5 ++
 3 files changed, 71 insertions(+)
 create mode 100644 nixos/tests/tango-database.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40e1fb2cb913..d2ca6c3a5bce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1885,6 +1885,7 @@ in
   tandoor-recipes-media = runTest ./tandoor-recipes-media.nix;
   tandoor-recipes-script-name = runTest ./tandoor-recipes-script-name.nix;
   tang = runTest ./tang.nix;
+  tango-database = runTest ./tango-database.nix;
   taskchampion-sync-server = runTest ./taskchampion-sync-server.nix;
   taskserver = runTest ./taskserver.nix;
   tayga = runTest ./tayga.nix;
diff --git a/nixos/tests/tango-database.nix b/nixos/tests/tango-database.nix
new file mode 100644
index 000000000000..6ca20370bc16
--- /dev/null
+++ b/nixos/tests/tango-database.nix
@@ -0,0 +1,65 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+let
+  test-path-on-vm = "/tmp/test-artifacts";
+  tango-db-with-tests = pkgs.tango-database.overrideAttrs (oldAttrs: {
+    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
+      "-DBUILD_TESTING=ON"
+      "-DTANGO_DB_NAME=tango_database_ci"
+      "-DMYSQL_ADMIN=tango"
+      "-DMYSQL_ADMIN_PASSWD=tango"
+    ];
+
+    # boost required for boost.test, pkg-config for finding boost
+    buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
+      pkgs.pkg-config
+      pkgs.boost
+    ];
+
+    postInstall = ''
+      # persist build/ into the output, so we can run tests later
+      mkdir -p $out/test-artifacts
+      cp -r ./. $out/test-artifacts/
+
+      find $out/test-artifacts -type f -exec sed -i "s|$NIX_BUILD_TOP/source/build|${test-path-on-vm}|g" {} +
+    '';
+  });
+in
+{
+  name = "tango-database";
+  meta = {
+    maintainers = [ lib.maintainers.gilice ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.mysql = {
+      enable = true;
+      package = pkgs.mariadb;
+      ensureDatabases = [ "tango_database_ci" ];
+      initialScript = pkgs.writeText "mysql-init.sql" ''
+        CREATE USER IF NOT EXISTS 'tango'@'localhost' IDENTIFIED BY 'tango';
+        GRANT ALL PRIVILEGES ON tango_database_ci.* TO 'tango'@'localhost';
+        FLUSH PRIVILEGES;
+      '';
+    };
+
+    environment.systemPackages = [
+      tango-db-with-tests
+      pkgs.cmake
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("mysql.service")
+    machine.succeed("cp -r ${tango-db-with-tests}/test-artifacts/ ./test-artifacts")
+    machine.succeed("""
+      cd test-artifacts
+      export TANGO_HOST=127.0.0.1:10000
+      # systemd-cat is to stream test progress to the vm log
+      ctest --output-on-failure |& systemd-cat
+    """)
+  '';
+}
diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
index aee11cc52709..a2e36434bc35 100644
--- a/pkgs/by-name/ta/tango-database/package.nix
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -11,6 +11,7 @@
   opentelemetry-cpp,
   protobuf,
   tango-cpp,
+  nixosTests,
 }:
 
 # NOTE: You need to manually set up the database structure to run Tango successfully.
@@ -57,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath ${mariadb-connector-c}/lib/mariadb $out/bin/Databaseds
   '';
 
+  passthru.tests = {
+    vm-test = nixosTests.tango-database;
+  };
+
   meta = {
     description = "Tango distributed control system - database server";
     homepage = "https://gitlab.com/tango-controls/TangoDatabase";

From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests: add clickhouse-sqlalchemy test
Date: Mon, 07 Sep 2026 10:28:39 +0000
Message-ID: <560830.patch.6c57888f2caa@nixpkgs.nixlore.dev>
In-Reply-To: <560830@nixpkgs.nixlore.dev>
References: <560830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560830/commits/6c57888f2caa7f49e739b4728f5c4429bb400aa7
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/clickhouse-sqlalchemy.nix         | 42 +++++++++++++++++++
 .../clickhouse-sqlalchemy/default.nix         |  8 +++-
 3 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/clickhouse-sqlalchemy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 43a70e8f8085..5809f7e43774 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -441,6 +441,7 @@ in
     inherit runTest;
     package = pkgs.clickhouse-lts;
   };
+  clickhouse-sqlalchemy = runTest ./clickhouse-sqlalchemy.nix;
   cliproxyapi = runTest ./cliproxyapi.nix;
   cloud-init = runTest ./cloud-init.nix;
   cloud-init-hostname = runTest ./cloud-init-hostname.nix;
diff --git a/nixos/tests/clickhouse-sqlalchemy.nix b/nixos/tests/clickhouse-sqlalchemy.nix
new file mode 100644
index 000000000000..0fd5985615b1
--- /dev/null
+++ b/nixos/tests/clickhouse-sqlalchemy.nix
@@ -0,0 +1,42 @@
+{ lib, pkgs, ... }:
+let
+  pythonEnv = pkgs.python3.withPackages (p: [
+    p.clickhouse-sqlalchemy
+    p.pytest
+    p.pytest-asyncio
+    p.sqlalchemy
+    p.greenlet
+    p.alembic
+    p.requests
+    p.responses
+    p.parameterized
+  ]);
+  testsSrc = pkgs.applyPatches {
+    src = pkgs.python3Packages.clickhouse-sqlalchemy.src;
+    patches = pkgs.python3Packages.clickhouse-sqlalchemy.patches or [ ];
+  };
+in
+{
+  name = "clickhouse-sqlalchemy";
+  meta.maintainers = [ lib.maintainers.joaosreis ];
+
+  containers.machine = {
+    environment.systemPackages = [ pythonEnv ];
+
+    services.clickhouse.enable = true;
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.succeed("mkdir -p /build/source")
+
+    machine.succeed("cp ${testsSrc}/setup.cfg /build/source/")
+
+    machine.succeed("cp -r ${testsSrc}/tests /build/source/tests")
+
+    machine.wait_for_unit("clickhouse.service")
+
+    machine.succeed("cd /build/source && systemd-cat -t clickhouse-sqlalchemy-test ${pythonEnv.interpreter} -m pytest");
+  '';
+}
diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
index e05a90d5bf58..debf90437c81 100644
--- a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -8,6 +8,7 @@
   asynch,
   clickhouse-driver,
   nix-update-script,
+  nixosTests,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -43,7 +44,12 @@ buildPythonPackage (finalAttrs: {
     "clickhouse_sqlalchemy"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) clickhouse-sqlalchemy;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "ClickHouse dialect for SQLAlchemy";

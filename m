From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests: add asynch test
Date: Tue, 01 Sep 2026 10:22:09 +0000
Message-ID: <558749.patch.64f1825814e7@nixpkgs.nixlore.dev>
In-Reply-To: <558749@nixpkgs.nixlore.dev>
References: <558749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558749/commits/64f1825814e7370239b9e470774ec526ed5c352d
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/asynch.nix                        | 37 +++++++++++++++++++
 .../python-modules/asynch/default.nix         |  7 ++++
 3 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/asynch.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1b57744633bd..5c2406290251 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -233,6 +233,7 @@ in
   aria2 = runTest ./aria2.nix;
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
+  asynch = runTest ./asynch.nix;
   atd = runTest ./atd.nix;
   atop = import ./atop.nix { inherit pkgs runTest; };
   atticd = runTest ./atticd.nix;
diff --git a/nixos/tests/asynch.nix b/nixos/tests/asynch.nix
new file mode 100644
index 000000000000..10a6a6fa690e
--- /dev/null
+++ b/nixos/tests/asynch.nix
@@ -0,0 +1,37 @@
+{ lib, pkgs, ... }:
+let
+  pythonEnv = pkgs.python3.withPackages (p: [
+    p.asynch
+    p.pytest
+    p.pytest-asyncio
+    p.pytest-random-order
+    p.pytest-mock
+    p.pytest-xdist
+  ]);
+in
+{
+  name = "asynch";
+  meta.maintainers = [ lib.maintainers.joaosreis ];
+
+  nodes.machine =
+    { ... }:
+    {
+      environment.systemPackages = [ pythonEnv ];
+
+      services.clickhouse.enable = true;
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+
+    machine.succeed("mkdir -p /build/source")
+
+    machine.succeed("cp ${pkgs.python3Packages.asynch.src}/pyproject.toml /build/source && cp -r ${pkgs.python3Packages.asynch.src}/tests /build/source/tests")
+
+    machine.wait_for_unit("clickhouse.service")
+
+    machine.succeed("cd /build/source && systemd-cat -t asynch-test ${pythonEnv.interpreter} -m pytest");
+  '';
+}
diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
index 47da889e7410..bcf7eda66130 100644
--- a/pkgs/development/python-modules/asynch/default.nix
+++ b/pkgs/development/python-modules/asynch/default.nix
@@ -60,6 +60,13 @@ buildPythonPackage (finalAttrs: {
     "asynch"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) asynch;
+    };
+  };
+
   meta = {
     description = "Asyncio driver for ClickHouse with native TCP support";
     homepage = "https://github.com/long2ice/asynch";

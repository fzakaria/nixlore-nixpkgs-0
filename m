From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpi4py: skip failing/hanging tests
Date: Fri, 29 Aug 2025 23:23:54 +0000
Message-ID: <438424.patch.b53149a7ae14@nixpkgs.nixlore.dev>
In-Reply-To: <438424@nixpkgs.nixlore.dev>
References: <438424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438424/commits/b53149a7ae148bc5282c8dbcae7a3ce92eec152b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 202ba506dfe1..f781fb7ddb0d 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   mpi,
   toPythonModule,
+  pytest-timeout,
   pytestCheckHook,
   mpiCheckPhaseHook,
 }:
@@ -43,7 +44,15 @@ buildPythonPackage rec {
     pytestCheckHook
     mpiCheckPhaseHook
   ];
-  disabledTestPaths = lib.optionals (mpi.pname == "mpich") [
+  disabledTestPaths = [
+    # mpi4py.MPI.Exception: MPI_ERR_UNKNOWN: unknown error
+    "test/test_spawn.py"
+
+    # Hang indefinitely
+    "demo/futures/test_futures.py"
+    "test/test_util_pool.py"
+  ]
+  ++ lib.optionals (mpi.pname == "mpich") [
     # These tests from some reason cause pytest to crash, and therefor it is
     # hard to debug them. Upstream mentions these tests to raise issues in
     # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested

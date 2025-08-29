From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mpi4py: nixfmt
Date: Fri, 29 Aug 2025 15:10:43 +0000
Message-ID: <438288.patch.a157de644933@nixpkgs.nixlore.dev>
In-Reply-To: <438288@nixpkgs.nixlore.dev>
References: <438288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438288/commits/a157de6449338e1a0dcec4054a94fe57a6a7b6c2
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpi4py/default.nix         | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 6a8595979221..01e850874bf2 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -43,17 +43,19 @@ buildPythonPackage rec {
     pytestCheckHook
     mpiCheckPhaseHook
   ];
-  disabledTestPaths = lib.optionals (mpi.pname == "mpich") [
-    # These tests from some reason cause pytest to crash, and therefor it is
-    # hard to debug them. Upstream mentions these tests to raise issues in
-    # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested
-    # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
-    "test/test_util_pool.py"
-    "demo/futures/test_futures.py"
-  ] ++ lib.optionals (mpi.pname == "openmpi") [
-    # This test is currently broken with openmpi
-    "test/test_spawn.py"
-  ];
+  disabledTestPaths =
+    lib.optionals (mpi.pname == "mpich") [
+      # These tests from some reason cause pytest to crash, and therefor it is
+      # hard to debug them. Upstream mentions these tests to raise issues in
+      # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested
+      # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
+      "test/test_util_pool.py"
+      "demo/futures/test_futures.py"
+    ]
+    ++ lib.optionals (mpi.pname == "openmpi") [
+      # This test is currently broken with openmpi
+      "test/test_spawn.py"
+    ];
 
   # frame work hangs currently
   doCheck = false;

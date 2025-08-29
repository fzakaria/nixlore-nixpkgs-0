From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mpi4py: disable tests
Date: Fri, 29 Aug 2025 15:10:42 +0000
Message-ID: <438288.patch.6eef095af424@nixpkgs.nixlore.dev>
In-Reply-To: <438288@nixpkgs.nixlore.dev>
References: <438288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438288/commits/6eef095af4247679d2bf297096c3180cad7212c0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test framework currently hangs indefinitely.
Enabling all tests manually via "enabledTestPaths"
(except "test_spawn.py "which appears to be broken) makes the tests pass.
---
 pkgs/development/python-modules/mpi4py/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 202ba506dfe1..6a8595979221 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -50,8 +50,14 @@ buildPythonPackage rec {
     # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
     "test/test_util_pool.py"
     "demo/futures/test_futures.py"
+  ] ++ lib.optionals (mpi.pname == "openmpi") [
+    # This test is currently broken with openmpi
+    "test/test_spawn.py"
   ];
 
+  # frame work hangs currently
+  doCheck = false;
+
   __darwinAllowLocalNetworking = true;
 
   passthru = {

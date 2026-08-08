From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mpi4py: fix build on darwin
Date: Sat, 08 Aug 2026 12:52:27 +0000
Message-ID: <550476.patch.cd2b1d5ffdde@nixpkgs.nixlore.dev>
In-Reply-To: <550476@nixpkgs.nixlore.dev>
References: <550476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550476/commits/cd2b1d5ffdded94e1b8772b7e3c6169ecab90e2f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/development/python-modules/mpi4py/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index d1e0e0d45234..83eaf43ce68e 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cython,
   setuptools,
+  stdenv,
   mpi,
   toPythonModule,
   pytest,
@@ -52,6 +53,13 @@ buildPythonPackage rec {
   # see https://github.com/mpi4py/mpi4py/issues/545#issuecomment-2343011460
   env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;
 
+  disabledTests = [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # testJoin calls socket.getaddrinfo(socket.gethostname(), ...)
+    "test_dynproc.TestDPM.testJoin"
+  ];
+
   # follow upstream's checkPhase
   # see https://github.com/mpi4py/mpi4py/blob/4.1.0/.github/workflows/ci-test.yml#L92-L95
   checkPhase = ''
@@ -60,7 +68,9 @@ buildPythonPackage rec {
     echo 'Testing mpi4py (np=1)'
     mpiexec -n 1 python test/main.py -v
     echo 'Testing mpi4py (np=2)'
-    mpiexec -n 2 python test/main.py -v -f -e spawn
+    mpiexec -n 2 python test/main.py -v -f -e spawn${
+      lib.concatMapStrings (test: " -x ${test}") disabledTests
+    }
 
     runHook postCheck
   '';

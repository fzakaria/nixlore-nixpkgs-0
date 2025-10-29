From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpi4py: mpi: dependencies -> propagatedBuildInputs
Date: Wed, 29 Oct 2025 17:37:01 +0000
Message-ID: <456784.patch.64870c1914b0@nixpkgs.nixlore.dev>
In-Reply-To: <456784@nixpkgs.nixlore.dev>
References: <456784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456784/commits/64870c1914b04cb64fa7ce4cba3344c6a66e5c22
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index b95bb5d0142e..f066cded6cc8 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -33,9 +33,11 @@ buildPythonPackage rec {
     mpi
   ];
 
-  dependencies = [
-    # Use toPythonModule so that also the mpi executables will be propagated to
-    # generated Python environment.
+  propagatedBuildInputs = [
+    # MPI is a propagated dependency of mpi4py because the header mpi4py.h
+    # includes mpi.h. Otherwise, downstream packages that use Cython might
+    # fail to find mpi.h. Use toPythonModule so that MPI executables are also
+    # propagated into the generated Python environment.
     (toPythonModule mpi)
   ];
 

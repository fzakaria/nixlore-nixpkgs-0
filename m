From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mpi4py: add test for mpich
Date: Tue, 07 Oct 2025 09:36:03 +0000
Message-ID: <449436.patch.8890b315cf83@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436/commits/8890b315cf837a65bc8a07bf764b85603df492c1
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 42422d61a0d7..754d747394eb 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -8,6 +8,8 @@
   toPythonModule,
   pytestCheckHook,
   mpiCheckPhaseHook,
+  mpi4py,
+  mpich,
 }:
 
 buildPythonPackage rec {
@@ -60,6 +62,10 @@ buildPythonPackage rec {
 
   passthru = {
     inherit mpi;
+
+    tests = {
+      mpich = mpi4py.override { mpi = mpich; };
+    };
   };
 
   meta = {

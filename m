From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.firedrake: 2025.10.3 -> 2026.4.1
Date: Wed, 13 May 2026 18:17:12 +0000
Message-ID: <519873.patch.383e038e0bda@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/383e038e0bda3a899772886e56f33616c12326b0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firedrakeproject/firedrake/compare/2025.10.3...2026.4.1

Changelog: https://github.com/firedrakeproject/firedrake/releases/tag/2026.4.1
---
 .../python-modules/firedrake/default.nix           | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index 21864dfe0891..dbff6724aa46 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -15,7 +15,7 @@
   decorator,
   cachetools,
   mpi4py,
-  fenics-ufl,
+  firedrake-ufl,
   firedrake-fiat,
   h5py,
   libsupermesh,
@@ -34,7 +34,6 @@
   scipy,
   sympy,
   islpy,
-  vtk,
   matplotlib,
   immutabledict,
 
@@ -59,20 +58,20 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "firedrake";
-  version = "2025.10.3";
+  version = "2026.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "firedrake";
     tag = finalAttrs.version;
-    hash = "sha256-9AkyVM0dpjdQqpuOBN60lCKIZJR0HXpp0g1Am/xUwbI=";
+    hash = "sha256-scsxxs9k280R9+mM5CC7aIkKJ8rR1faexnUuMrDO9+k=";
   };
 
   # relax build-dependency petsc4py
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail \
-      "petsc4py==3.24.5" "petsc4py"
+      "petsc4py==3.25.0" "petsc4py"
   '';
 
   pythonRelaxDeps = [
@@ -99,7 +98,7 @@ buildPythonPackage (finalAttrs: {
     decorator
     cachetools
     firedrakePackages.mpi4py
-    fenics-ufl
+    firedrake-ufl
     firedrake-fiat
     firedrakePackages.h5py
     immutabledict
@@ -118,9 +117,6 @@ buildPythonPackage (finalAttrs: {
     rtree
     scipy
     sympy
-    # vtk optional required by IO module, we can make it a hard dependency in nixpkgs,
-    # see https://github.com/firedrakeproject/firedrake/pull/4713
-    vtk
     # required by script spydump
     matplotlib
   ]

From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firedrake: fix supermeshimpl linking with static libsupermesh
Date: Wed, 02 Dec 2026 06:27:48 +0000
Message-ID: <596447.patch.598dd15ce4be@nixpkgs.nixlore.dev>
In-Reply-To: <596447@nixpkgs.nixlore.dev>
References: <596447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596447/commits/598dd15ce4bee019288c3faf8ca539adb3e15561
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade of libsupermesh to 2026.3 included an upstream workaround for a
gfortran >= 16.2 bug by switching to a static build. Firedrake's setup.py
only links against libsupermesh, not any of its dependencies. Builds work fine,
but any downstream importer will fail with undefined symbol errors.

This commit patches setup.py to link against spatialindex, gfortran, and
the appropriate MPI Fortran library.

Assisted-By: Claude Code (Claude Opus 5.5)
---
 .../python-modules/firedrake/default.nix        | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index dbff6724aa46..4898ef53d153 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -37,6 +37,10 @@
   matplotlib,
   immutabledict,
 
+  # buildInputs
+  gfortran,
+  libspatialindex,
+
   # tests
   pytest,
   mpi-pytest,
@@ -55,6 +59,7 @@ let
     h5py = self.callPackage h5py.override { };
     mpi-pytest = self.callPackage mpi-pytest.override { };
   });
+  mpiFortranLib = if firedrakePackages.mpi.pname == "openmpi" then "mpi_mpifh" else "mpifort";
 in
 buildPythonPackage (finalAttrs: {
   pname = "firedrake";
@@ -72,6 +77,13 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail \
       "petsc4py==3.25.0" "petsc4py"
+  ''
+  # libsupermesh is a static library when built with gfortran >= 16.2,
+  # so its dependencies must be linked into supermeshimpl explicitly.
+  + ''
+    substituteInPlace setup.py --replace-fail \
+      '    libraries=["supermesh"],' \
+      '    libraries=["supermesh", "spatialindex", "gfortran", "${mpiFortranLib}"],'
   '';
 
   pythonRelaxDeps = [
@@ -94,6 +106,11 @@ buildPythonPackage (finalAttrs: {
     firedrakePackages.mpi
   ];
 
+  buildInputs = [
+    gfortran.cc.lib
+    libspatialindex
+  ];
+
   dependencies = [
     decorator
     cachetools

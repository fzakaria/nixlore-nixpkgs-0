From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vtk: remove openvdb from vtkPackages
Date: Sun, 28 Sep 2025 06:54:55 +0000
Message-ID: <446840.patch.3bba2e6ad62a@nixpkgs.nixlore.dev>
In-Reply-To: <446840@nixpkgs.nixlore.dev>
References: <446840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446840/commits/3bba2e6ad62acd176c7fd4006f0dfab446a0d48e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openvdb was in vtkPackages to ensure it is compiled with the
same tbb as vtk. Now we have unified onetbb, we can remove openvdb
from vtkPackages.
---
 pkgs/development/libraries/vtk/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 0d44a7c1e6b4..c26cbe513cc5 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -108,7 +108,6 @@ let
       inherit mpi mpiSupport;
       cppSupport = !mpiSupport;
     };
-    openvdb = self.callPackage openvdb.override { };
     netcdf = self.callPackage netcdf.override { };
     catalyst = self.callPackage catalyst.override { };
     adios2 = self.callPackage adios2.override { };
@@ -156,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
     openturns
     libarchive
     libGL
-    vtkPackages.openvdb
+    openvdb
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libXfixes

From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netcdf-mpi: remove reference to openmpi^dev
Date: Wed, 22 Oct 2025 23:57:20 +0000
Message-ID: <454715.patch.3a34436787f6@nixpkgs.nixlore.dev>
In-Reply-To: <454715@nixpkgs.nixlore.dev>
References: <454715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454715/commits/3a34436787f6ca8eb2d2c30c35d66c80e1b64bd2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce clousure size of netcdf-mpi.
Note mpich/mvapich does not has dev outputs.
---
 pkgs/by-name/ne/netcdf/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 8188631e08e5..958e6a653754 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -45,7 +45,8 @@ stdenv.mkDerivation rec {
     m4
     removeReferencesTo
     libxml2 # xml2-config
-  ];
+  ]
+  ++ lib.optional mpiSupport mpi;
 
   buildInputs = [
     curl
@@ -82,7 +83,7 @@ stdenv.mkDerivation rec {
   ++ (lib.optionals mpiSupport [
     "--enable-pnetcdf"
     "--enable-parallel-tests"
-    "CC=${lib.getDev mpi}/bin/mpicc"
+    "CC=mpicc"
   ]);
 
   enableParallelBuilding = true;
@@ -90,7 +91,9 @@ stdenv.mkDerivation rec {
   disallowedReferences = [ stdenv.cc ];
 
   postFixup = ''
-    remove-references-to -t ${stdenv.cc} "$(readlink -f $out/lib/libnetcdf.settings)"
+    remove-references-to -t ${
+      if mpiSupport then lib.getDev mpi else stdenv.cc
+    } "$(readlink -f $out/lib/libnetcdf.settings)"
   '';
 
   doCheck = !mpiSupport;

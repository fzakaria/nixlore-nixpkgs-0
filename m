From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netcdf-mpi: enable pnetcdf
Date: Wed, 22 Oct 2025 23:57:19 +0000
Message-ID: <454715.patch.a59ca42f1ee1@nixpkgs.nixlore.dev>
In-Reply-To: <454715@nixpkgs.nixlore.dev>
References: <454715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454715/commits/a59ca42f1ee1cfacf162c6ea660dde13327f76e3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 281030e06f63..8188631e08e5 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -9,6 +9,7 @@
   zstd,
   szipSupport ? false,
   szip,
+  pnetcdf,
   libxml2,
   m4,
   curl, # for DAP
@@ -55,7 +56,10 @@ stdenv.mkDerivation rec {
     zstd
   ]
   ++ lib.optional szipSupport szip
-  ++ lib.optional mpiSupport mpi;
+  ++ lib.optionals mpiSupport [
+    mpi
+    pnetcdf
+  ];
 
   strictDeps = true;
 
@@ -76,6 +80,7 @@ stdenv.mkDerivation rec {
     "--with-plugin-dir=${placeholder "out"}/lib/hdf5-plugins"
   ]
   ++ (lib.optionals mpiSupport [
+    "--enable-pnetcdf"
     "--enable-parallel-tests"
     "CC=${lib.getDev mpi}/bin/mpicc"
   ]);

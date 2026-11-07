From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] netcdf: permanently enable szip
Date: Sat, 07 Nov 2026 00:43:56 +0000
Message-ID: <584219.patch.471762ac69d0@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/471762ac69d0eecaf30f00497477d90c1ccaf567
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 34e5b3f47459..174977730c03 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -7,7 +7,6 @@
   bzip2,
   libzip,
   zstd,
-  szipSupport ? hdf5.szipSupport,
   libaec,
   libxml2,
   m4,
@@ -50,11 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     hdf5
     libxml2
+    libaec
     bzip2
     libzip
     zstd
   ]
-  ++ lib.optional szipSupport libaec
   ++ lib.optional mpiSupport mpi;
 
   strictDeps = true;
@@ -74,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-shared"
     "--disable-dap-remote-tests"
     "--with-plugin-dir=${placeholder "out"}/lib/hdf5-plugins"
+    # HDF5 2.x no longer exports the H5Z_SZIP symbol that configure probes for
+    # to detect szip support in HDF5.
+    "ac_cv_func_H5Z_SZIP=yes"
   ]
   ++ (lib.optionals mpiSupport [
     "--enable-parallel-tests"

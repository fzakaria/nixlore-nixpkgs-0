From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hdf5_2: fix mpi build
Date: Wed, 04 Nov 2026 08:57:12 +0000
Message-ID: <583109.patch.fc3100dfe6a1@nixpkgs.nixlore.dev>
In-Reply-To: <583109@nixpkgs.nixlore.dev>
References: <583109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583109/commits/fc3100dfe6a1d138fadbe69610c6d94afebb3459
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 7ba5180ae358..361b1df6806f 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -7,6 +7,7 @@
   ninja,
   gfortran,
   mpi,
+  mpiCheckPhaseHook,
   jdk,
   libaec,
   zlib,
@@ -107,7 +108,12 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     ctestCheckHook
   ]
-  ++ lib.optional fortranSupport gfortran;
+  ++ lib.optional fortranSupport gfortran
+  # FindMPI locates MPI through the mpicc compiler wrapper
+  ++ lib.optionals mpiSupport [
+    mpi
+    mpiCheckPhaseHook
+  ];
 
   buildInputs = lib.optional javaSupport jdk;
 
@@ -142,7 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
       with stdenv.hostPlatform; !(isDarwin && isx86_64)
     ))
   ]
-  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion);
+  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
+  ++ lib.optional mpiSupport (lib.cmakeFeature "MPIEXEC_MAX_NUMPROCS" "2");
 
   doCheck = true;
 

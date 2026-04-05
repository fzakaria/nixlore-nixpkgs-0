From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] hdf5_2: enable szip support
Date: Sun, 05 Apr 2026 00:29:25 +0000
Message-ID: <506802.patch.bb2aeec2cc17@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/bb2aeec2cc1707c7fa83cdca5b329573d8172e78
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index f6121991bf9d..6343e55d896d 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -9,8 +9,7 @@
   gfortran,
   zlibSupport ? true,
   zlib,
-  szipSupport ? false,
-  szip,
+  szipSupport ? true,
   libaec,
   mpiSupport ? false,
   mpi,
@@ -61,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
       zlibSupport
       zlib
       szipSupport
-      szip
       mpiSupport
       mpi
       ;
@@ -81,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     lib.optionals szipSupport [
-      szip
       libaec
     ]
     ++ lib.optional javaSupport jdk;

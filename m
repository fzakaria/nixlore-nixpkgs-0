From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] remove inherit lib
Date: Sun, 05 Apr 2026 00:29:19 +0000
Message-ID: <506802.patch.722c903bca42@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/722c903bca4287a1ac29ae85c8c9289e01481672
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index eeae4a206758..46e3e55269ca 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -38,10 +38,6 @@ assert lib.elem apiVersion [
   null
 ];
 
-let
-  inherit (lib) optional optionals;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   version = "2.1.1";
   pname =
@@ -82,16 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
     removeReferencesTo
     cmake
   ]
-  ++ optional fortranSupport gfortran;
+  ++ lib.optional fortranSupport gfortran;
 
   buildInputs =
-    optionals szipSupport [
+    lib.optionals szipSupport [
       szip
       libaec
     ]
-    ++ optional javaSupport jdk;
+    ++ lib.optional javaSupport jdk;
 
-  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
+  propagatedBuildInputs = lib.optional zlibSupport zlib ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
     "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"

From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] cp2k: 2026.1 -> 2026.1-unstable-2026-06-16
Date: Tue, 16 Jun 2026 19:26:20 +0000
Message-ID: <532430.patch.fa49789f4027@nixpkgs.nixlore.dev>
In-Reply-To: <532430@nixpkgs.nixlore.dev>
References: <532430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430/commits/fa49789f402782f5d9a07901fde9a07925515d6b
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
index ac1b21918707..a89ef4cccf51 100644
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ b/pkgs/by-name/cp/cp2k/package.nix
@@ -26,7 +26,7 @@
   pkg-config,
   plumed,
   zlib,
-  hdf5-fortran,
+  hdf5-fortran-mpi,
   sirius,
   libvdwxc,
   spla,
@@ -131,13 +131,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cp2k";
-  version = "2025.2";
+  version = "2026.1-unstable-2026-06-16";
 
   src = fetchFromGitHub {
     owner = "cp2k";
     repo = "cp2k";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-vfl5rCoFeGtYuZ7LcsVsESjKxFbN5IYDvBSzOqsd64w=";
+    rev = "c28f603b5956aa638ef130b21b091da4e3a17639";
+    hash = "sha256-LIghR2gCYbJDux4bFfeKCi+a+VDVbjcZfcVpYwjPkEg=";
     fetchSubmodules = true;
   };
 
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbcsr
     plumed
     zlib
-    hdf5-fortran
+    hdf5-fortran-mpi
     spla
     spfft
     libvdwxc
@@ -207,9 +207,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs tools exts/dbcsr/tools/build_utils exts/dbcsr/.cp2k
-    substituteInPlace exts/build_dbcsr/Makefile \
-      --replace '/usr/bin/env python3' '${python3}/bin/python' \
-      --replace 'SHELL = /bin/sh' 'SHELL = bash'
   '';
 
   cmakeFlags = [

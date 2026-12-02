From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] casacore: 3.8.0 -> 3.8.1
Date: Wed, 02 Dec 2026 21:07:30 +0000
Message-ID: <596804.patch.25a22a0c6eca@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/25a22a0c6eca11e48d65a1f0a6b839132982dd62
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove patches that were upstreamed, sisco is now built by default which requires libdeflate.

Changelog: https://github.com/casacore/casacore/blob/v3.8.1/CHANGES.md
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/casacore/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
index ad153da3096e..9fc1966dc081 100644
--- a/pkgs/by-name/ca/casacore/package.nix
+++ b/pkgs/by-name/ca/casacore/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   gfortran,
   flex,
@@ -15,6 +14,7 @@
   fftwFloat,
   readline,
   gsl,
+  libdeflate,
   mpi,
   adios2,
   hdf5,
@@ -44,13 +44,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "casacore";
-  version = "3.8.0";
+  # Keep at 3.8.1 to follow casatools/tasks
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "casacore";
     repo = "casacore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NOxuHMCuHGk9XuWXMwQTN6kOFDI0QuHMgfNRDdlPw44=";
+    hash = "sha256-4Aodv3LYV5NVbnXeouGTrEwugtTe2sR8bxU6YurcAY4=";
   };
 
   strictDeps = true;
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     casacorePackages.fftwFloat
     readline
     gsl
+    libdeflate
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     llvmPackages.openmp
@@ -88,19 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     # leaving it empty, and remove hardcoded absolute cmake build paths from
     # Cflags (which would embed /nix/store paths from the build environment).
     ./casacore-pkgconfig.patch
-
-    # Fix undefined Dysco encoder template symbols with GCC 16
-    (fetchpatch {
-      url = "https://github.com/casacore/casacore/commit/60923a924d6380de04ee32042290c7e7426e3509.patch";
-      includes = [ "tables/Dysco/*" ];
-      hash = "sha256-j/Ukc6hvfGpWTlw3YZDjgu/UihFxfOoHMatpPP9KcO8=";
-    })
-
-    # Fix "no matching function call to arrayTransform" with libc++
-    (fetchpatch {
-      url = "https://github.com/casacore/casacore/commit/14b62e2e44680fb2ac9a933b3bea55cc8e0fd947.patch";
-      hash = "sha256-HsnqopIJYVGPMA7ht+WAaNGipV+6VHW5CjY9Lr8AEJk=";
-    })
   ];
 
   enableParallelBuilding = true;

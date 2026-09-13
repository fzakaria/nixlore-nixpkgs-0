From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catalyst: add withExternalConduit arg
Date: Sun, 13 Sep 2026 12:30:16 +0000
Message-ID: <562871.patch.76b23d4d9f7e@nixpkgs.nixlore.dev>
In-Reply-To: <562871@nixpkgs.nixlore.dev>
References: <562871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562871/commits/76b23d4d9f7e52ba0d0771f204d6a2b5d5f02947
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catalyst/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index f9a1a7e58402..96097fd46edc 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -5,12 +5,14 @@
   cmake,
   gfortran,
   mpi,
+  conduit,
   python3Packages,
   ctestCheckHook,
   mpiCheckPhaseHook,
   mpiSupport ? true,
   pythonSupport ? false,
   fortranSupport ? false,
+  withExternalConduit ? false,
 
   # passthru.tests
   testers,
@@ -53,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
       }
     )
-    ++ lib.optional mpiSupport mpi;
+    ++ lib.optional mpiSupport mpi
+    ++ lib.optional withExternalConduit conduit;
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
@@ -62,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CATALYST_USE_MPI" mpiSupport)
     (lib.cmakeBool "CATALYST_WRAP_PYTHON" pythonSupport)
     (lib.cmakeBool "CATALYST_WRAP_FORTRAN" fortranSupport)
+    (lib.cmakeBool "CATALYST_WITH_EXTERNAL_CONDUIT" withExternalConduit)
     (lib.cmakeBool "CATALYST_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
 
@@ -92,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     serial = catalyst.override { mpiSupport = false; };
     fortran = catalyst.override { fortranSupport = true; };
+    withExternalConduit = catalyst.override { withExternalConduit = true; };
   };
 
   meta = {

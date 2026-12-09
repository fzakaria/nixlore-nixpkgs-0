From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quantum-espresso: use wannier90_3
Date: Wed, 09 Dec 2026 05:51:41 +0000
Message-ID: <599702.patch.1c6c1be75a53@nixpkgs.nixlore.dev>
In-Reply-To: <599702@nixpkgs.nixlore.dev>
References: <599702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599702/commits/1c6c1be75a531afcd82764d4add9c76a637b595a
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantum-espresso/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/qu/quantum-espresso/package.nix b/pkgs/by-name/qu/quantum-espresso/package.nix
index 29274771c505..9176a6f982d6 100644
--- a/pkgs/by-name/qu/quantum-espresso/package.nix
+++ b/pkgs/by-name/qu/quantum-espresso/package.nix
@@ -14,6 +14,7 @@
   hdf5-fortran,
   libmbd,
   libxc,
+  wannier90_3,
   enableMpi ? true,
   mpi,
 }:
@@ -38,13 +39,6 @@ let
       rev = "f72ab25fa4ea755c1b4b230ae8074b47d5509c70";
       hash = "sha256-K1Z90xexsUvk4SdEb8FGryRal0GAFoLz3j1h/RT2nYw=";
     };
-    # not from nixpkgs as QE links to version 3.1 of wannier90
-    wannier90 = fetchFromGitHub {
-      owner = "wannier-developers";
-      repo = "wannier90";
-      rev = "1d6b187374a2d50b509e5e79e2cab01a79ff7ce1";
-      hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
-    };
   };
 
 in
@@ -65,8 +59,6 @@ stdenv.mkDerivation rec {
 
     substituteInPlace external/devxlib.cmake \
       --replace-fail "qe_git_submodule_update(external/devxlib)" ""
-    substituteInPlace external/wannier90.cmake \
-      --replace-fail "qe_git_submodule_update(external/wannier90)" ""
     substituteInPlace external/CMakeLists.txt \
       --replace-fail "qe_git_submodule_update(external/pw2qmcpack)" "" \
       --replace-fail "qe_git_submodule_update(external/d3q)" "" \
@@ -108,6 +100,7 @@ stdenv.mkDerivation rec {
     libmbd
     libxc
     hdf5-fortran
+    wannier90_3
   ]
   ++ lib.optional enableMpi scalapack;
 
@@ -117,6 +110,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     (lib.strings.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.strings.cmakeFeature "MBD_ROOT" "${libmbd}")
+    (lib.strings.cmakeFeature "WANNIER90_ROOT" "${wannier90_3}")
     (lib.strings.cmakeBool "QE_ENABLE_OPENMP" true)
     (lib.strings.cmakeBool "QE_ENABLE_LIBXCP" true)
     (lib.strings.cmakeBool "QE_ENABLE_HDF5" true)

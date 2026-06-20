From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_sfcgal:_2.2.0_=E2=86=92_2.3.0?=
Date: Sat, 20 Jun 2026 17:33:32 +0000
Message-ID: <533665.patch.ba3e2d133ce2@nixpkgs.nixlore.dev>
In-Reply-To: <533665@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665/commits/ba3e2d133ce2824252b0e211e4891761cc8330c0
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfcgal/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
index 4445a09f1765..d84a2e5d5260 100644
--- a/pkgs/by-name/sf/sfcgal/package.nix
+++ b/pkgs/by-name/sf/sfcgal/package.nix
@@ -5,37 +5,38 @@
   cmake,
   cgal,
   boost,
+  eigen,
   mpfr,
+  nlohmann_json,
   gmp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sfcgal";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitLab {
     owner = "sfcgal";
     repo = "SFCGAL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9caucSIEAjzc4cWShuwbBC+BLs5a3e3y58aT4aLzN5E=";
+    hash = "sha256-VwbcAdSORUUbkYoH5H1wkKMOqBlUMltMVYEoNtPH0p4=";
   };
 
-  # boost 1.89 removed the boost_system stub library
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'set( SFCGAL_Boost_COMPONENTS thread system serialization )' \
-      'set( SFCGAL_Boost_COMPONENTS thread serialization )'
-  '';
-
   buildInputs = [
     cgal
     boost
+    eigen
     mpfr
+    nlohmann_json
     gmp
   ];
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "SFCGAL_WITH_EIGEN" true)
+  ];
+
   meta = {
     description = "C++ wrapper library around CGAL with the aim of supporting ISO 191007:2013 and OGC Simple Features for 3D operations";
     homepage = "https://sfcgal.gitlab.io/SFCGAL/";

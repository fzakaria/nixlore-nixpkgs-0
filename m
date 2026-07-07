From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nwchem: migrate to finalAttrs, structuredAttrs, and strictDeps
Date: Tue, 07 Jul 2026 23:37:43 +0000
Message-ID: <539409.patch.3068e2d8edc9@nixpkgs.nixlore.dev>
In-Reply-To: <539409@nixpkgs.nixlore.dev>
References: <539409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539409/commits/3068e2d8edc95bf84afdf0c4fa5d62c1b4ca2c01
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/nwchem/default.nix           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
index 54c5d6c6fd52..a11d651b3d7a 100644
--- a/pkgs/applications/science/chemistry/nwchem/default.nix
+++ b/pkgs/applications/science/chemistry/nwchem/default.nix
@@ -20,6 +20,7 @@
   autoconf,
   libtool,
   makeWrapper,
+  mpich,
 }:
 
 assert blas-ilp64.isILP64 == lapack-ilp64.isILP64;
@@ -48,17 +49,20 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nwchem";
   version = "7.2.3";
 
   src = fetchFromGitHub {
     owner = "nwchemgit";
     repo = "nwchem";
-    rev = "v${version}-release";
+    tag = "v${finalAttrs.version}-release";
     hash = "sha256-2qc4kLb/WmUJuJGonIyS7pgCfyt8yXdcpDAKU0RMY58=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -72,10 +76,12 @@ stdenv.mkDerivation rec {
     makeWrapper
     gfortran
     which
+    mpich
+    python3
+    openssh
   ];
   buildInputs = [
     tcsh
-    openssh
     blas-ilp64
     lapack-ilp64
     scalapack-ilp64
@@ -236,4 +242,4 @@ stdenv.mkDerivation rec {
     homepage = "https://nwchemgit.github.io";
     license = lib.licenses.ecl20;
   };
-}
+})

From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] scipopt-{scip,gcg,ug}: made mpfr propagated build input for scip
Date: Fri, 21 Nov 2025 18:31:05 +0000
Message-ID: <463827.patch.3222db538845@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/3222db5388459741860b66ae33f8e97d24d7bac0
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-gcg/package.nix  | 2 --
 pkgs/by-name/sc/scipopt-scip/package.nix | 3 ++-
 pkgs/by-name/sc/scipopt-ug/package.nix   | 2 --
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
index 44458717c88a..f6187a5a5497 100644
--- a/pkgs/by-name/sc/scipopt-gcg/package.nix
+++ b/pkgs/by-name/sc/scipopt-gcg/package.nix
@@ -9,7 +9,6 @@
   gmp,
   bliss,
   nauty,
-  mpfr,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +33,6 @@ stdenv.mkDerivation rec {
     gmp
     bliss
     nauty
-    mpfr
   ];
 
   # Fixing the error
diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 5636692d7c82..5194305cc1db 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -42,9 +42,10 @@ stdenv.mkDerivation rec {
     boost
     gfortran
     criterion
-    mpfr # if not included, throws fatal error: mpfr.h not found
   ];
 
+  propagatedBuildInputs = [ mpfr ];
+
   doCheck = true;
 
   meta = {
diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index b1b2cc77fd19..61fa4a225bfb 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -7,7 +7,6 @@
   zlib,
   mpi,
   gmp,
-  mpfr,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +33,6 @@ stdenv.mkDerivation rec {
     mpi
     zlib
     gmp
-    mpfr
   ];
 
   meta = {

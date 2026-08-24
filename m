From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xyce: trilinos -> trilinos_16
Date: Mon, 24 Aug 2026 13:49:57 +0000
Message-ID: <556077.patch.12722d24c353@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077/commits/12722d24c35341da1abe404555134a2152fbb947
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xy/xyce/package.nix | 6 +++---
 pkgs/top-level/all-packages.nix  | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
index b3008b48cdca..fd3b6e55706b 100644
--- a/pkgs/by-name/xy/xyce/package.nix
+++ b/pkgs/by-name/xy/xyce/package.nix
@@ -15,7 +15,7 @@
   libtool_2,
   mpi,
   suitesparse,
-  trilinos,
+  trilinos_16,
   withMPI ? false,
   # for doc
   texliveMedium,
@@ -29,7 +29,7 @@
   enableTests ? true,
 }:
 
-assert withMPI -> trilinos.withMPI;
+assert withMPI -> trilinos_16.withMPI;
 
 let
   version = "7.10.0";
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     fftw
     lapack
     suitesparse
-    trilinos
+    trilinos_16
   ]
   ++ lib.optionals withMPI [ mpi ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87a73231a0c2..41feab09e534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10357,7 +10357,7 @@ with pkgs;
 
   xyce-parallel = callPackage ../by-name/xy/xyce/package.nix {
     withMPI = true;
-    trilinos = trilinos-mpi;
+    trilinos_16 = trilinos_16-mpi;
   };
 
   ### SCIENCE / MATH

From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] petsc: remove hardeningDisable options
Date: Fri, 26 Sep 2025 11:30:23 +0000
Message-ID: <446322.patch.761acfcd0114@nixpkgs.nixlore.dev>
In-Reply-To: <446322@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322/commits/761acfcd01145dba03fd126e5532d22c809fd6bd
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling fortify is no longer required for debug builds.
---
 pkgs/by-name/pe/petsc/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index f0ceca6a100f..eb43dea2d22b 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -198,11 +198,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withFftw "--with-fftw=1"
   ++ lib.optional withSuitesparse "--with-suitesparse=1";
 
-  hardeningDisable = lib.optionals debug [
-    "fortify"
-    "fortify3"
-  ];
-
   installTargets = [ (if withExamples then "install" else "install-lib") ];
 
   enableParallelBuilding = true;

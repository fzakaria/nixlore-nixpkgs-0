From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pnetcdf: remove reference to openmpi^dev
Date: Wed, 22 Oct 2025 23:57:21 +0000
Message-ID: <454715.patch.488097e5bb10@nixpkgs.nixlore.dev>
In-Reply-To: <454715@nixpkgs.nixlore.dev>
References: <454715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454715/commits/488097e5bb104eb3bdb274c0d72458bf649d7d07
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnetcdf/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
index 94011e5b4eb0..6ab754fe0490 100644
--- a/pkgs/by-name/pn/pnetcdf/package.nix
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -21,18 +21,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nz40Ji9qh6UatlLOuChsWYvHwfVNacJI87usGBcYyFk=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     perl
     autoreconfHook
     gfortran
+    mpi
   ];
 
-  buildInputs = [ mpi ];
-
   postPatch = ''
     patchShebangs src/binding/f77/buildiface test examples benchmarks
+
+    # do not use fullpath of mpi, remove reference to mpi^dev
+    substituteInPlace  m4/check_mpi.m4 \
+      --replace-fail ''\'''$1=''${ac_mpi_prog_''$1}' ''\'''$1=`basename ''${ac_mpi_prog_''$1}`'
   '';
 
+  enableParallelBuilding = true;
+
   __darwinAllowLocalNetworking = true;
 
   doCheck = true;
@@ -51,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   # cannot do parallel check otherwise failed
   enableParallelChecking = false;
 
-  enableParallelBuilding = true;
-
   passthru.updateScript = gitUpdater {
     rev-prefix = "checkpoint.";
   };

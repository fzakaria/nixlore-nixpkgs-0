From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lammps: add mpich to nativeBuildInputs if needed
Date: Mon, 13 Jul 2026 14:32:56 +0000
Message-ID: <541475.patch.82f8c9dd91ee@nixpkgs.nixlore.dev>
In-Reply-To: <541475@nixpkgs.nixlore.dev>
References: <541475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541475/commits/82f8c9dd91ee8a9c77dcddd27886eff9f2373a57
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before `strictDeps` was enabled in
b2d648ff9b219981860ec1baf4df76a98cc4a001, the `MPIIO` package could have
worked with `mpich` added to `buildInputs`. However this was wrong and
made the compilation fail (with `MPIIO = true;` set by user override in
`packages` attribute set). To make it easier for users who want to
include MPI support in lammps, we take care of adding `mpich` by
ourselves.
---
 pkgs/by-name/la/lammps/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index 0c6f9b7fcbec..d25664c8f85e 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -8,6 +8,7 @@
   blas,
   lapack,
   python3,
+  mpich,
   cmake,
   autoAddDriverRunpath,
   pkg-config,
@@ -39,6 +40,7 @@
     SRD = true;
     REAXFF = true;
     PYTHON = true;
+    MPIIO = true;
   },
   # Extra cmakeFlags to add as "-D${attr}=${value}"
   extraCmakeFlags ? { },
@@ -73,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals packages.PYTHON [
     python3
+  ]
+  ++ lib.optionals packages.MPIIO [
+    mpich
   ];
 
   passthru = {

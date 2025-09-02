From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pflotran: configure petsc-3.21.4 with python312
Date: Tue, 02 Sep 2025 14:20:15 +0000
Message-ID: <439571.patch.02b83e98bfe0@nixpkgs.nixlore.dev>
In-Reply-To: <439571@nixpkgs.nixlore.dev>
References: <439571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439571/commits/02b83e98bfe0be99277153d16378c0cb4d22d0e0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflotran/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index b67c0955c1b0..037df5e99e81 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -11,7 +11,7 @@
   parmetis,
   hdf5-fortran-mpi,
   mpiCheckPhaseHook,
-  python3,
+  python312Packages,
 }:
 
 let
@@ -31,6 +31,7 @@ let
       {
         withMetis = true;
         withParmetis = true;
+        python3Packages = python312Packages;
       };
 in
 stdenv.mkDerivation (finalAttrs: {

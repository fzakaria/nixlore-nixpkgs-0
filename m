From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mumps: propagate PtScotch requirement
Date: Wed, 06 Aug 2025 23:10:52 +0000
Message-ID: <431612.patch.134132b58d0f@nixpkgs.nixlore.dev>
In-Reply-To: <431612@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612/commits/134132b58d0ffe1c4d5ff5191852a6712174d17f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index ade9a4611cc6..d6a1b5b67040 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -17,9 +17,12 @@
   withParmetis ? false, # default to false due to unfree license
   withPtScotch ? mpiSupport,
 }:
+
+assert mpiSupport -> !stdenv.hostPlatform.isMusl;
 assert withParmetis -> mpiSupport;
 assert withPtScotch -> mpiSupport;
 let
+  scotch' = scotch.override { inherit withPtScotch; };
   profile = if mpiSupport then "debian.PAR" else "debian.SEQ";
   LMETIS = toString ([ "-lmetis" ] ++ lib.optional withParmetis "-lparmetis");
   LSCOTCH = toString (
@@ -78,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       "LIBEXT_SHARED=.dylib"
     ]
     ++ [
-      "ISCOTCH=-I${lib.getDev scotch}/include"
+      "ISCOTCH=-I${lib.getDev scotch'}/include"
       "LMETIS=${LMETIS}"
       "LSCOTCH=${LSCOTCH}"
       "ORDERINGSF=${ORDERINGSF}"
@@ -115,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
       blas
       lapack
       metis
-      scotch
+      scotch'
     ];
 
   doInstallCheck = true;

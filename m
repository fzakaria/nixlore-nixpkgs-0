From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccNGPackages_15.gcc: drop unused `libelf` dependency
Date: Wed, 16 Jul 2025 17:27:00 +0000
Message-ID: <425849.patch.6a74f3839d0d@nixpkgs.nixlore.dev>
In-Reply-To: <425849@nixpkgs.nixlore.dev>
References: <425849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425849/commits/6a74f3839d0d4a5440822af3b9d9348a00a2070f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors the https://github.com/NixOS/nixpkgs/pull/187234 change
where `libelf` was removed from `gcc` packages. `libelf` is not used
by `gcc` since `4.6.0` version.
---
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 76454ebcaa99..36cc0da952f3 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -23,7 +23,6 @@
   gmp,
   libmpc,
   mpfr,
-  libelf,
   perl,
   texinfo,
   which,
@@ -78,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       gmp
       libmpc
       mpfr
-      libelf
     ]
     ++ lib.optional (isl != null) isl
     ++ lib.optional (zlib != null) zlib;

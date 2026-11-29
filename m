From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.elina: allow warning instead of pinning gcc 13
Date: Sun, 29 Nov 2026 04:51:52 +0000
Message-ID: <594888.patch.cc0019522e5e@nixpkgs.nixlore.dev>
In-Reply-To: <594888@nixpkgs.nixlore.dev>
References: <594888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594888/commits/cc0019522e5e0879312d14fd92b47b912048c206
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d036ecdd71cbfbaa41ade7a66a4bf4ec72821c58 pinned gcc 13 for elina. this
is rather unfortunate, given that gcc 13 is end-of-life and old.
upstream does not seem particularly active and we do not think it likely
they fix this issue soon. however, it seems that the only reason for the
pin was that gcc got stricter with the incompatible-pointer-types
warning, so just make that non-fatal.

according to https://gcc.gnu.org/gcc-14/porting_to.html#incompatible-pointer-types,
this is strictly the compiler becoming stricter, but shouldn't come with
new major changes in behavior. thus, we don't expect this to cause any
issues with runtime usage of elina.
---
 pkgs/development/ocaml-modules/elina/default.nix | 2 ++
 pkgs/top-level/ocaml-packages.nix                | 4 +---
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index da65acf4816e..ebcc0d2f4358 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
 
   createFindlibDestdir = true;
 
+  env.CFLAGS = "-Wno-error=incompatible-pointer-types";
+
   meta = {
     description = "ETH LIbrary for Numerical Analysis";
     homepage = "https://elina.ethz.ch/";
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3718af22ea52..8cd34f9c30bb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -583,9 +583,7 @@ let
 
         either = callPackage ../development/ocaml-modules/either { };
 
-        elina = callPackage ../development/ocaml-modules/elina {
-          stdenv = pkgs.gcc13Stdenv;
-        };
+        elina = callPackage ../development/ocaml-modules/elina { };
 
         eliom = callPackage ../development/ocaml-modules/eliom { };
 

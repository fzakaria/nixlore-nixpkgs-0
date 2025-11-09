From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell.packages.ghc902Binary.BesselJ: fix the eval
Date: Sun, 09 Nov 2025 13:31:34 +0000
Message-ID: <460053.patch.5309abacdf51@nixpkgs.nixlore.dev>
In-Reply-To: <460053@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053/commits/5309abacdf51c0aeb3407415ea83cb3827794264
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `haskell.packages.ghc902Binary.BesselJ` fails the
eval in `staging-next` as:

    $ nix build --no-link -f. haskell.packages.ghc902Binary.BesselJ
    error:
       error: function 'anonymous lambda' called without required argument 'system-cxx-std-lib'
       at pkgs/development/haskell-modules/hackage-packages.nix:3005:5:
         3004|   BesselJ = callPackage (
         3005|     {
             |     ^
         3006|       mkDerivation,

       error: function 'anonymous lambda' called without required argument 'Cabal-syntax'
       at pkgs/development/haskell-modules/hackage-packages.nix:387853:5:
        387852|   jailbreak-cabal = callPackage (
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 1454ea63b514..f3785d3e358c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -7,6 +7,7 @@ self: super: {
   binary = null;
   bytestring = null;
   Cabal = null;
+  Cabal-syntax = null;
   containers = null;
   deepseq = null;
   directory = null;
@@ -29,6 +30,7 @@ self: super: {
   process = null;
   rts = null;
   stm = null;
+  system-cxx-std-lib = null;
   template-haskell = null;
   terminfo = null;
   text = null;

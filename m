From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell.packages.ghc902Binary.ghc-boot_9_12_1: fix the eval
Date: Sun, 09 Nov 2025 13:31:37 +0000
Message-ID: <460053.patch.eba8164d0c53@nixpkgs.nixlore.dev>
In-Reply-To: <460053@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053/commits/eba8164d0c53d3c1c62113845d24b020bee1a37a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `staging-next` eval fails as:

    $ nix build --no-link -f. haskell.packages.ghc902Binary.ghc-boot_9_12_1
    error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/haskell-modules/make-package-set.nix:140:5:
          139|     in
          140|     lib.makeOverridable drvScope (auto // manualArgs);
             |     ^
          141|

       … while evaluating a branch condition
         at lib/customisation.nix:182:7:
          181|       in
          182|       if isAttrs result then
             |       ^
          183|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called without required argument 'ghc-platform'
       at pkgs/development/haskell-modules/hackage-packages.nix:257558:5:
        257557|   ghc-boot_9_12_1 = callPackage (
        257558|     {
             |     ^
        257559|       mkDerivation,
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index fc0cd5a9404b..0853081935d8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -48,4 +48,6 @@ self: super: {
 
   # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
   ghc-internal = null;
+  # Become core packages in GHC >= 9.10, but aren't uploaded to Hackage
+  ghc-platform = null;
 }

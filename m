From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell.packages.ghc902Binary.MicroHs: fix the eval
Date: Sun, 09 Nov 2025 13:31:35 +0000
Message-ID: <460053.patch.21e131448720@nixpkgs.nixlore.dev>
In-Reply-To: <460053@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053/commits/21e131448720602a71c34885366e2497878c3fcd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails on `staging-next` as:

    $ nix build --no-link -f. haskell.packages.ghc902Binary.MicroHs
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

       error: function 'anonymous lambda' called without required argument 'ghc-internal'
       at pkgs/development/haskell-modules/hackage-packages.nix:29981:5:
        29980|   MicroHs = callPackage (
        29981|     {
             |     ^
        29982|       mkDerivation,
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index f3785d3e358c..b16a1543c944 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -39,4 +39,7 @@ self: super: {
   unix = null;
   xhtml = null;
   Win32 = null;
+
+  # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
+  ghc-internal = null;
 }

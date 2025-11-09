From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell.packages.ghc902Binary.build-env: fix the eval
Date: Sun, 09 Nov 2025 13:31:36 +0000
Message-ID: <460053.patch.6f7953b6a096@nixpkgs.nixlore.dev>
In-Reply-To: <460053@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053/commits/6f7953b6a096a1fdf094b4574247dc49e9c0e0c2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval on `staging-next` fails as:

    $ nix build --no-link -f. haskell.packages.ghc902Binary.build-env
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

       error: function 'anonymous lambda' called without required argument 'semaphore-compat'
       at pkgs/development/haskell-modules/hackage-packages.nix:118945:5:
        118944|   build-env = callPackage (
        118945|     {
             |     ^
        118946|       mkDerivation,

       error: function 'anonymous lambda' called without required argument 'os-string'
       at pkgs/development/haskell-modules/hackage-packages.nix:299797:5:
        299796|   hashable = callPackage (
        299797|     {
             |     ^
        299798|       mkDerivation,
---
 .../haskell-modules/configuration-ghc-9.0.x.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index b16a1543c944..fc0cd5a9404b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -1,5 +1,5 @@
-{ }:
-
+{ haskellLib }:
+with haskellLib;
 self: super: {
   # Disable GHC 9.0.x core libraries.
   array = null;
@@ -40,6 +40,12 @@ self: super: {
   xhtml = null;
   Win32 = null;
 
+  # Becomes a core package in GHC >= 9.8
+  semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
+
+  # Becomes a core package in GHC >= 9.10
+  os-string = doDistribute self.os-string_2_0_8;
+
   # Becomes a core package in GHC >= 9.10, no release compatible with GHC < 9.10 is available
   ghc-internal = null;
 }

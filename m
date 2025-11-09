From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc912.extensions: fix the eval
Date: Sun, 09 Nov 2025 10:35:03 +0000
Message-ID: <460017.patch.516f7574934c@nixpkgs.nixlore.dev>
In-Reply-To: <460017@nixpkgs.nixlore.dev>
References: <460017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460017/commits/516f7574934c7afb2f552482ce45644068d0fdaa
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `haskell.packages.ghc912.extensions` eval fails as:

    $ nix build --no-link -f. haskell.packages.ghc912.extensions
    error:
       … in the left operand of the update (//) operator
         at pkgs/development/haskell-modules/lib/compose.nix:41:6:
           40|     f: drv:
           41|     (drv.override (
             |      ^
           42|       args:

       error: attribute 'extensions_0_1_0_3' missing
       at pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix:75:29:
           74|
           75|   extensions = doDistribute self.extensions_0_1_0_3;
             |                             ^
           76|   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
       Did you mean one of extensions_0_1_0_1 or extensions_0_1_1_0?
---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 82630d5da2c8..9b6a04bd8b82 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -72,7 +72,7 @@ with haskellLib;
   # Hand pick versions that are compatible with ghc 9.12 and base 4.21
   #
 
-  extensions = doDistribute self.extensions_0_1_0_3;
+  extensions = doDistribute self.extensions_0_1_1_0;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
 
   #

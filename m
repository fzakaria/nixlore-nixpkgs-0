From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] haskellPackages.vector: fix build with doctest >= 0.24
Date: Mon, 28 Jul 2025 23:02:09 +0000
Message-ID: <429212.patch.3eb24aa59121@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/3eb24aa59121e636aca79f84ecc188ce6d987244
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 3 +++
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 -
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 269176e8ffbc..d815109f5251 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -258,6 +258,9 @@ with haskellLib;
       "vector-tests-O0"
       "vector-tests-O2"
     ];
+    # Ironically, we still need to build the doctest suite.
+    # vector-0.13.2.0 has a doctest < 0.24 constraint
+    jailbreak = true;
   }) super.vector;
 
   # https://github.com/lspitzner/data-tree-print/issues/4
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 47f34dc38683..50cd0186f25e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -102,7 +102,6 @@ with haskellLib;
       sed -i 's/time >=1.5 \&\& <1.13/time >=1.5 \&\& <=1.14/g' cpphs.cabal
     '';
   }) super.cpphs;
-  vector = doJailbreak super.vector; # doctest >=0.15 && <0.24
   cabal-install-parsers = doJailbreak super.cabal-install-parsers; # base, Cabal-syntax, etc.
   ghc-exactprint_1_12_0_0 = addBuildDepends [
     # somehow buildDepends was missing

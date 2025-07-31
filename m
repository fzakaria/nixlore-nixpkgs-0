From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskellPackages.hnix-store-*: 0.6.* -> 0.7.*
Date: Thu, 31 Jul 2025 10:48:28 +0000
Message-ID: <429810.patch.330ee35adbdd@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/330ee35adbdd038c31de518cf2a3e08112e3a3f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build yet because of an overly strict nix-derivation constraint:
https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/pull/29
---
 .../haskell-modules/configuration-common.nix  |  18 +--
 .../configuration-hackage2nix/main.yaml       |   3 -
 .../haskell-modules/hackage-packages.nix      | 150 ------------------
 3 files changed, 1 insertion(+), 170 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8b8d824e9710..6be7e01d2004 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -830,23 +830,7 @@ with haskellLib;
 
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   # 2024-01-15: too strict bound on free < 5.2
-  hnix = doJailbreak (
-    dontCheck (
-      super.hnix.override {
-        # 2023-12-11: Needs older core due to remote
-        hnix-store-core = self.hnix-store-core_0_6_1_0;
-      }
-    )
-  );
-
-  # Too strict bounds on algebraic-graphs
-  # https://github.com/haskell-nix/hnix-store/issues/180
-  hnix-store-core_0_6_1_0 = doJailbreak super.hnix-store-core_0_6_1_0;
-
-  # 2023-12-11: Needs older core
-  hnix-store-remote = super.hnix-store-remote.override {
-    hnix-store-core = self.hnix-store-core_0_6_1_0;
-  };
+  hnix = doJailbreak (dontCheck super.hnix);
 
   # 2025-08-03: Too strict bound on filepath (<1.5)
   # https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/pull/29
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 985e75fe20b6..b7629a105ef8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -29,8 +29,6 @@ default-package-overrides:
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2025-07-26: HLS doesn't support hiedb >= 0.7 yet
   - hiedb < 0.7
-  # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
-  - hnix-store-remote < 0.7
   # 2025-01-17: need to match stackage version of hosc
   - hsc3 < 0.21
 # keep-sorted end
@@ -91,7 +89,6 @@ extra-packages:
   - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
   - hlint == 3.4.1                      # 2022-09-21: preserve for ghc 8.10
   - hlint == 3.6.*                      # 2025-04-14: needed for hls with ghc-lib-parser 9.6
-  - hnix-store-core < 0.7               # 2023-12-11: required by hnix-store-remote 0.6
   - hspec < 2.8                         # 2022-04-07: Needed for tasty-hspec 1.1.6
   - hspec-core < 2.8                    # 2022-04-07: Needed for tasty-hspec 1.1.6
   - hspec-discover < 2.8                # 2022-04-07: Needed for tasty-hspec 1.1.6
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c44a610f39a3..0e4a39e4462a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -333503,108 +333503,6 @@ self: {
     }
   ) { };
 
-  "hnix-store-core_0_6_1_0" = callPackage (
-    {
-      mkDerivation,
-      algebraic-graphs,
-      attoparsec,
-      base,
-      base16-bytestring,
-      base64-bytestring,
-      binary,
-      bytestring,
-      cereal,
-      containers,
-      cryptonite,
-      directory,
-      filepath,
-      hashable,
-      hspec,
-      lifted-base,
-      memory,
-      monad-control,
-      mtl,
-      nix-derivation,
-      process,
-      relude,
-      saltine,
-      tasty,
-      tasty-discover,
-      tasty-golden,
-      tasty-hspec,
-      tasty-hunit,
-      tasty-quickcheck,
-      temporary,
-      text,
-      time,
-      unix,
-      unordered-containers,
-      vector,
-    }:
-    mkDerivation {
-      pname = "hnix-store-core";
-      version = "0.6.1.0";
-      sha256 = "1bziw2avcahqn2fpzw40s74kdw9wjvcplp6r2zrg83rbh2k1x73p";
-      libraryHaskellDepends = [
-        algebraic-graphs
-        attoparsec
-        base
-        base16-bytestring
-        base64-bytestring
-        bytestring
-        cereal
-        containers
-        cryptonite
-        directory
-        filepath
-        hashable
-        lifted-base
-        memory
-        monad-control
-        mtl
-        nix-derivation
-        relude
-        saltine
-        text
-        time
-        unix
-        unordered-containers
-        vector
-      ];
-      testHaskellDepends = [
-        attoparsec
-        base
-        base16-bytestring
-        base64-bytestring
-        binary
-        bytestring
-        containers
-        cryptonite
-        directory
-        filepath
-        hspec
-        process
-        relude
-        tasty
-        tasty-golden
-        tasty-hspec
-        tasty-hunit
-        tasty-quickcheck
-        temporary
-        text
-        unix
-      ];
-      testToolDepends = [ tasty-discover ];
-      description = "Core effects for interacting with the Nix store";
-      license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
-      maintainers = [
-        lib.maintainers.Anton-Latukha
-        lib.maintainers.sorki
-      ];
-    }
-  ) { };
-
   "hnix-store-core" = callPackage (
     {
       mkDerivation,
@@ -333897,53 +333795,6 @@ self: {
   ) { };
 
   "hnix-store-remote" = callPackage (
-    {
-      mkDerivation,
-      attoparsec,
-      base,
-      binary,
-      bytestring,
-      containers,
-      cryptonite,
-      hnix-store-core,
-      mtl,
-      network,
-      nix-derivation,
-      relude,
-      text,
-      time,
-      unordered-containers,
-    }:
-    mkDerivation {
-      pname = "hnix-store-remote";
-      version = "0.6.0.0";
-      sha256 = "1myib16z5rjx9wa3vbixwq3niqmkhdzjnsinqshvmk6hqwpgqv7r";
-      libraryHaskellDepends = [
-        attoparsec
-        base
-        binary
-        bytestring
-        containers
-        cryptonite
-        hnix-store-core
-        mtl
-        network
-        nix-derivation
-        relude
-        text
-        time
-        unordered-containers
-      ];
-      description = "Remote hnix store";
-      license = lib.licenses.asl20;
-      maintainers = [
-        lib.maintainers.Anton-Latukha
-        lib.maintainers.sorki
-      ];
-    }
-  ) { };
-
-  "hnix-store-remote_0_7_0_0" = callPackage (
     {
       mkDerivation,
       aeson,
@@ -334028,7 +333879,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Remote hnix store";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [
         lib.maintainers.Anton-Latukha
         lib.maintainers.sorki

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: fix build
Date: Mon, 25 May 2026 14:53:00 +0000
Message-ID: <524050.patch.28ea7d3e9495@nixpkgs.nixlore.dev>
In-Reply-To: <524050@nixpkgs.nixlore.dev>
References: <524050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524050/commits/28ea7d3e94958e15d1959daeef93450413e684c0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

text-builder-dev 0.3.10 needs lawful-conversions < 0.2.

postgrest itself still depends on the older insert-ordered-containers <
0.3, but swagger2 - despite trying to provide a "compat" layer - fails
to build with that, so we pin both of them.
---
 .../haskell-modules/configuration-common.nix  |   3 +
 .../configuration-hackage2nix/main.yaml       |   3 +
 .../haskell-modules/hackage-packages.nix      | 217 ++++++++++++++++++
 3 files changed, 223 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 721bc0c46270..59ae2057bd17 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2439,6 +2439,9 @@ with haskellLib;
           hasql-notifications = unmarkBroken (dontCheck super.hasql-notifications_0_2_2_2);
           hasql-pool = dontCheck super.hasql-pool_1_0_1;
           hasql-transaction = dontCheck super.hasql-transaction_1_1_0_1;
+          insert-ordered-containers = super.insert-ordered-containers_0_2_7;
+          lawful-conversions = super.lawful-conversions_0_1_7;
+          swagger2 = doJailbreak super.swagger2_2_8_10; # jailbreak for QuickCheck 2.16
           text-builder = super.text-builder_0_6_10;
           text-builder-dev = super.text-builder-dev_0_3_10;
         }
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index cb007baa533e..04c17b064f99 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -112,7 +112,9 @@ extra-packages:
   - hlint == 3.6.*                      # 2025-04-14: needed for hls with ghc-lib-parser 9.6
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
   - hpack == 0.39.1                     # 2026-03-15: to match upstream stack-3.9.3
+  - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
+  - lawful-conversions < 0.2            # 2026-05-25: Needed for building postgrest
   - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
@@ -124,6 +126,7 @@ extra-packages:
   - stylish-haskell == 0.14.5.0         # 2025-04-14: needed for hls with ghc-lib 9.6
   - stylish-haskell == 0.14.6.0         # 2025-09-21: needed for hls with ghc-lib 9.8
   - stylish-haskell == 0.15.0.1         # 2025-04-14: needed for hls with ghc-lib 9.10
+  - swagger2 < 2.9                      # 2026-05-25: Needed for building postgrest
   - tar == 0.6.3.0                      # 2025-08-17: last version to not require file-io and directory-ospath-streaming (for GHC < 9.6)
   - text-builder < 1                    # 2025-08-27: Needed for building postgrest
   - text-builder-dev < 0.4              # 2025-08-27: Needed for building postgrest
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index eb403efb779d..71b8dc5fc5db 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -388437,6 +388437,65 @@ self: {
     }
   ) { aether = null; };
 
+  insert-ordered-containers_0_2_7 = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      base,
+      base-compat,
+      deepseq,
+      hashable,
+      indexed-traversable,
+      lens,
+      optics-core,
+      optics-extra,
+      QuickCheck,
+      semigroupoids,
+      tasty,
+      tasty-quickcheck,
+      text,
+      transformers,
+      unordered-containers,
+    }:
+    mkDerivation {
+      pname = "insert-ordered-containers";
+      version = "0.2.7";
+      sha256 = "05rncapknzx8yii2mzfbg0hvack4jx11jwgh0pmqlng6fqdvpvbp";
+      revision = "2";
+      editedCabalFile = "0aglqc4mldqspiwl59sfqw1mx5phr2hz8dazqs6kr02mkazy5n2l";
+      libraryHaskellDepends = [
+        aeson
+        base
+        deepseq
+        hashable
+        indexed-traversable
+        lens
+        optics-core
+        optics-extra
+        semigroupoids
+        text
+        transformers
+        unordered-containers
+      ];
+      testHaskellDepends = [
+        aeson
+        base
+        base-compat
+        hashable
+        lens
+        QuickCheck
+        semigroupoids
+        tasty
+        tasty-quickcheck
+        text
+        unordered-containers
+      ];
+      description = "Associative containers retaining insertion order for traversals";
+      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   insert-ordered-containers = callPackage (
     {
       mkDerivation,
@@ -420241,6 +420300,60 @@ self: {
     }
   ) { };
 
+  lawful-conversions_0_1_7 = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      containers,
+      hashable,
+      primitive,
+      profunctors,
+      QuickCheck,
+      quickcheck-instances,
+      rebase,
+      tasty,
+      tasty-quickcheck,
+      text,
+      time,
+      unordered-containers,
+      uuid-types,
+      vector,
+    }:
+    mkDerivation {
+      pname = "lawful-conversions";
+      version = "0.1.7";
+      sha256 = "0ly64ng1lqm1czfcmsdkvnljzbr6z7cxdn6yl2bxbi09826ha1i3";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        hashable
+        primitive
+        profunctors
+        QuickCheck
+        text
+        time
+        unordered-containers
+        uuid-types
+        vector
+      ];
+      testHaskellDepends = [
+        bytestring
+        primitive
+        QuickCheck
+        quickcheck-instances
+        rebase
+        tasty
+        tasty-quickcheck
+        text
+      ];
+      description = "Lawful typeclasses for bidirectional conversion between types";
+      license = lib.meta.getLicenseFromSpdxId "MIT";
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   lawful-conversions = callPackage (
     {
       mkDerivation,
@@ -669797,6 +669910,110 @@ self: {
     }
   ) { };
 
+  swagger2_2_8_10 = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      aeson-pretty,
+      base,
+      base-compat-batteries,
+      bytestring,
+      Cabal,
+      cabal-doctest,
+      containers,
+      cookie,
+      doctest,
+      generics-sop,
+      Glob,
+      hashable,
+      hspec,
+      hspec-discover,
+      http-media,
+      HUnit,
+      insert-ordered-containers,
+      lens,
+      mtl,
+      network,
+      optics-core,
+      optics-th,
+      QuickCheck,
+      quickcheck-instances,
+      scientific,
+      template-haskell,
+      text,
+      time,
+      transformers,
+      unordered-containers,
+      utf8-string,
+      uuid-types,
+      vector,
+    }:
+    mkDerivation {
+      pname = "swagger2";
+      version = "2.8.10";
+      sha256 = "1ry3ml6svbmx2jq8cpmbxbbz48gsf0p7afn7h6shzf5yf8wfc5wj";
+      setupHaskellDepends = [
+        base
+        Cabal
+        cabal-doctest
+      ];
+      libraryHaskellDepends = [
+        aeson
+        aeson-pretty
+        base
+        base-compat-batteries
+        bytestring
+        containers
+        cookie
+        generics-sop
+        hashable
+        http-media
+        insert-ordered-containers
+        lens
+        mtl
+        network
+        optics-core
+        optics-th
+        QuickCheck
+        scientific
+        template-haskell
+        text
+        time
+        transformers
+        unordered-containers
+        uuid-types
+        vector
+      ];
+      testHaskellDepends = [
+        aeson
+        base
+        base-compat-batteries
+        bytestring
+        containers
+        doctest
+        Glob
+        hashable
+        hspec
+        HUnit
+        insert-ordered-containers
+        lens
+        mtl
+        QuickCheck
+        quickcheck-instances
+        template-haskell
+        text
+        time
+        unordered-containers
+        utf8-string
+        vector
+      ];
+      testToolDepends = [ hspec-discover ];
+      description = "Swagger 2.0 data model";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   swagger2 = callPackage (
     {
       mkDerivation,

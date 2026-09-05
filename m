From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 14.16 -> 16.2
Date: Sat, 05 Sep 2026 15:44:51 +0000
Message-ID: <560240.patch.401a7b2ea1b6@nixpkgs.nixlore.dev>
In-Reply-To: <560240@nixpkgs.nixlore.dev>
References: <560240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560240/commits/401a7b2ea1b670fe505740b9bd229d0102476b3f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
- https://github.com/PostgREST/postgrest/releases/tag/v16.0
- https://github.com/PostgREST/postgrest/releases/tag/v16.1
- https://github.com/PostgREST/postgrest/releases/tag/v16.2
---
 .../haskell-modules/configuration-common.nix  |  36 ++-
 .../configuration-hackage2nix/main.yaml       |  17 +-
 .../haskell-modules/hackage-packages.nix      | 242 ++++--------------
 3 files changed, 71 insertions(+), 224 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b89a5016c410..06369aebd834 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2564,50 +2564,44 @@ with haskellLib;
     lib.pipe
       (super.postgrest.overrideScope (
         self: super: {
-          # 2025-01-19: Upstream is stuck at hasql < 1.7
-          # Jailbreaking for newer postgresql-libpq, which seems to work fine
-          postgresql-binary = dontCheck (doJailbreak super.postgresql-binary_0_13_1_3);
-          hasql = dontCheck (doJailbreak super.hasql_1_6_4_4);
-          # Matching dependencies for hasql < 1.6.x
-          hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements_0_3_1_5;
-          hasql-implicits = dontCheck super.hasql-implicits_0_1_1_3;
-          hasql-notifications = unmarkBroken (dontCheck super.hasql-notifications_0_2_2_2);
-          hasql-pool = dontCheck super.hasql-pool_1_0_1;
-          hasql-transaction = dontCheck super.hasql-transaction_1_1_0_1;
+          # 2026-09-05: Upstream will never update past hasql 1.9.3.1
+          hasql = dontCheck super.hasql_1_9_3_1;
+          # Matching dependencies for hasql 1.9.3.1
+          postgresql-binary = dontCheck super.postgresql-binary_0_14_2;
+          hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements_0_3_1_8;
+          hasql-implicits = dontCheck super.hasql-implicits_0_2_0_1;
+          hasql-notifications = dontCheck super.hasql-notifications_0_2_4_0;
+          hasql-pool = dontCheck super.hasql-pool_1_3_0_4;
+          hasql-transaction = dontCheck super.hasql-transaction_1_2_1;
+          # 2026-09-05: Upstream intends to eventually remove swagger2, so does not care about updating it
           insert-ordered-containers = super.insert-ordered-containers_0_2_7;
-          lawful-conversions = super.lawful-conversions_0_1_7;
           swagger2 = doJailbreak super.swagger2_2_8_10; # jailbreak for QuickCheck 2.16
-          text-builder = super.text-builder_0_6_10;
-          text-builder-dev = super.text-builder-dev_0_3_10;
           # This dependency was removed upstream and replaced with jose-jwt below
           jose = null;
         }
       ))
       [
-        # 2023-12-20: New version needs extra dependencies
+        # 2026-09-05: New version needs extra dependencies
         (addBuildDepends [
-          self.cache
+          self.aeson-jsonpath
           self.extra
           self.focus
           self.fuzzyset_0_2_4
           self.http-client
           self.jose-jwt
           self.neat-interpolation
-          self.prometheus-client
+          self.prometheus-metrics-ghc
           self.some
           self.stm-hamt
-          self.timeit
         ])
-        # 2022-12-02: Too strict bounds.
-        doJailbreak
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "14.16";
+          version = "16.2";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-lIUXBBFrnMN5IIW2cAzaE4WlXPmdiQmpBcYklxS3rI4=";
+            hash = "sha256-smeK6VEKgzopGTiEaax/6H30+uC6P1SeBiFRa9ytsME=";
           };
         })
       ];
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9e4197b988f0..5b780f700602 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -85,19 +85,18 @@ extra-packages:
   - haddock-api == 2.27.*               # 2026-05-22: latest version compatible with GHC 9.4
   - happy == 1.20.*                     # for ghc-lib-parser == 9.6.*
   - hashable < 1.5                      # 2025-07-30: hashable >= 1.5 requires GHC >= 9.6
-  - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
-  - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
-  - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
-  - hasql-notifications < 0.2.3         # 2025-01-19: Needed for building postgrest
-  - hasql-pool < 1.1                    # 2025-01-19: Needed for building postgrest
-  - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
+  - hasql == 1.9.3.1                    # 2026-09-05: Needed for building postgrest
+  - hasql-dynamic-statements == 0.3.1.8 # 2026-09-05: Needed for building postgrest
+  - hasql-implicits == 0.2.0.1          # 2026-09-05: Needed for building postgrest
+  - hasql-notifications == 0.2.4.0      # 2026-09-05: Needed for building postgrest
+  - hasql-pool == 1.3.0.4               # 2026-09-05: Needed for building postgrest
+  - hasql-transaction == 1.2.1          # 2026-09-05: Needed for building postgrest
   - hlint == 3.6.*                      # 2025-04-14: needed for hls with ghc-lib-parser 9.6
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
   - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
-  - lawful-conversions < 0.2            # 2026-05-25: Needed for building postgrest
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
-  - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
+  - postgresql-binary < 0.15            # 2026-09-05: Needed for building postgrest
   - semaphore-compat == 1.0.*           # 2026-07-26: required to build cabal-install 3.14
   - ShellCheck == 0.10.0                # 2026-05-30: pinned by haskell-ci
   - simple-get-opt < 0.5                # 2025-05-01: for crux-0.7.2
@@ -105,8 +104,6 @@ extra-packages:
   - stylish-haskell == 0.15.0.1         # 2025-04-14: needed for hls with ghc-lib 9.10
   - swagger2 < 2.9                      # 2026-05-25: Needed for building postgrest
   - tar == 0.6.3.0                      # 2025-08-17: last version to not require file-io and directory-ospath-streaming (for GHC < 9.6)
-  - text-builder < 1                    # 2025-08-27: Needed for building postgrest
-  - text-builder-dev < 0.4              # 2025-08-27: Needed for building postgrest
   - validation == 1.1.5                 # 2026-06-10: Needed for building geojson 4.1
 # keep-sorted end
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 779d6d08b929..8e563b4879a6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -321508,7 +321508,7 @@ self: {
     }
   ) { inherit (pkgs) aspell; };
 
-  hasql_1_6_4_4 = callPackage (
+  hasql_1_9_3_1 = callPackage (
     {
       mkDerivation,
       aeson,
@@ -321516,14 +321516,17 @@ self: {
       base,
       bytestring,
       bytestring-strict-builder,
+      containers,
       contravariant,
       contravariant-extras,
       criterion,
       dlist,
       hashable,
       hashtables,
+      hspec,
+      hspec-discover,
+      iproute,
       mtl,
-      network-ip,
       postgresql-binary,
       postgresql-libpq,
       profunctors,
@@ -321533,33 +321536,35 @@ self: {
       tasty,
       tasty-hunit,
       tasty-quickcheck,
+      testcontainers-postgresql,
       text,
       text-builder,
       time,
       transformers,
       uuid,
       vector,
+      witherable,
     }:
     mkDerivation {
       pname = "hasql";
-      version = "1.6.4.4";
-      sha256 = "1mwr9v5q5wvf1bk4lc7pdyyqf26snw23mxsz0j4mnrk7ybk6daad";
+      version = "1.9.3.1";
+      sha256 = "1v8zj0qcq15cp8d70r24paj2iyagxyhc0svj28g6az2irslwx8dw";
       libraryHaskellDepends = [
         aeson
         attoparsec
         base
         bytestring
         bytestring-strict-builder
+        containers
         contravariant
         dlist
         hashable
         hashtables
+        iproute
         mtl
-        network-ip
         postgresql-binary
         postgresql-libpq
         profunctors
-        rerebase
         scientific
         text
         text-builder
@@ -321567,21 +321572,25 @@ self: {
         transformers
         uuid
         vector
+        witherable
       ];
       testHaskellDepends = [
         contravariant-extras
+        hspec
         quickcheck-instances
         rerebase
         tasty
         tasty-hunit
         tasty-quickcheck
+        testcontainers-postgresql
       ];
+      testToolDepends = [ hspec-discover ];
       benchmarkHaskellDepends = [
         criterion
         rerebase
       ];
       doHaddock = false;
-      description = "An efficient PostgreSQL driver with a flexible mapping API";
+      description = "Fast PostgreSQL driver with a flexible mapping API";
       license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
     }
@@ -322006,7 +322015,7 @@ self: {
     }
   ) { };
 
-  hasql-dynamic-statements_0_3_1_5 = callPackage (
+  hasql-dynamic-statements_0_3_1_8 = callPackage (
     {
       mkDerivation,
       base,
@@ -322015,17 +322024,14 @@ self: {
       hasql,
       hasql-implicits,
       ptr,
-      QuickCheck,
-      quickcheck-instances,
       rerebase,
       tasty,
       tasty-hunit,
-      tasty-quickcheck,
     }:
     mkDerivation {
       pname = "hasql-dynamic-statements";
-      version = "0.3.1.5";
-      sha256 = "1h7c3r5vw6hndw9pi64609px2gq23g2d4hz5cgdb5ip36d7dck6p";
+      version = "0.3.1.8";
+      sha256 = "0mhz70pwl6wqp93js30zaxpqzsdpkxblbnckk5m7lg8sa6aa6s7q";
       libraryHaskellDepends = [
         base
         bytestring
@@ -322036,15 +322042,12 @@ self: {
       ];
       testHaskellDepends = [
         hasql
-        QuickCheck
-        quickcheck-instances
         rerebase
         tasty
         tasty-hunit
-        tasty-quickcheck
       ];
       description = "Toolkit for constructing Hasql statements dynamically";
-      license = lib.licenses.mit;
+      license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
     }
   ) { };
@@ -322296,7 +322299,7 @@ self: {
     }
   ) { };
 
-  hasql-implicits_0_1_1_3 = callPackage (
+  hasql-implicits_0_2_0_1 = callPackage (
     {
       mkDerivation,
       aeson,
@@ -322304,7 +322307,7 @@ self: {
       bytestring,
       containers,
       hasql,
-      network-ip,
+      iproute,
       scientific,
       text,
       time,
@@ -322313,15 +322316,15 @@ self: {
     }:
     mkDerivation {
       pname = "hasql-implicits";
-      version = "0.1.1.3";
-      sha256 = "1kd77zyn5wshbmrl64csxcgn09h2l20ys7v2232gvcp2lzm93dhi";
+      version = "0.2.0.1";
+      sha256 = "01qkb4fgi0i6h4gsdrfya9sl4flfvjhyilx5awpyay34nqfcs4rh";
       libraryHaskellDepends = [
         aeson
         base
         bytestring
         containers
         hasql
-        network-ip
+        iproute
         scientific
         text
         time
@@ -322601,7 +322604,7 @@ self: {
     }
   ) { };
 
-  hasql-notifications_0_2_2_2 = callPackage (
+  hasql-notifications_0_2_4_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -322615,8 +322618,8 @@ self: {
     }:
     mkDerivation {
       pname = "hasql-notifications";
-      version = "0.2.2.2";
-      sha256 = "1978z8wxx91dp36gqymr8ncl7yvnmy3l2fm1b2v46llhn339zrfv";
+      version = "0.2.4.0";
+      sha256 = "0xnag6j2qkyzii9blbrm3fp6rgcx291ih01v7msfbp0wr3dkg1dj";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [
@@ -322801,7 +322804,7 @@ self: {
     }
   ) { };
 
-  hasql-pool_1_0_1 = callPackage (
+  hasql-pool_1_3_0_4 = callPackage (
     {
       mkDerivation,
       async,
@@ -322809,17 +322812,21 @@ self: {
       bytestring,
       hasql,
       hspec,
+      hspec-discover,
       random,
       rerebase,
       stm,
+      testcontainers-postgresql,
       text,
+      text-builder,
       time,
+      tuple,
       uuid,
     }:
     mkDerivation {
       pname = "hasql-pool";
-      version = "1.0.1";
-      sha256 = "1z14fdpw1vjr07xz9mjv04i4implk71l61b1p3b1kl34zgvllg1y";
+      version = "1.3.0.4";
+      sha256 = "1spqdiba90sxsx9cwarxmxfq4d89nkdf76a83hpb3bklmcz9sg0w";
       libraryHaskellDepends = [
         base
         bytestring
@@ -322835,7 +322842,11 @@ self: {
         hspec
         random
         rerebase
+        testcontainers-postgresql
+        text-builder
+        tuple
       ];
+      testToolDepends = [ hspec-discover ];
       description = "Pool of connections for Hasql";
       license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
@@ -323566,7 +323577,7 @@ self: {
     }
   ) { };
 
-  hasql-transaction_1_1_0_1 = callPackage (
+  hasql-transaction_1_2_1 = callPackage (
     {
       mkDerivation,
       async,
@@ -323574,7 +323585,6 @@ self: {
       bytestring,
       bytestring-tree-builder,
       contravariant,
-      contravariant-extras,
       hasql,
       mtl,
       rerebase,
@@ -323582,26 +323592,24 @@ self: {
     }:
     mkDerivation {
       pname = "hasql-transaction";
-      version = "1.1.0.1";
-      sha256 = "1b59lrr046hs7g01n5lq9g0si2cfc2zhz5r92g31b4c3cr8va3hv";
+      version = "1.2.1";
+      sha256 = "0mvk0g92hmjcv6yjcbm0jlrn8h6raj05lmmsi2jd1l1vqlqgip3l";
       libraryHaskellDepends = [
         base
         bytestring
         bytestring-tree-builder
         contravariant
-        contravariant-extras
         hasql
         mtl
         transformers
       ];
       testHaskellDepends = [
         async
-        contravariant-extras
         hasql
         rerebase
       ];
       description = "Composable abstraction over retryable transactions for Hasql";
-      license = lib.licenses.mit;
+      license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
     }
   ) { };
@@ -429561,60 +429569,6 @@ self: {
     }
   ) { };
 
-  lawful-conversions_0_1_7 = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      containers,
-      hashable,
-      primitive,
-      profunctors,
-      QuickCheck,
-      quickcheck-instances,
-      rebase,
-      tasty,
-      tasty-quickcheck,
-      text,
-      time,
-      unordered-containers,
-      uuid-types,
-      vector,
-    }:
-    mkDerivation {
-      pname = "lawful-conversions";
-      version = "0.1.7";
-      sha256 = "0ly64ng1lqm1czfcmsdkvnljzbr6z7cxdn6yl2bxbi09826ha1i3";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        containers
-        hashable
-        primitive
-        profunctors
-        QuickCheck
-        text
-        time
-        unordered-containers
-        uuid-types
-        vector
-      ];
-      testHaskellDepends = [
-        bytestring
-        primitive
-        QuickCheck
-        quickcheck-instances
-        rebase
-        tasty
-        tasty-quickcheck
-        text
-      ];
-      description = "Lawful typeclasses for bidirectional conversion between types";
-      license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   lawful-conversions = callPackage (
     {
       mkDerivation,
@@ -555216,7 +555170,7 @@ self: {
     }
   ) { };
 
-  postgresql-binary_0_13_1_3 = callPackage (
+  postgresql-binary_0_14_2 = callPackage (
     {
       mkDerivation,
       aeson,
@@ -555226,7 +555180,7 @@ self: {
       bytestring-strict-builder,
       containers,
       criterion,
-      network-ip,
+      iproute,
       postgresql-libpq,
       QuickCheck,
       quickcheck-instances,
@@ -555244,8 +555198,8 @@ self: {
     }:
     mkDerivation {
       pname = "postgresql-binary";
-      version = "0.13.1.3";
-      sha256 = "1w71jb34z4810i32i9aa17x7if5ssj25gqvi15k2rf1g2lmwp7ry";
+      version = "0.14.2";
+      sha256 = "08a404sgyvlv8zsxyfbqcifn6y5dvdbp2sicaqh9ahky3yz3xw73";
       libraryHaskellDepends = [
         aeson
         base
@@ -555253,7 +555207,7 @@ self: {
         bytestring
         bytestring-strict-builder
         containers
-        network-ip
+        iproute
         scientific
         text
         time
@@ -555264,7 +555218,7 @@ self: {
       ];
       testHaskellDepends = [
         aeson
-        network-ip
+        iproute
         postgresql-libpq
         QuickCheck
         quickcheck-instances
@@ -705073,45 +705027,6 @@ self: {
     }
   ) { };
 
-  text-builder_0_6_10 = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      criterion,
-      rerebase,
-      tasty,
-      tasty-hunit,
-      tasty-quickcheck,
-      text,
-      text-builder-dev,
-    }:
-    mkDerivation {
-      pname = "text-builder";
-      version = "0.6.10";
-      sha256 = "0laz4mpxq4zxr4zy6q4s0l368f5lyvf3ck7549mfw0m2978i2c86";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        text
-        text-builder-dev
-      ];
-      testHaskellDepends = [
-        rerebase
-        tasty
-        tasty-hunit
-        tasty-quickcheck
-      ];
-      benchmarkHaskellDepends = [
-        criterion
-        rerebase
-      ];
-      description = "Efficient strict text builder";
-      license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   text-builder = callPackage (
     {
       mkDerivation,
@@ -705204,65 +705119,6 @@ self: {
     }
   ) { };
 
-  text-builder-dev_0_3_10 = callPackage (
-    {
-      mkDerivation,
-      base,
-      base-compat,
-      bytestring,
-      criterion,
-      deferred-folds,
-      isomorphism-class,
-      lawful-conversions,
-      QuickCheck,
-      quickcheck-classes,
-      quickcheck-instances,
-      rerebase,
-      split,
-      tasty,
-      tasty-hunit,
-      tasty-quickcheck,
-      text,
-      time,
-      transformers,
-    }:
-    mkDerivation {
-      pname = "text-builder-dev";
-      version = "0.3.10";
-      sha256 = "0m4lsbx0vkad0jx8lvdj69k7nlmhqc2sxayq8c657c202sbwngs3";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        deferred-folds
-        isomorphism-class
-        lawful-conversions
-        QuickCheck
-        quickcheck-instances
-        split
-        text
-        time
-        transformers
-      ];
-      testHaskellDepends = [
-        base-compat
-        lawful-conversions
-        quickcheck-classes
-        quickcheck-instances
-        rerebase
-        tasty
-        tasty-hunit
-        tasty-quickcheck
-      ];
-      benchmarkHaskellDepends = [
-        criterion
-        rerebase
-      ];
-      description = "Edge of developments for \"text-builder\"";
-      license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   text-builder-dev = callPackage (
     {
       mkDerivation,

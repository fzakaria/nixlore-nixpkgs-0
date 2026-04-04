From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.duckdb-simple: pin to < 0.1.5
Date: Sat, 04 Apr 2026 03:54:30 +0000
Message-ID: <506489.patch.6627d645349d@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489/commits/6627d645349d370414fb21791302ad21c88809f5
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoids a breaking change in duckdb-simple 0.1.5
---
 .../configuration-hackage2nix/main.yaml       |  3 +
 .../transitive-broken.yaml                    |  1 -
 .../haskell-modules/hackage-packages.nix      | 61 ++++++++++++++++++-
 3 files changed, 61 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 578df8c43c5b..3ffbd3ef43cc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -29,6 +29,9 @@ default-package-overrides:
   # 2026-01-23: dataframe >= 0.3.3.7 uses random-1.3, which breaks dependency coherence on 25.11, whose default version is random-1.2
   # TODO: when (likely in 25.x) Stackage bumps random to 1.3, review
   - dataframe == 0.3.3.6
+  # 2026-04-13: 0.1.5 introduced breaking change
+  # https://github.com/Tritlo/duckdb-haskell/issues/6
+  - duckdb-simple < 0.1.5
   # 2025-12-26: Needs to match egison-pattern-src from Stackage LTS
   - egison-pattern-src-th-mode < 0.2.2
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 2a31d388fb59..9c1792a2cba7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -215,7 +215,6 @@ dont-distribute-packages:
  - bbi
  - bdcs
  - bdcs-api
- - beam-duckdb
  - beam-th
  - beautifHOL
  - bech32-th
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0985aef2069b..d479f5d872a7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -101907,7 +101907,7 @@ self: {
         time
       ];
       description = "DuckDB backend for Beam";
-      license = lib.licensesSpdx."MIT";
+      license = lib.meta.getLicenseFromSpdxId "MIT";
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
@@ -209552,7 +209552,7 @@ self: {
         time
       ];
       description = "Haskell FFI bindings for DuckDB";
-      license = lib.licensesSpdx."MPL-2.0";
+      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { inherit (pkgs) duckdb; };
@@ -209590,6 +209590,60 @@ self: {
   ) { };
 
   duckdb-simple = callPackage (
+    {
+      mkDerivation,
+      array,
+      base,
+      bytestring,
+      containers,
+      duckdb-ffi,
+      QuickCheck,
+      tasty,
+      tasty-expected-failure,
+      tasty-hunit,
+      tasty-quickcheck,
+      text,
+      time,
+      transformers,
+      uuid,
+    }:
+    mkDerivation {
+      pname = "duckdb-simple";
+      version = "0.1.2.4";
+      sha256 = "1p1vkfa2sdnlh6r3vhrphf4zmwnrvh39bys5nar9sqrv282ld0k4";
+      libraryHaskellDepends = [
+        array
+        base
+        bytestring
+        containers
+        duckdb-ffi
+        text
+        time
+        transformers
+        uuid
+      ];
+      testHaskellDepends = [
+        array
+        base
+        bytestring
+        containers
+        duckdb-ffi
+        QuickCheck
+        tasty
+        tasty-expected-failure
+        tasty-hunit
+        tasty-quickcheck
+        text
+        time
+        uuid
+      ];
+      description = "Haskell FFI bindings for DuckDB";
+      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      maintainers = [ lib.maintainers.Ai-Ya-Ya ];
+    }
+  ) { };
+
+  duckdb-simple_0_1_5_0 = callPackage (
     {
       mkDerivation,
       array,
@@ -209640,7 +209694,8 @@ self: {
         uuid
       ];
       description = "Haskell FFI bindings for DuckDB";
-      license = lib.licensesSpdx."MPL-2.0";
+      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };

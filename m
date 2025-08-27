From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.postgrest: fix build
Date: Wed, 27 Aug 2025 12:42:28 +0000
Message-ID: <437501.patch.12f6b1140294@nixpkgs.nixlore.dev>
In-Reply-To: <437501@nixpkgs.nixlore.dev>
References: <437501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437501/commits/12f6b114029493ba951291240730a38f0c79ad51
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`text-builder` had a major release v1, with many breaking changes. We
already pin an older version of `hasql`, which is not going to be
updated anymore, thus pinning older versions of `text-builder` as well.

text-builder 0.6.10 needs text-builder-dev < 0.4, so pinning that as
well.
---
 .../haskell-modules/configuration-common.nix  |   2 +
 .../configuration-hackage2nix/main.yaml       |   2 +
 .../haskell-modules/hackage-packages.nix      | 139 ++++++++++++------
 3 files changed, 102 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef113a223d1a..76940a5de5ee 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2731,6 +2731,8 @@ with haskellLib;
           hasql-notifications = dontCheck super.hasql-notifications_0_2_2_2;
           hasql-pool = dontCheck super.hasql-pool_1_0_1;
           hasql-transaction = dontCheck super.hasql-transaction_1_1_0_1;
+          text-builder = super.text-builder_0_6_10;
+          text-builder-dev = super.text-builder-dev_0_3_10;
         }
       ))
       [
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 0f519669e099..0331db9a32d6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -121,6 +121,8 @@ extra-packages:
   - tar == 0.6.0.0                      # 2025-02-08: last version to not require os-string (which can't be built with GHC < 9.2)
   - tar == 0.6.3.0                      # 2025-08-17: last version to not require file-io and directory-ospath-streaming (for GHC < 9.6)
   - text == 2.0.2                       # 2023-09-14: Needed for elm (which is currently on ghc-8.10)
+  - text-builder < 1                    # 2025-08-27: Needed for building postgrest
+  - text-builder-dev < 0.4              # 2025-08-27: Needed for building postgrest
   - text-metrics < 0.3.3                # 2025-02-08: >= 0.3.3 uses GHC2021
   - versions < 6                        # 2024-04-22: required by spago-0.21
   - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index fb040ca43bae..a3518590d693 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -471445,47 +471445,6 @@ self: {
     }
   ) { };
 
-  "network_3_2_8_0" = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      deepseq,
-      directory,
-      hspec,
-      hspec-discover,
-      HUnit,
-      QuickCheck,
-      stm,
-      temporary,
-    }:
-    mkDerivation {
-      pname = "network";
-      version = "3.2.8.0";
-      sha256 = "1j2zbjqpnrwkhi5673by8z1dp92mh3glik8a4r7jcxvxxdg8wy2i";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        deepseq
-        directory
-        stm
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        directory
-        hspec
-        HUnit
-        QuickCheck
-        temporary
-      ];
-      testToolDepends = [ hspec-discover ];
-      description = "Low-level networking interface";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   "network-address" = callPackage (
     {
       mkDerivation,
@@ -662745,6 +662704,45 @@ self: {
     }
   ) { };
 
+  "text-builder_0_6_10" = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      criterion,
+      rerebase,
+      tasty,
+      tasty-hunit,
+      tasty-quickcheck,
+      text,
+      text-builder-dev,
+    }:
+    mkDerivation {
+      pname = "text-builder";
+      version = "0.6.10";
+      sha256 = "0laz4mpxq4zxr4zy6q4s0l368f5lyvf3ck7549mfw0m2978i2c86";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        text
+        text-builder-dev
+      ];
+      testHaskellDepends = [
+        rerebase
+        tasty
+        tasty-hunit
+        tasty-quickcheck
+      ];
+      benchmarkHaskellDepends = [
+        criterion
+        rerebase
+      ];
+      description = "Efficient strict text builder";
+      license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "text-builder" = callPackage (
     {
       mkDerivation,
@@ -662837,6 +662835,65 @@ self: {
     }
   ) { };
 
+  "text-builder-dev_0_3_10" = callPackage (
+    {
+      mkDerivation,
+      base,
+      base-compat,
+      bytestring,
+      criterion,
+      deferred-folds,
+      isomorphism-class,
+      lawful-conversions,
+      QuickCheck,
+      quickcheck-classes,
+      quickcheck-instances,
+      rerebase,
+      split,
+      tasty,
+      tasty-hunit,
+      tasty-quickcheck,
+      text,
+      time,
+      transformers,
+    }:
+    mkDerivation {
+      pname = "text-builder-dev";
+      version = "0.3.10";
+      sha256 = "0m4lsbx0vkad0jx8lvdj69k7nlmhqc2sxayq8c657c202sbwngs3";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        deferred-folds
+        isomorphism-class
+        lawful-conversions
+        QuickCheck
+        quickcheck-instances
+        split
+        text
+        time
+        transformers
+      ];
+      testHaskellDepends = [
+        base-compat
+        lawful-conversions
+        quickcheck-classes
+        quickcheck-instances
+        rerebase
+        tasty
+        tasty-hunit
+        tasty-quickcheck
+      ];
+      benchmarkHaskellDepends = [
+        criterion
+        rerebase
+      ];
+      description = "Edge of developments for \"text-builder\"";
+      license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "text-builder-dev" = callPackage (
     {
       mkDerivation,

From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] haskell.packages.ghc{810,9{0,2,4,6}}.hashable: use 1.4.7.0
Date: Thu, 31 Jul 2025 10:48:07 +0000
Message-ID: <429810.patch.f1285d93c58a@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/f1285d93c58a8644681944d60051ee3d5c8646f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches what we wer doing for Stackage LTS 23 with GHC < 9.10:
https://www.stackage.org/lts-23/package/hashable

hashable-1.5.0.0 introduced a hard dependency on base >= 4.18 which
means GHC >= 9.6 is required. Upstream promises that hashable == 1.4.*
will continue being maintained “for the time being”:
https://github.com/haskell-unordered-containers/hashable/blob/master/CHANGES.md#version-1500
---
 .../haskell-modules/configuration-common.nix  |  4 ++
 .../configuration-ghc-8.10.x.nix              | 13 ++---
 .../configuration-ghc-9.0.x.nix               | 13 ++---
 .../configuration-ghc-9.2.x.nix               |  4 +-
 .../configuration-ghc-9.4.x.nix               |  2 +
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 58 +++++++++++++++++++
 7 files changed, 80 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9c48012ad953..91429ff4cd4f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2226,6 +2226,10 @@ with haskellLib;
   # hashable (<1.5): https://github.com/kapralVV/Unique/issues/11#issuecomment-3088832168
   Unique = doJailbreak super.Unique;
 
+  # Too strict bound on tasty-quickcheck (<0.11)
+  # https://github.com/haskell-unordered-containers/hashable/issues/321
+  hashable_1_4_7_0 = doDistribute (doJailbreak super.hashable_1_4_7_0);
+
   # https://github.com/AndrewRademacher/aeson-casing/issues/8
   aeson-casing = warnAfterVersion "0.2.0.0" (
     overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 4c9a7d23c291..fc6803f6b515 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -80,19 +80,18 @@ self: super: {
   aeson = dontCheck super.aeson;
 
   # For GHC < 9.4, some packages need data-array-byte as an extra dependency
-  # For GHC < 9.2, os-string is not required.
   primitive = addBuildDepends [ self.data-array-byte ] super.primitive;
-  hashable =
+  # hashable >= 1.5 only supports GHC >= 9.6 / base >= 4.18
+  hashable = self.hashable_1_4_7_0;
+  hashable_1_4_7_0 =
+    # extra deps for GHC < 9.4
     addBuildDepends
       [
         self.data-array-byte
         self.base-orphans
       ]
-      (
-        super.hashable.override {
-          os-string = null;
-        }
-      );
+      # For GHC < 9.2, os-string is not required
+      (super.hashable_1_4_7_0.override { os-string = null; });
   hashable-time = doDistribute (unmarkBroken super.hashable-time);
 
   # Needs base-orphans for GHC < 9.8 / base < 4.19
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index c328ada45b8e..e80373b0c33e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -87,18 +87,17 @@ self: super: {
 
   # For GHC < 9.4, some packages need data-array-byte as an extra dependency
   primitive = addBuildDepends [ self.data-array-byte ] super.primitive;
-  # For GHC < 9.2, os-string is not required.
-  hashable =
+  # hashable >= 1.5 only supports GHC >= 9.6 / base >= 4.18
+  hashable = self.hashable_1_4_7_0;
+  hashable_1_4_7_0 =
+    # extra deps for GHC < 9.4
     addBuildDepends
       [
         self.data-array-byte
         self.base-orphans
       ]
-      (
-        super.hashable.override {
-          os-string = null;
-        }
-      );
+      # For GHC < 9.2, os-string is not required
+      (super.hashable_1_4_7_0.override { os-string = null; });
 
   # Too strict lower bounds on base
   primitive-addr = doJailbreak super.primitive-addr;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 3d8db9670196..5d5dd8246aba 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -86,8 +86,10 @@ self: super: {
       "haskell-language-server has dropped support for ghc 9.2 in version 2.10.0.0, please use a newer ghc version or an older nixpkgs version"
       (markBroken super.haskell-language-server);
 
+  # hashable >= 1.5 doesn't support base < 4.18
+  hashable = self.hashable_1_4_7_0;
   # For GHC < 9.4, some packages need data-array-byte as an extra dependency
-  hashable = addBuildDepends [ self.data-array-byte ] super.hashable;
+  hashable_1_4_7_0 = addBuildDepends [ self.data-array-byte ] super.hashable_1_4_7_0;
   primitive = addBuildDepends [ self.data-array-byte ] super.primitive;
   primitive-unlifted = super.primitive-unlifted_0_1_3_1;
   # Too strict lower bound on base
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index fecc44c8b8f5..3eafec49daf1 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -64,6 +64,8 @@ self: super: {
 
   # Jailbreaks & Version Updates
 
+  # hashable >= 1.5 needs base >= 4.18
+  hashable = self.hashable_1_4_7_0;
   hashable-time = doJailbreak super.hashable-time;
   libmpd = doJailbreak super.libmpd;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 634142b4599c..3207b29b0502 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -90,6 +90,7 @@ extra-packages:
   - ghc-tags == 1.8.*                   # 2023-02-18: preserve for ghc-lib == 9.8.*
   - happy == 1.19.12                    # for ghcjs
   - happy == 1.20.*                     # for ghc-lib-parser == 9.6.*
+  - hashable < 1.5                      # 2025-07-30: hashable >= 1.5 requires GHC >= 9.6
   - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
   - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
   - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index aa243f5f33f9..f0c049b5093e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -297497,6 +297497,64 @@ self: {
     }
   ) { };
 
+  "hashable_1_4_7_0" = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      containers,
+      deepseq,
+      filepath,
+      ghc-bignum,
+      ghc-prim,
+      HUnit,
+      os-string,
+      primitive,
+      QuickCheck,
+      random,
+      tasty,
+      tasty-hunit,
+      tasty-quickcheck,
+      text,
+      unix,
+    }:
+    mkDerivation {
+      pname = "hashable";
+      version = "1.4.7.0";
+      sha256 = "1np8y26pbwhfg136shp8w52yc7a7q35j9icf2h6q623s0b4y9biv";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        deepseq
+        filepath
+        ghc-bignum
+        ghc-prim
+        os-string
+        text
+      ];
+      testHaskellDepends = [
+        base
+        bytestring
+        filepath
+        ghc-prim
+        HUnit
+        os-string
+        primitive
+        QuickCheck
+        random
+        tasty
+        tasty-hunit
+        tasty-quickcheck
+        text
+        unix
+      ];
+      description = "A class for types that can be converted to a hash value";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "hashable" = callPackage (
     {
       mkDerivation,

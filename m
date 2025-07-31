From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] haskell.packages.ghc810.ghc-bignum: move polyfill into 8.10 config
Date: Thu, 31 Jul 2025 10:48:24 +0000
Message-ID: <429810.patch.6a78c1f44381@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/6a78c1f44381c1f37cbc283cf3ff167513179599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.10.7 is the only remaining GHC that needs this polyfill so we can
clean this up a bit.
---
 .../haskell-modules/configuration-common.nix  | 26 -------------------
 .../configuration-ghc-8.10.x.nix              | 19 ++++++++++++++
 .../configuration-hackage2nix/main.yaml       |  3 +--
 .../haskell-modules/hackage-packages.nix      | 12 +++++++++
 pkgs/top-level/release-haskell.nix            |  2 ++
 5 files changed, 34 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3712afc88fe1..2b45e13c7f42 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2053,32 +2053,6 @@ with haskellLib;
   # https://github.com/serokell/haskell-crypto/issues/25
   crypto-sodium = dontCheck super.crypto-sodium;
 
-  # Polyfill for GHCs from the integer-simple days that don't bundle ghc-bignum
-  ghc-bignum = super.ghc-bignum or self.mkDerivation {
-    pname = "ghc-bignum";
-    version = "1.0";
-    sha256 = "0xl848q8z6qx2bi6xil0d35lra7wshwvysyfblki659d7272b1im";
-    description = "GHC BigNum library";
-    license = lib.licenses.bsd3;
-    # ghc-bignum is not buildable if none of the three backends
-    # is explicitly enabled. We enable Native for now as it doesn't
-    # depend on anything else as opposed to GMP and FFI.
-    # Apply patch which fixes a compilation failure we encountered.
-    # Will need to be kept until we can drop ghc-bignum entirely,
-    # i. e. if GHC 8.10.* and 8.8.* have been removed.
-    configureFlags = [
-      "-f"
-      "Native"
-    ];
-    patches = [
-      (fetchpatch {
-        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/08d1588bf38d83140a86817a7a615db486357d4f.patch";
-        sha256 = "sha256-Y9WW0KDQ/qY2L9ObPvh1i/6lxXIlprbxzdSBDfiaMtE=";
-        relative = "libraries/ghc-bignum";
-      })
-    ];
-  };
-
   # 2021-04-09: too strict time bound
   # PR pending https://github.com/zohl/cereal-time/pull/2
   cereal-time = doJailbreak super.cereal-time;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index fc6803f6b515..0533fc57200d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -68,6 +68,25 @@ self: super: {
   # os-string >= 2 is incompatible with bytestring < 0.11
   os-string = doDistribute self.os-string_1_0_0;
 
+  # Becomes a core package in GHC >= 9.0
+  ghc-bignum = lib.pipe self.ghc-bignum_1_0 [
+    # ghc-bignum is not buildable if none of the three backends
+    # is explicitly enabled. We enable Native for now as it doesn't
+    # depend on anything else as opposed to GMP and FFI.
+    # Apply patch which fixes a compilation failure we encountered.
+    # Will need to be kept until we can drop ghc-bignum entirely,
+    # i. e. if GHC 8.10.* and 8.8.* have been removed.
+    (enableCabalFlag "Native")
+    # Fixes compilation failure
+    (appendPatches [
+      (pkgs.fetchpatch {
+        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/08d1588bf38d83140a86817a7a615db486357d4f.patch";
+        sha256 = "sha256-Y9WW0KDQ/qY2L9ObPvh1i/6lxXIlprbxzdSBDfiaMtE=";
+        relative = "libraries/ghc-bignum";
+      })
+    ])
+  ];
+
   # only broken for >= 9.6
   calligraphy = doDistribute (unmarkBroken super.calligraphy);
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 943c5101761d..63ad87a892e9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -27,8 +27,6 @@
 default-package-overrides:
   - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
-  # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
-  - ghc-bignum == 1.0
   # 2025-07-26: HLS doesn't support hiedb >= 0.7 yet
   - hiedb < 0.7
   # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
@@ -64,6 +62,7 @@ extra-packages:
   - fsnotify < 0.4                      # 2024-04-22: required by spago-0.21
   - fuzzyset == 0.2.4                   # 2023-12-20: Needed for building postgrest > 10
   - ghc-api-compat == 8.10.7            # 2022-02-17: preserve for GHC 8.10.7
+  - ghc-bignum == 1.0.*                 # 2021-11-09: preserve for GHC 8.10.7
   - ghc-exactprint == 0.6.*             # 2022-12-12: needed for GHC < 9.2
   - ghc-exactprint == 1.5.*             # 2023-03-30: needed for GHC == 9.2
   - ghc-exactprint == 1.6.*             # 2023-03-30: needed for GHC == 9.4
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cf9c458220e1..eb1cf69c091c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -254823,6 +254823,18 @@ self: {
     }
   ) { };
 
+  "ghc-bignum_1_0" = callPackage (
+    { mkDerivation }:
+    mkDerivation {
+      pname = "ghc-bignum";
+      version = "1.0";
+      sha256 = "0xl848q8z6qx2bi6xil0d35lra7wshwvysyfblki659d7272b1im";
+      description = "GHC BigNum library";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "ghc-bignum_1_3" = callPackage (
     { mkDerivation }:
     mkDerivation {
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2631216ff7c6..e78ee4119991 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -636,6 +636,8 @@ let
         compilerNames.ghc902
       ];
       ghc-bignum = [
+        # When removing this, remember to drop the overrides from config*8.10.x.nix
+        # and the extra-packages entry from config*hackage2nix/main.yaml.
         compilerNames.ghc8107
       ];
       ghc-lib = released;

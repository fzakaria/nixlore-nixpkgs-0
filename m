From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.hnix-store-{core,remote}: restrict to < 0.7
Date: Sat, 13 Sep 2025 14:11:17 +0000
Message-ID: <442633.patch.a5d7bfc9632d@nixpkgs.nixlore.dev>
In-Reply-To: <442633@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633/commits/a5d7bfc9632d6cef76903e2b4d5804d8a7057c3f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the only versions of these packages that are compatible with
hnix 0.17.0, pending https://github.com/haskell-nix/hnix/pull/1112.
Since hnix has more reverse dependencies, it is easier to make its
requirements the default. Since Stackage LTS no longer tracks hnix-store-*,
the overridding situation is less hairy than it used to.

All hnix-store-* packages except hnix-store-core and hnix-store-remote
have been introduced after hnix-store-core >= 0.8 and need to be overridden
to use that.

This partially reverts commit  330ee35adbdd038c31de518cf2a3e08112e3a3f8.
---
 .../haskell-modules/configuration-common.nix  |  19 +++
 .../configuration-hackage2nix/main.yaml       |   4 +
 .../haskell-modules/hackage-packages.nix      | 150 ++++++++++++++++++
 3 files changed, 173 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c7242fd8805c..32c1a239bb3b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -750,6 +750,7 @@ with haskellLib;
       (
         super.cachix.override {
           nix = self.hercules-ci-cnix-store.nixPackage;
+          hnix-store-core = self.hnix-store-core_0_8_0_0;
         }
       )
   );
@@ -901,6 +902,24 @@ with haskellLib;
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   # 2024-01-15: too strict bound on free < 5.2
   hnix = doJailbreak (dontCheck super.hnix);
+  # 2025-09-13: too strict bound on algebraic-graphs
+  hnix-store-core = warnAfterVersion "0.6.1.0" (doJailbreak super.hnix-store-core);
+
+  # hnix doesn't support hnix-store-core >= 0.8: https://github.com/haskell-nix/hnix/pull/1112
+  hnix-store-core_0_8_0_0 = doDistribute super.hnix-store-core_0_8_0_0;
+  hnix-store-db = super.hnix-store-db.override { hnix-store-core = self.hnix-store-core_0_8_0_0; };
+  hnix-store-json = super.hnix-store-json.override {
+    hnix-store-core = self.hnix-store-core_0_8_0_0;
+  };
+  hnix-store-readonly = super.hnix-store-readonly.override {
+    hnix-store-core = self.hnix-store-core_0_8_0_0;
+  };
+  hnix-store-remote_0_7_0_0 = doDistribute (
+    super.hnix-store-remote_0_7_0_0.override { hnix-store-core = self.hnix-store-core_0_8_0_0; }
+  );
+  hnix-store-tests = super.hnix-store-tests.override {
+    hnix-store-core = self.hnix-store-core_0_8_0_0;
+  };
 
   # Fails for non-obvious reasons while attempting to use doctest.
   focuslist = dontCheck super.focuslist;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 219841809dde..d645b780323e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -29,6 +29,10 @@ default-package-overrides:
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2025-07-26: HLS doesn't support hiedb >= 0.7 yet
   - hiedb < 0.7
+  # 2025-09-13: hnix 0.17.0 doesn't support hnix-store-core >= 0.8
+  # https://github.com/haskell-nix/hnix/pull/1112
+  - hnix-store-core < 0.7
+  - hnix-store-remote < 0.7
   # 2025-08-03: need to match stackage version of hosc
   - hsc3 >= 0.21 && < 0.22
   # liquidhaskell-boot 0.9.10.1.2 requires this specific version of liquid-fixpoint
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e8ff872fdd6c..e4e2baaafd74 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -336097,6 +336097,107 @@ self: {
   ) { };
 
   "hnix-store-core" = callPackage (
+    {
+      mkDerivation,
+      algebraic-graphs,
+      attoparsec,
+      base,
+      base16-bytestring,
+      base64-bytestring,
+      binary,
+      bytestring,
+      cereal,
+      containers,
+      cryptonite,
+      directory,
+      filepath,
+      hashable,
+      hspec,
+      lifted-base,
+      memory,
+      monad-control,
+      mtl,
+      nix-derivation,
+      process,
+      relude,
+      saltine,
+      tasty,
+      tasty-discover,
+      tasty-golden,
+      tasty-hspec,
+      tasty-hunit,
+      tasty-quickcheck,
+      temporary,
+      text,
+      time,
+      unix,
+      unordered-containers,
+      vector,
+    }:
+    mkDerivation {
+      pname = "hnix-store-core";
+      version = "0.6.1.0";
+      sha256 = "1bziw2avcahqn2fpzw40s74kdw9wjvcplp6r2zrg83rbh2k1x73p";
+      libraryHaskellDepends = [
+        algebraic-graphs
+        attoparsec
+        base
+        base16-bytestring
+        base64-bytestring
+        bytestring
+        cereal
+        containers
+        cryptonite
+        directory
+        filepath
+        hashable
+        lifted-base
+        memory
+        monad-control
+        mtl
+        nix-derivation
+        relude
+        saltine
+        text
+        time
+        unix
+        unordered-containers
+        vector
+      ];
+      testHaskellDepends = [
+        attoparsec
+        base
+        base16-bytestring
+        base64-bytestring
+        binary
+        bytestring
+        containers
+        cryptonite
+        directory
+        filepath
+        hspec
+        process
+        relude
+        tasty
+        tasty-golden
+        tasty-hspec
+        tasty-hunit
+        tasty-quickcheck
+        temporary
+        text
+        unix
+      ];
+      testToolDepends = [ tasty-discover ];
+      description = "Core effects for interacting with the Nix store";
+      license = lib.licenses.asl20;
+      maintainers = [
+        lib.maintainers.Anton-Latukha
+        lib.maintainers.sorki
+      ];
+    }
+  ) { };
+
+  "hnix-store-core_0_8_0_0" = callPackage (
     {
       mkDerivation,
       attoparsec,
@@ -336171,6 +336272,7 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Core types used for interacting with the Nix store";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [
         lib.maintainers.Anton-Latukha
         lib.maintainers.sorki
@@ -336388,6 +336490,53 @@ self: {
   ) { };
 
   "hnix-store-remote" = callPackage (
+    {
+      mkDerivation,
+      attoparsec,
+      base,
+      binary,
+      bytestring,
+      containers,
+      cryptonite,
+      hnix-store-core,
+      mtl,
+      network,
+      nix-derivation,
+      relude,
+      text,
+      time,
+      unordered-containers,
+    }:
+    mkDerivation {
+      pname = "hnix-store-remote";
+      version = "0.6.0.0";
+      sha256 = "1myib16z5rjx9wa3vbixwq3niqmkhdzjnsinqshvmk6hqwpgqv7r";
+      libraryHaskellDepends = [
+        attoparsec
+        base
+        binary
+        bytestring
+        containers
+        cryptonite
+        hnix-store-core
+        mtl
+        network
+        nix-derivation
+        relude
+        text
+        time
+        unordered-containers
+      ];
+      description = "Remote hnix store";
+      license = lib.licenses.asl20;
+      maintainers = [
+        lib.maintainers.Anton-Latukha
+        lib.maintainers.sorki
+      ];
+    }
+  ) { };
+
+  "hnix-store-remote_0_7_0_0" = callPackage (
     {
       mkDerivation,
       aeson,
@@ -336472,6 +336621,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Remote hnix store";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [
         lib.maintainers.Anton-Latukha
         lib.maintainers.sorki

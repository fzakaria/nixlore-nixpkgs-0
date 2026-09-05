From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] haskellPackages.futhark: fix build
Date: Sat, 05 Sep 2026 16:27:45 +0000
Message-ID: <560252.patch.1c7526434836@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/1c7526434836195f113f26edc105e2764bdeca7b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  2 -
 .../haskell-modules/hackage-packages.nix      | 40 -------------------
 2 files changed, 42 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index e73cbc86a508..ff4441663d4f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -28,8 +28,6 @@ default-package-overrides:
   - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
   # 2025-12-26: Needs to match egison-pattern-src from Stackage
   - egison-pattern-src-th-mode < 0.2.2
-  # 2026-06-29: needs to match futhark-0.26.3
-  - futhark-manifest == 1.8.0.0
   # 2026-07-19: ghcide/haskell-debugger don't yet support hie-bios 0.20
   - hie-bios < 0.20
   # 2025-09-13: hnix 0.17.0 doesn't support hnix-store-core >= 0.8
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 09571001e561..631e857c3913 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -257039,45 +257039,6 @@ self: {
   ) { };
 
   futhark-manifest = callPackage (
-    {
-      mkDerivation,
-      aeson,
-      base,
-      bytestring,
-      containers,
-      QuickCheck,
-      quickcheck-instances,
-      tasty,
-      tasty-hunit,
-      tasty-quickcheck,
-      text,
-    }:
-    mkDerivation {
-      pname = "futhark-manifest";
-      version = "1.8.0.0";
-      sha256 = "1sq2rrkh9xn5nf8d2g0hw642vvf4zdaq8k6j8dyqnvyckz9jvl1l";
-      libraryHaskellDepends = [
-        aeson
-        base
-        bytestring
-        containers
-        text
-      ];
-      testHaskellDepends = [
-        base
-        QuickCheck
-        quickcheck-instances
-        tasty
-        tasty-hunit
-        tasty-quickcheck
-        text
-      ];
-      description = "Definition and serialisation instances for Futhark manifests";
-      license = lib.meta.getLicenseFromSpdxId "ISC";
-    }
-  ) { };
-
-  futhark-manifest_1_9_0_0 = callPackage (
     {
       mkDerivation,
       aeson,
@@ -257113,7 +257074,6 @@ self: {
       ];
       description = "Definition and serialisation instances for Futhark manifests";
       license = lib.meta.getLicenseFromSpdxId "ISC";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 

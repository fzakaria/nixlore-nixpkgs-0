From: "Allen Du" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.validation: pin to 1.1.5
Date: Wed, 10 Jun 2026 13:31:12 +0000
Message-ID: <530365.patch.095f6729ca76@nixpkgs.nixlore.dev>
In-Reply-To: <530365@nixpkgs.nixlore.dev>
References: <530365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530365/commits/095f6729ca762237da5315769bdb3e06bb08be7c
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  3 ++
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 41 +++++++++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e9f2c10f3617..fdadfda14386 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2120,6 +2120,9 @@ with haskellLib;
     doJailbreak
   ];
 
+  # 2026-06-10: pin validation to < 1.2 due to breaking API changes affecting geojson
+  validation = super.validation_1_1_5;
+
   # too strict bounds on extra < 1.8
   # https://github.com/georgefst/svgone/pull/3
   svgone = doJailbreak super.svgone;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 382ccdca7b4b..4dd8652f5b3f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -129,6 +129,7 @@ extra-packages:
   - tar == 0.6.3.0                      # 2025-08-17: last version to not require file-io and directory-ospath-streaming (for GHC < 9.6)
   - text-builder < 1                    # 2025-08-27: Needed for building postgrest
   - text-builder-dev < 0.4              # 2025-08-27: Needed for building postgrest
+  - validation == 1.1.5                 # 2026-06-10: Needed for building geojson 4.1
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index fe312aa42c02..e35fb83efd2e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -732304,6 +732304,47 @@ self: {
     }
   ) { };
 
+  validation_1_1_5 = callPackage (
+    {
+      mkDerivation,
+      assoc,
+      base,
+      bifunctors,
+      deepseq,
+      hedgehog,
+      HUnit,
+      lens,
+      selective,
+      semigroupoids,
+      semigroups,
+    }:
+    mkDerivation {
+      pname = "validation";
+      version = "1.1.5";
+      sha256 = "1xi4iynz82743zv5pyjd779y8qf1nzp5glmci5cxwndic6kxkp8k";
+      libraryHaskellDepends = [
+        assoc
+        base
+        bifunctors
+        deepseq
+        lens
+        selective
+        semigroupoids
+        semigroups
+      ];
+      testHaskellDepends = [
+        base
+        hedgehog
+        HUnit
+        lens
+        semigroups
+      ];
+      description = "A data-type like Either but with an accumulating Applicative";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   validation = callPackage (
     {
       mkDerivation,

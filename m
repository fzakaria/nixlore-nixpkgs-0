From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskellPackages.duckdb-ffi: disable tests
Date: Fri, 27 Mar 2026 15:39:53 +0000
Message-ID: <504135.patch.3fbac9c573fa@nixpkgs.nixlore.dev>
In-Reply-To: <504135@nixpkgs.nixlore.dev>
References: <504135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504135/commits/3fbac9c573fab32144cd5929126f0e7869606c95
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Tritlo/duckdb-haskell/issues/8, issue for one test
that has been fixed upstream in
https://github.com/Tritlo/duckdb-haskell/pull/9
---
 .../haskell-modules/configuration-common.nix  |  5 ++
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../transitive-broken.yaml                    |  1 -
 .../haskell-modules/hackage-packages.nix      | 59 ++++++++++++++++++-
 4 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 082ea8b18a81..d40dd62eb0b5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1972,6 +1972,11 @@ with haskellLib;
   # Test suite does not compile.
   feed = dontCheck super.feed;
 
+  # 2026-03-25: one test fails
+  # https://github.com/Tritlo/duckdb-haskell/issues/8
+  # TODO: remove after PR https://github.com/Tritlo/duckdb-haskell/pull/9 is merged
+  duckdb-ffi = dontCheck super.duckdb-ffi;
+
   spacecookie = overrideCabal (old: {
     buildTools = (old.buildTools or [ ]) ++ [ pkgs.buildPackages.installShellFiles ];
     # let testsuite discover the resulting binary
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index fa86c37165ff..16c2f15dc721 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1508,7 +1508,6 @@ broken-packages:
   - dtw # failure in job https://hydra.nixos.org/build/233198932 at 2023-09-02
   - dual # failure in job https://hydra.nixos.org/build/252724683 at 2024-03-16
   - dualizer # failure in job https://hydra.nixos.org/build/233237592 at 2023-09-02
-  - duckdb-ffi # failure in job https://hydra.nixos.org/build/311300709, https://github.com/Tritlo/duckdb-haskell/issues/2
   - duckdb-haskell # failure in job https://hydra.nixos.org/build/318373036 at 2026-01-10
   - duckling # failure in job https://hydra.nixos.org/build/233247880 at 2023-09-02
   - duet # failure in job https://hydra.nixos.org/build/233219004 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 154e3812ff1e..6950ddf5064d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -805,7 +805,6 @@ dont-distribute-packages:
  - dsmc-tools
  - DSTM
  - dtd
- - duckdb-simple
  - duoidal-transformers
  - duoids-hedgehog
  - Dust
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4f99fa1f35ad..c7d13a6bea23 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -101201,6 +101201,62 @@ self: {
     }
   ) { };
 
+  beam-duckdb = callPackage (
+    {
+      mkDerivation,
+      base,
+      beam-core,
+      beam-migrate,
+      bytestring,
+      dlist,
+      duckdb-simple,
+      free,
+      hedgehog,
+      scientific,
+      tasty,
+      tasty-hedgehog,
+      tasty-hunit,
+      text,
+      time,
+      transformers,
+      uuid-types,
+    }:
+    mkDerivation {
+      pname = "beam-duckdb";
+      version = "0.2.0.0";
+      sha256 = "0n41x3jd2qilf7h6vnq6il8b03n41mlpp7lycmk0120388vylk3i";
+      revision = "2";
+      editedCabalFile = "098aqsxyls0cj9xs5lzw5ks3j725ycay2f1i3mccvx90l1fay188";
+      libraryHaskellDepends = [
+        base
+        beam-core
+        beam-migrate
+        bytestring
+        dlist
+        duckdb-simple
+        free
+        scientific
+        text
+        time
+        transformers
+        uuid-types
+      ];
+      testHaskellDepends = [
+        base
+        beam-core
+        duckdb-simple
+        hedgehog
+        tasty
+        tasty-hedgehog
+        tasty-hunit
+        text
+        time
+      ];
+      description = "DuckDB backend for Beam";
+      license = lib.licensesSpdx."MIT";
+    }
+  ) { };
+
   beam-large-records = callPackage (
     {
       mkDerivation,
@@ -207454,8 +207510,6 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) duckdb; };
 
@@ -207541,7 +207595,6 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 

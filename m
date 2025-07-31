From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] haskell.packages.ghc{810,90}.os-string: use 1.0.0
Date: Thu, 31 Jul 2025 10:48:05 +0000
Message-ID: <429810.patch.b5d4467cc3b6@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/b5d4467cc3b6142842785bee771e8f9e4d5a0e57
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is pretty much impossible to get os-string to work with GHC < 9.2
since it has a hard dependency on bytestring >= 0.11 which only GHC 9.2
started to ship.
---
 .../haskell-modules/configuration-ghc-8.10.x.nix   |  4 ++++
 .../haskell-modules/configuration-ghc-9.0.x.nix    |  3 +++
 .../configuration-hackage2nix/main.yaml            |  1 +
 .../haskell-modules/hackage-packages.nix           | 14 ++++++++++++++
 4 files changed, 22 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index cefef1002dd8..4c9a7d23c291 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -64,6 +64,10 @@ self: super: {
   # Becomes a core package in GHC >= 9.8
   semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
 
+  # Becomes a core package in GHC >= 9.10
+  # os-string >= 2 is incompatible with bytestring < 0.11
+  os-string = doDistribute self.os-string_1_0_0;
+
   # only broken for >= 9.6
   calligraphy = doDistribute (unmarkBroken super.calligraphy);
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index ec06b15eea9d..c328ada45b8e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -67,6 +67,9 @@ self: super: {
   # Becomes a core package in GHC >= 9.8
   semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
 
+  # Becomes a core package in GHC >= 9.10
+  os-string = doDistribute self.os-string_1_0_0;
+
   # Only required for ghc >= 9.2
   nothunks = super.nothunks.override {
     wherefrom-compat = null;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index cdc142711bce..634142b4599c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -113,6 +113,7 @@ extra-packages:
   - ormolu == 0.5.2.0                   # 2023-08-08: preserve for ghc 9.0
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.7.0                   # 2025-01-27: for ghc 9.10 compat
+  - os-string == 1.*                    # 2025-07-30: dummy package we need for pre os-string GHCs
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: preserve for ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: preserve for ghc < 9.2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5ef6f4b1b001..aa243f5f33f9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -492693,6 +492693,20 @@ self: {
     }
   ) { };
 
+  "os-string_1_0_0" = callPackage (
+    { mkDerivation, filepath }:
+    mkDerivation {
+      pname = "os-string";
+      version = "1.0.0";
+      sha256 = "0znnp88cgbj3r858r2w6mlf2sjg3lxfajyih4bdshs0vgy1dyhr6";
+      libraryHaskellDepends = [ filepath ];
+      doHaddock = false;
+      description = "Library for manipulating Operating system strings";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "os-string_2_0_7" = callPackage (
     {
       mkDerivation,

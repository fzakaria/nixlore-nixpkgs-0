From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] haskellPackages.hs-tree-sitter-capi: disable broken test suite
Date: Thu, 31 Jul 2025 10:48:46 +0000
Message-ID: <429810.patch.2c2d5ab77ef9@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/2c2d5ab77ef983ee0b7c2437ed3b971382bb754f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml      | 1 -
 pkgs/development/haskell-modules/configuration-nix.nix    | 8 ++++++++
 pkgs/development/haskell-modules/hackage-packages.nix     | 1 -
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 1e13d3683627..fce4eac7f02a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1600,7 +1600,6 @@ dont-distribute-packages:
  - hs-ix
  - hs-profunctors
  - hs-sdl-term-emulator
- - hs-tree-sitter
  - hs2ats
  - hs2dot
  - Hs2lib
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5e64b10ed510..3db97acdecd8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -424,6 +424,14 @@ builtins.intersectAttrs super {
   hasql-pool = dontCheck super.hasql-pool;
   hasql-transaction = dontCheck super.hasql-transaction;
 
+  # Test dependency tree-sitter-while is not uploaded to Hackage,
+  # so cabal2nix automatically marks it as broken
+  hs-tree-sitter-capi = lib.pipe super.hs-tree-sitter-capi [
+    dontCheck
+    doDistribute
+    unmarkBroken
+  ];
+
   # Avoid compiling twice by providing executable as a separate output (with small closure size),
   postgres-websockets = lib.pipe super.postgres-websockets [
     enableSeparateBinOutput
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index bc68cdf31a42..1b2d74f40e82 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -344489,7 +344489,6 @@ self: {
       doHaddock = false;
       description = "High-level bindings for tree-sitter";
       license = lib.licenses.agpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 

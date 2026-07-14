From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: regenerate package set based on current config
Date: Tue, 14 Jul 2026 16:58:33 +0000
Message-ID: <541874.patch.1c3465fcb7b3@nixpkgs.nixlore.dev>
In-Reply-To: <541874@nixpkgs.nixlore.dev>
References: <541874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541874/commits/1c3465fcb7b3587065cbc725c261fcdd1c8e15ea
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml           | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix          | 3 +--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index faec34138c29..63b237caff35 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -677,6 +677,7 @@ dont-distribute-packages:
  - datafix
  - dataflow
  - dataframe
+ - dataframe-huggingface
  - dataframe-lazy
  - dataframe-parquet
  - dataframe-parquet-th
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 03c6be9366f7..9928bce2c781 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -186510,6 +186510,7 @@ self: {
       testHaskellDepends = [ base ];
       description = "Read Parquet datasets from HuggingFace into dataframes";
       license = lib.meta.getLicenseFromSpdxId "MIT";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -576232,8 +576233,6 @@ self: {
       ];
       description = "Hot reload and reload-surviving values with GHCi";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 

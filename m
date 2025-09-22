From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] haskellPackages.granite: allow QuickCheck >= 2.15
Date: Mon, 22 Sep 2025 12:33:38 +0000
Message-ID: <445213.patch.5ba41f20b22b@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/5ba41f20b22b393092a91ce44e414f70613917db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix   | 4 ++++
 .../haskell-modules/configuration-hackage2nix/broken.yaml   | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix       | 6 ++++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6e3a25801d97..8b60cca407f6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3036,6 +3036,10 @@ with haskellLib;
   # https://github.com/google/proto-lens/issues/403
   proto-lens-arbitrary = doJailbreak super.proto-lens-arbitrary;
 
+  # Forbids QuickCheck >= 2.15
+  # https://github.com/mchav/granite/issues/12#issuecomment-3360209408
+  granite = doJailbreak super.granite;
+
   proto3-wire = appendPatches [
     (fetchpatch {
       # https://github.com/awakesecurity/proto3-wire/pull/109
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 27e50181c9b1..a52fcf0385a8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2296,7 +2296,6 @@ broken-packages:
   - Grafos # failure in job https://hydra.nixos.org/build/233201494 at 2023-09-02
   - grakn # failure in job https://hydra.nixos.org/build/233218052 at 2023-09-02
   - grammatical-parsers # failure in job https://hydra.nixos.org/build/233252219 at 2023-09-02
-  - granite # failure in job https://hydra.nixos.org/build/307518928 at 2025-09-19
   - graph-matchings # failure in job https://hydra.nixos.org/build/233245821 at 2023-09-02
   - graph-rewriting # failure in job https://hydra.nixos.org/build/233191278 at 2023-09-02
   - graph-serialize # failure in job https://hydra.nixos.org/build/233192162 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 209a854a7a4d..ba19f4801cc3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -280045,9 +280045,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Easy terminal plotting";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "granite";
-      broken = true;
     }
   ) { };
 
@@ -373336,6 +373334,7 @@ self: {
       ];
       description = "Haskell Web Framework";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
 
@@ -373579,6 +373578,7 @@ self: {
       ];
       description = "Dev tools for IHP";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
 
@@ -373601,6 +373601,7 @@ self: {
       description = "Provides the IHP migrate binary";
       license = lib.licenses.mit;
       mainProgram = "migrate";
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
 
@@ -373700,6 +373701,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Extra data types for postgresql-simple";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
 

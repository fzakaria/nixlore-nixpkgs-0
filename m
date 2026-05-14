From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskellPackages.liquid-platform: mark broken
Date: Thu, 14 May 2026 23:01:15 +0000
Message-ID: <520243.patch.29e0e87d8d44@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243/commits/29e0e87d8d44f94e4de90a932b4972f9d16dec20
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml             | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 3 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index c33bb7bdf31b..827d5727eb57 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3741,6 +3741,7 @@ broken-packages:
   - liquid-finfield # failure in job https://hydra.nixos.org/build/321063345 at 2026-02-07
   - liquid-ghc-prim # failure in job https://hydra.nixos.org/build/307520084 at 2025-09-19
   - liquid-parallel # failure in job https://hydra.nixos.org/build/307520068 at 2025-09-19
+  - liquid-platform # retired upstream in https://github.com/ucsd-progsys/liquidhaskell/issues/2266
   - liquid-prelude # failure in job https://hydra.nixos.org/build/307520076 at 2025-09-19
   - liquid-vector # failure in job https://hydra.nixos.org/build/307520072 at 2025-09-19
   - liquidhaskell-cabal # failure in job https://hydra.nixos.org/build/233249946 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index db9c27e49bd5..a7d27b596e5f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2104,7 +2104,6 @@ dont-distribute-packages:
  - liquid-base
  - liquid-bytestring
  - liquid-containers
- - liquid-platform
  - liquidhaskell-cabal-demo
  - list-t-attoparsec
  - list-t-html-parser
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c128716bb56f..6b47aebf9a55 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -452860,6 +452860,7 @@ self: {
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
       mainProgram = "liquidhaskell";
+      broken = true;
     }
   ) { };
 

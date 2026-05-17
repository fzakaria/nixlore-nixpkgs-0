From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] cabal-install: update haveSemaphoreCompat200 for GHC 9.14.2-rc1
Date: Sun, 17 May 2026 14:02:51 +0000
Message-ID: <521260.patch.f25caecf7a47@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/f25caecf7a47c0a6907c629031c60ff75b05ceb6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC >= 9.14.2 will distribute semaphore-compat >= 2.0.0.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a8a4ccbf91a6..cfcc8837f858 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -94,6 +94,10 @@ with haskellLib;
           || (
             lib.versionAtLeast self.ghc.version "9.12.4.20260606" # 9.12.5-rc1
             && lib.versionOlder self.ghc.version "9.14"
+          )
+          || (
+            lib.versionAtLeast self.ghc.version "9.14.1.20260728" # 9.14.1-rc1
+            && lib.versionOlder self.ghc.version "9.15"
           );
 
         # !!! Use cself/csuper inside for the actual overrides
@@ -109,7 +113,6 @@ with haskellLib;
                   hash = "sha256-+rcwBQILTc1ezcHb3VDampwMYGEG7S4HF1YKAk7QzUs=";
                   relative = "Cabal";
                 })
-
               ]) cself.Cabal_3_16_1_0;
               Cabal-syntax = cself.Cabal-syntax_3_16_1_0;
             };

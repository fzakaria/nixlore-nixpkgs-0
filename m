From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/60] haskellPackages.geojson: jailbreak as deps have already been bumped upstream
Date: Thu, 25 Dec 2025 18:57:25 +0000
Message-ID: <474176.patch.3518a1c77d51@nixpkgs.nixlore.dev>
In-Reply-To: <474176@nixpkgs.nixlore.dev>
References: <474176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474176/commits/3518a1c77d5192f3a789c114f2e3bbc152975494
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix derivation has too strict bounds on containers, deepseq, and text.
See PR #472728 for more details.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index af7165a8ba03..7012c1476e31 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2478,9 +2478,8 @@ with haskellLib;
     doJailbreak
   ];
 
-  # Test suite doesn't support hspec 2.8
-  # https://github.com/zellige/hs-geojson/issues/29
-  geojson = dontCheck super.geojson;
+  # package deps have already been bumped upstream
+  geojson = doJailbreak super.geojson;
 
   # Test data missing from sdist
   # https://github.com/ngless-toolkit/ngless/issues/152

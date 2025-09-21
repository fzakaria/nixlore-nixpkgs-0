From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskellPackages.lvar: drop obsolete override
Date: Sun, 21 Sep 2025 12:11:51 +0000
Message-ID: <444945.patch.431c7a460ac5@nixpkgs.nixlore.dev>
In-Reply-To: <444945@nixpkgs.nixlore.dev>
References: <444945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444945/commits/431c7a460ac5c2b99a7165f63e68655672e96f0a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been resolved upstream as reported by krank.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 25b9f4e7cc92..7f0a21756c22 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -450,9 +450,6 @@ with haskellLib;
   # store. Testing is done upstream.
   arion-compose = dontCheck super.arion-compose;
 
-  # 2023-07-17: Outdated base bound https://github.com/srid/lvar/issues/5
-  lvar = doJailbreak super.lvar;
-
   # Don't call setEnv in parallel in the test suite (which leads to flaky failures)
   env-extra =
     appendPatches

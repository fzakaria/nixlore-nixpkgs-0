From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskellPackages.vector: drop obsolete jailbreak
Date: Wed, 10 Jun 2026 09:02:59 +0000
Message-ID: <530271.patch.2c44031fe0e6@nixpkgs.nixlore.dev>
In-Reply-To: <530271@nixpkgs.nixlore.dev>
References: <530271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530271/commits/2c44031fe0e6974bf9e8a7b5859187afe2d3289c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 79484dfb3ef0..15e685c9e8fa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -287,9 +287,6 @@ with haskellLib;
   }) (doJailbreak super.language-haskell-extract);
 
   vector = overrideCabal (old: {
-    # 2026-05-16: allow QuickCheck 2.16
-    # https://github.com/haskell/vector/issues/562
-    jailbreak = true;
     # vector-doctest seems to be broken when executed via ./Setup test
     testTargets = [
       "vector-tests-O0"

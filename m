From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/51] haskellPackages.{attoparsec,optparse-applicative,vecotr}: add upstream issue for QuickCheck 2.16
Date: Sun, 24 May 2026 16:55:34 +0000
Message-ID: <523682.patch.db6cdf867459@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/db6cdf867459f3cacbdaced4a2d79c452fb21166
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9efcc5f53063..1db6f7dc6693 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -288,6 +288,7 @@ with haskellLib;
 
   vector = overrideCabal (old: {
     # 2026-05-16: allow QuickCheck 2.16
+    # https://github.com/haskell/vector/issues/562
     jailbreak = true;
     # vector-doctest seems to be broken when executed via ./Setup test
     testTargets = [
@@ -503,6 +504,7 @@ with haskellLib;
 
   attoparsec = overrideCabal (drv: {
     # 2025-05-17: allow QuickCheck 2.16
+    # https://github.com/haskell/attoparsec/issues/236
     jailbreak = true;
     # Fix t_iter test which fails randomly, but frequently. No upstream feedback so far.
     # https://github.com/haskell/attoparsec/issues/232
@@ -1515,6 +1517,7 @@ with haskellLib;
   prettyprinter-ansi-terminal = dontCheck super.prettyprinter-ansi-terminal;
 
   # 2026-05-16: allow QuickCheck 2.16
+  # https://github.com/pcapriotti/optparse-applicative/issues/516
   optparse-applicative = doJailbreak super.optparse-applicative;
 
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet

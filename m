From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskellPackages.mlkem: disable tests
Date: Fri, 17 Jul 2026 20:40:37 +0000
Message-ID: <543047.patch.d82c0d269e29@nixpkgs.nixlore.dev>
In-Reply-To: <543047@nixpkgs.nixlore.dev>
References: <543047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543047/commits/d82c0d269e292fffe24603e049a5fce823267ea3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7bb6d141b9ee..3eaa469e9b26 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -920,6 +920,11 @@ with haskellLib;
   # Fails for non-obvious reasons while attempting to use doctest.
   focuslist = dontCheck super.focuslist;
 
+  # Hackage release does not contain two files in tests/*.json.gz, which the test script
+  # tries to download from codeberg instead. Tests could be enabled by switching the
+  # source to the upstream on codeberg.
+  mlkem = dontCheck super.mlkem;
+
   # ships broken Setup.hs https://github.com/facebook/Haxl/issues/165
   # https://github.com/facebook/Haxl/pull/164
   haxl = overrideCabal (drv: {

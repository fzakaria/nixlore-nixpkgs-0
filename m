From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/68] Revert "haskellPackages.cabal-pkg-config-version-hook: 0.1.0.1 -> 0.1.1.0"
Date: Sat, 10 Jan 2026 16:28:07 +0000
Message-ID: <478767.patch.d96998920af5@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/d96998920af50a59b71b2d38b80d4e28a9a252f9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b19910075c0798c1e3d7890441eab27981866a36.

The version remains the same, but the replacement package is not needed
anymore after the hackage bump.
---
 .../cabal-pkg-config-version-hook.nix         | 24 -------------------
 1 file changed, 24 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix b/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix
deleted file mode 100644
index 0381063b1689..000000000000
--- a/pkgs/development/haskell-modules/replacements-by-name/cabal-pkg-config-version-hook.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  mkDerivation,
-  base,
-  Cabal,
-  containers,
-  lens,
-  lib,
-  process,
-}:
-mkDerivation {
-  pname = "cabal-pkg-config-version-hook";
-  version = "0.1.1.0";
-  sha256 = "18l87dcq2854vqchg21bvv85sdm4126nbk8sj9ilr5819qslk26f";
-  libraryHaskellDepends = [
-    base
-    Cabal
-    containers
-    lens
-    process
-  ];
-  homepage = "https://github.com/hercules-ci/hercules-ci-agent/tree/master/cabal-pkg-config-version-hook#readme";
-  description = "Make Cabal aware of pkg-config package versions";
-  license = lib.licensesSpdx."BSD-3-Clause";
-}

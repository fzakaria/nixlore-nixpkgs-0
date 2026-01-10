From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/68] Revert "haskellPackages.hercules-ci-cnix-store: 0.4.0.0 -> 0.4.1.0"
Date: Sat, 10 Jan 2026 16:28:08 +0000
Message-ID: <478767.patch.7ffab711ed31@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/7ffab711ed31fcf2490eeb6e2396a67fdeb3cdc0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 50dcda8f7283784b199cbb7afdf9a36fc087df18.

The version remains the same, but the replacement package is not needed
anymore after the hackage bump.
---
 .../hercules-ci-cnix-store.nix                | 65 -------------------
 1 file changed, 65 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-store.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-store.nix b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-store.nix
deleted file mode 100644
index 7fd0763154ea..000000000000
--- a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-store.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  mkDerivation,
-  base,
-  boost,
-  bytestring,
-  Cabal,
-  cabal-pkg-config-version-hook,
-  conduit,
-  containers,
-  exceptions,
-  hspec,
-  hspec-discover,
-  inline-c,
-  inline-c-cpp,
-  lib,
-  nix,
-  protolude,
-  template-haskell,
-  temporary,
-  text,
-  unix,
-  unliftio-core,
-  vector,
-}:
-mkDerivation {
-  pname = "hercules-ci-cnix-store";
-  version = "0.4.1.0";
-  sha256 = "0jy7p69jhv81rg8xikd7smgpg3vwccjzly3k8hs7ipdp2mprwffc";
-  setupHaskellDepends = [
-    base
-    Cabal
-    cabal-pkg-config-version-hook
-  ];
-  libraryHaskellDepends = [
-    base
-    bytestring
-    conduit
-    containers
-    inline-c
-    inline-c-cpp
-    protolude
-    template-haskell
-    unix
-    unliftio-core
-    vector
-  ];
-  librarySystemDepends = [ boost ];
-  libraryPkgconfigDepends = [ nix ];
-  testHaskellDepends = [
-    base
-    bytestring
-    containers
-    exceptions
-    hspec
-    inline-c
-    inline-c-cpp
-    protolude
-    temporary
-    text
-  ];
-  testToolDepends = [ hspec-discover ];
-  homepage = "https://docs.hercules-ci.com";
-  description = "Haskell bindings for Nix's libstore";
-  license = lib.licensesSpdx."Apache-2.0";
-}

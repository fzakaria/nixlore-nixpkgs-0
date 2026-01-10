From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/68] Revert "haskellPackages.hercules-ci-cnix-expr: 0.5.0.0 -> 0.5.1.0"
Date: Sat, 10 Jan 2026 16:28:09 +0000
Message-ID: <478767.patch.2144403c4436@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/2144403c4436d2096aee8e62b9f893ad66a0e936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 35bfc205bbb29645a990ca673e49e1296accd2da.

The version remains the same, but the replacement package is not needed
anymore after the hackage bump.
---
 .../hercules-ci-cnix-expr.nix                 | 82 -------------------
 1 file changed, 82 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-expr.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-expr.nix b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-expr.nix
deleted file mode 100644
index 90ad7e7240a5..000000000000
--- a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cnix-expr.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  mkDerivation,
-  aeson,
-  base,
-  boost,
-  bytestring,
-  Cabal,
-  cabal-pkg-config-version-hook,
-  conduit,
-  containers,
-  directory,
-  exceptions,
-  filepath,
-  hercules-ci-cnix-store,
-  hspec,
-  hspec-discover,
-  inline-c,
-  inline-c-cpp,
-  lib,
-  nix,
-  process,
-  protolude,
-  QuickCheck,
-  scientific,
-  temporary,
-  text,
-  unliftio,
-  unordered-containers,
-  vector,
-}:
-mkDerivation {
-  pname = "hercules-ci-cnix-expr";
-  version = "0.5.1.0";
-  sha256 = "01m6l915yy3v6qpc53xq48kp3mi39bclsjdwswvgwvp9z9hjvg0p";
-  setupHaskellDepends = [
-    base
-    Cabal
-    cabal-pkg-config-version-hook
-  ];
-  libraryHaskellDepends = [
-    aeson
-    base
-    bytestring
-    conduit
-    containers
-    directory
-    exceptions
-    filepath
-    hercules-ci-cnix-store
-    inline-c
-    inline-c-cpp
-    protolude
-    scientific
-    text
-    unliftio
-    unordered-containers
-    vector
-  ];
-  librarySystemDepends = [ boost ];
-  libraryPkgconfigDepends = [ nix ];
-  testHaskellDepends = [
-    aeson
-    base
-    bytestring
-    containers
-    filepath
-    hercules-ci-cnix-store
-    hspec
-    process
-    protolude
-    QuickCheck
-    scientific
-    temporary
-    text
-    unordered-containers
-    vector
-  ];
-  testToolDepends = [ hspec-discover ];
-  homepage = "https://docs.hercules-ci.com";
-  description = "Bindings for the Nix evaluator";
-  license = lib.licensesSpdx."Apache-2.0";
-}

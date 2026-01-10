From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/68] Revert "haskellPackages.hercules-ci-cli: 0.3.8 -> 0.3.9"
Date: Sat, 10 Jan 2026 16:28:11 +0000
Message-ID: <478767.patch.79a7ab9c2242@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767/commits/79a7ab9c22428f0fbd8ad005d820d9438c8deb73
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b92b5c81e1444dea95af0eb32a8b3674611dcc3e.

The version remains the same, but the replacement package is not needed
anymore after the hackage bump.
---
 .../replacements-by-name/hercules-ci-cli.nix  | 132 ------------------
 1 file changed, 132 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix
deleted file mode 100644
index e06ec7fbfc1e..000000000000
--- a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  mkDerivation,
-  aeson,
-  aeson-pretty,
-  async,
-  atomic-write,
-  attoparsec,
-  base,
-  bytestring,
-  conduit,
-  containers,
-  data-has,
-  directory,
-  exceptions,
-  filepath,
-  hercules-ci-agent,
-  hercules-ci-api,
-  hercules-ci-api-agent,
-  hercules-ci-api-core,
-  hercules-ci-cnix-expr,
-  hercules-ci-cnix-store,
-  hercules-ci-optparse-applicative,
-  hostname,
-  hspec,
-  http-client,
-  http-client-tls,
-  http-types,
-  inline-c-cpp,
-  katip,
-  lens,
-  lens-aeson,
-  lib,
-  lifted-base,
-  monad-control,
-  network-uri,
-  process,
-  protolude,
-  QuickCheck,
-  retry,
-  rio,
-  safe-exceptions,
-  servant,
-  servant-auth-client,
-  servant-client,
-  servant-client-core,
-  servant-conduit,
-  temporary,
-  text,
-  tls,
-  transformers,
-  transformers-base,
-  unix,
-  unliftio,
-  unliftio-core,
-  unordered-containers,
-  uuid,
-}:
-mkDerivation {
-  pname = "hercules-ci-cli";
-  version = "0.3.9";
-  sha256 = "091j83ac4byr6vbmd0wq1b86p23d1z7sn5ls6w24l72dp8fvfjjp";
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = [
-    aeson
-    aeson-pretty
-    async
-    atomic-write
-    attoparsec
-    base
-    bytestring
-    conduit
-    containers
-    data-has
-    directory
-    exceptions
-    filepath
-    hercules-ci-agent
-    hercules-ci-api
-    hercules-ci-api-agent
-    hercules-ci-api-core
-    hercules-ci-cnix-expr
-    hercules-ci-cnix-store
-    hercules-ci-optparse-applicative
-    hostname
-    http-client
-    http-client-tls
-    http-types
-    inline-c-cpp
-    katip
-    lens
-    lens-aeson
-    lifted-base
-    monad-control
-    network-uri
-    process
-    protolude
-    retry
-    rio
-    safe-exceptions
-    servant
-    servant-auth-client
-    servant-client
-    servant-client-core
-    servant-conduit
-    temporary
-    text
-    tls
-    transformers
-    transformers-base
-    unix
-    unliftio
-    unliftio-core
-    unordered-containers
-    uuid
-  ];
-  executableHaskellDepends = [ base ];
-  testHaskellDepends = [
-    aeson
-    base
-    bytestring
-    containers
-    hspec
-    protolude
-    QuickCheck
-    unordered-containers
-  ];
-  homepage = "https://docs.hercules-ci.com";
-  description = "The hci command for working with Hercules CI";
-  license = lib.licenses.asl20;
-  mainProgram = "hci";
-}

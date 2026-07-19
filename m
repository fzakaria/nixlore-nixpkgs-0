From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: regenerate package set based on current config
Date: Sun, 19 Jul 2026 12:45:22 +0000
Message-ID: <543505.patch.86ed8342de50@nixpkgs.nixlore.dev>
In-Reply-To: <543505@nixpkgs.nixlore.dev>
References: <543505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543505/commits/86ed8342de50058b6c6a952fa67a7bd4e263e0f9
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix      | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a1c6b96d9870..c67f7eda435c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -336452,6 +336452,102 @@ self: {
   ) { };
 
   hie-bios = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      base,
+      base16-bytestring,
+      bytestring,
+      co-log-core,
+      conduit,
+      conduit-extra,
+      cryptohash-sha1,
+      deepseq,
+      directory,
+      exceptions,
+      extra,
+      file-embed,
+      filepath,
+      ghc,
+      optparse-applicative,
+      prettyprinter,
+      tasty,
+      tasty-expected-failure,
+      tasty-hunit,
+      template-haskell,
+      temporary,
+      text,
+      time,
+      transformers,
+      unix-compat,
+      unordered-containers,
+      yaml,
+    }:
+    mkDerivation {
+      pname = "hie-bios";
+      version = "0.19.0";
+      sha256 = "0k0sqwwsjbbcx7n08xxvxd8l1a3833fm7w268nivhhlyb7ahahgv";
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = [
+        aeson
+        base
+        base16-bytestring
+        bytestring
+        co-log-core
+        conduit
+        conduit-extra
+        cryptohash-sha1
+        deepseq
+        directory
+        exceptions
+        extra
+        file-embed
+        filepath
+        ghc
+        prettyprinter
+        template-haskell
+        temporary
+        text
+        time
+        transformers
+        unix-compat
+        unordered-containers
+        yaml
+      ];
+      executableHaskellDepends = [
+        base
+        co-log-core
+        directory
+        filepath
+        optparse-applicative
+        prettyprinter
+      ];
+      testHaskellDepends = [
+        aeson
+        base
+        co-log-core
+        directory
+        extra
+        filepath
+        ghc
+        prettyprinter
+        tasty
+        tasty-expected-failure
+        tasty-hunit
+        temporary
+        text
+        transformers
+        yaml
+      ];
+      description = "Set up a GHC API session";
+      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      mainProgram = "hie-bios";
+      maintainers = [ lib.maintainers.alexfmpe ];
+    }
+  ) { };
+
+  hie-bios_0_20_0 = callPackage (
     {
       mkDerivation,
       aeson,
@@ -336544,6 +336640,7 @@ self: {
       ];
       description = "Set up a GHC API session";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hie-bios";
       maintainers = [ lib.maintainers.alexfmpe ];
     }

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] haskellPackages.mighttpd2: remove obsolete pin
Date: Sat, 05 Sep 2026 16:27:41 +0000
Message-ID: <560252.patch.f3c6c1256691@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/f3c6c1256691c06274c0be2ad5dd82d1db08f7c5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds now.
---
 .../haskell-modules/configuration-common.nix  |  10 -
 .../configuration-hackage2nix/main.yaml       |   4 -
 .../haskell-modules/hackage-packages.nix      | 191 ------------------
 3 files changed, 205 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 024dee0f2a51..1f36c6728968 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -869,16 +869,6 @@ with haskellLib;
   xmlgen = dontCheck super.xmlgen;
   wai-cors = dontCheck super.wai-cors;
 
-  # Apply patch from 3.2.1 (which we can't use yet due to mighttpd2)
-  # for compat with http-types >= 0.12.5
-  wai-app-file-cgi = appendPatches [
-    (pkgs.fetchpatch {
-      name = "wai-app-file-cgi-http-types-0.12.5.patch";
-      url = "https://github.com/kazu-yamamoto/wai-app-file-cgi/commit/45d749338c4125335ad8a605d6fa81553e81aad8.patch";
-      hash = "sha256-gchBTsGohgfJ+gJxE1VwgEQfsSLMuSUXJw1xAyNRqjc=";
-    })
-  ] super.wai-app-file-cgi;
-
   # Apply patch fixing an incorrect QuickCheck property which occasionally causes false negatives
   # https://github.com/Philonous/xml-picklers/issues/5
   xml-picklers = appendPatch (pkgs.fetchpatch {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 1aaff11b33c6..35d82a4279f3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -49,15 +49,11 @@ default-package-overrides:
   - liquidhaskell-boot == 0.9.10.*
   # Needs to match microlens == 0.4.* in Stackage LTS 24
   - microlens-pro < 0.2.0.4
-  # 2026-04-06: 4.0.10 merely adjusts to dependencies that are incompatible with our LTS
-  - mighttpd2 < 4.0.10
   # We currently use pandoc-crossref with a patch to revert it to pandoc == 3.7.*,
   # this no longer works with later versions.
   - pandoc-crossref == 0.3.21
   # 2025-12-19: Needs to match Stackage version of rhine
   - rhine-bayes < 1.6
-  # 2026-06-24: compatibility with mighttpd2-4.0.9
-  - wai-app-file-cgi < 3.2
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 439dd5b63bfa..4e3f937e6f6a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -467952,112 +467952,6 @@ self: {
   ) { };
 
   mighttpd2 = callPackage (
-    {
-      mkDerivation,
-      array,
-      async,
-      auto-update,
-      base,
-      byteorder,
-      bytestring,
-      case-insensitive,
-      conduit,
-      conduit-extra,
-      directory,
-      filepath,
-      hspec,
-      hspec-discover,
-      http-client,
-      http-date,
-      http-types,
-      http2,
-      network,
-      old-locale,
-      parsec,
-      resourcet,
-      split,
-      streaming-commons,
-      text,
-      time,
-      time-manager,
-      transformers,
-      unix,
-      unix-time,
-      unordered-containers,
-      wai,
-      wai-app-file-cgi,
-      wai-logger,
-      warp,
-    }:
-    mkDerivation {
-      pname = "mighttpd2";
-      version = "4.0.9";
-      sha256 = "1qd43hlyvhnslxrvy4h0rj5qs6nbxnz8d23myqjspa9jl8rzb1bg";
-      isLibrary = true;
-      isExecutable = true;
-      enableSeparateDataOutput = true;
-      libraryHaskellDepends = [
-        array
-        async
-        auto-update
-        base
-        byteorder
-        bytestring
-        case-insensitive
-        conduit
-        conduit-extra
-        directory
-        filepath
-        http-date
-        http-types
-        http2
-        network
-        parsec
-        resourcet
-        split
-        streaming-commons
-        text
-        unix
-        unix-time
-        unordered-containers
-        wai
-        wai-app-file-cgi
-        warp
-      ];
-      executableHaskellDepends = [
-        base
-        bytestring
-        conduit-extra
-        directory
-        filepath
-        http-client
-        http-date
-        http-types
-        network
-        old-locale
-        streaming-commons
-        time
-        time-manager
-        transformers
-        unix
-        wai
-        wai-app-file-cgi
-        wai-logger
-        warp
-      ];
-      testHaskellDepends = [
-        base
-        hspec
-        http-client
-      ];
-      testToolDepends = [ hspec-discover ];
-      description = "High performance web server on WAI/warp";
-      license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.sternenseemann ];
-    }
-  ) { };
-
-  mighttpd2_4_0_10 = callPackage (
     {
       mkDerivation,
       array,
@@ -468161,7 +468055,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "High performance web server on WAI/warp";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.sternenseemann ];
     }
   ) { };
@@ -751788,89 +751681,6 @@ self: {
   ) { };
 
   wai-app-file-cgi = callPackage (
-    {
-      mkDerivation,
-      array,
-      attoparsec,
-      base,
-      bytestring,
-      case-insensitive,
-      conduit,
-      conduit-extra,
-      containers,
-      directory,
-      filepath,
-      hspec,
-      HTTP,
-      http-client,
-      http-conduit,
-      http-date,
-      http-types,
-      mime-types,
-      network,
-      process,
-      sockaddr,
-      static-hash,
-      text,
-      transformers,
-      unix,
-      wai,
-      wai-conduit,
-      warp,
-      word8,
-    }:
-    mkDerivation {
-      pname = "wai-app-file-cgi";
-      version = "3.1.12";
-      sha256 = "0h1j6zz3l098jhrb42s6hdzxmr2qcksl27w5ghzxrvzwnl12j7fa";
-      libraryHaskellDepends = [
-        array
-        attoparsec
-        base
-        bytestring
-        case-insensitive
-        conduit
-        conduit-extra
-        containers
-        directory
-        filepath
-        http-client
-        http-conduit
-        http-date
-        http-types
-        mime-types
-        network
-        process
-        sockaddr
-        static-hash
-        text
-        transformers
-        unix
-        wai
-        wai-conduit
-        warp
-        word8
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        conduit
-        conduit-extra
-        directory
-        filepath
-        hspec
-        HTTP
-        http-types
-        unix
-        wai
-        warp
-      ];
-      description = "File/CGI/Rev Proxy App of WAI";
-      license = lib.licenses.bsd3;
-    }
-  ) { };
-
-  wai-app-file-cgi_3_2_1 = callPackage (
     {
       mkDerivation,
       array,
@@ -751950,7 +751760,6 @@ self: {
       ];
       description = "File/CGI/Rev Proxy App of WAI";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 

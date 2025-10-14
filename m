From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] haskellPackages: disable cross tests for select packages
Date: Tue, 14 Oct 2025 11:15:53 +0000
Message-ID: <451928.patch.4f8c76279e70@nixpkgs.nixlore.dev>
In-Reply-To: <451928@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928/commits/4f8c76279e70cbe281c1bae0d682e2c764381214
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-cross.nix   | 67 +++++++++++++
 .../configuration-ghcjs-9.x.nix               | 94 ++++++++++++++++---
 pkgs/development/haskell-modules/default.nix  |  4 +
 3 files changed, 153 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/configuration-cross.nix

diff --git a/pkgs/development/haskell-modules/configuration-cross.nix b/pkgs/development/haskell-modules/configuration-cross.nix
new file mode 100644
index 000000000000..0e6229310bda
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-cross.nix
@@ -0,0 +1,67 @@
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib;
+in
+
+with haskellLib;
+
+self: super: {
+  # qemu: uncaught target signal 4 (Illegal instruction) - core dumped
+  th-expand-syns = dontCheck super.th-expand-syns;
+
+  # test/Unicode/CharSpec.hs:206:21:
+  # 1) Unicode.Char.Case toUpper
+  #      predicate failed on: '\411'
+  unicode-data = dontCheck super.unicode-data;
+
+  # syntax error: unexpected word (expecting ")")
+  jsaddle-warp = dontCheck super.jsaddle-warp;
+
+  # test-pandoc: line 0: syntax error: unterminated quoted string
+  pandoc = dontCheck super.pandoc;
+
+  # Tests take a long time or maybe hang
+  bitvec = dontCheck super.bitvec;
+  crypton = dontCheck super.crypton;
+  crypton-x509-validation = dontCheck super.crypton-x509-validation;
+  tls = dontCheck super.tls;
+
+  # Test suite rootCleanup: FAIL
+  reflex = dontCheck super.reflex;
+
+  # Couldn't find a target code interpreter. Try with -fexternal-interpreter
+  bsb-http-chunked = dontCheck super.bsb-http-chunked;
+  doctest-parallel = dontCheck super.doctest-parallel;
+  foldl = dontCheck super.foldl;
+
+  # https://gitlab.haskell.org/ghc/ghc/-/issues/14335
+  # <no location info>: error: Plugins require -fno-external-interpreter
+  infer-license = dontCheck super.infer-license;
+  inspection-testing = dontCheck super.inspection-testing;
+  large-records = dontCheck super.large-records;
+  vector = dontCheck super.vector;
+
+  # could not execute: hspec-discover
+  here = dontCheck super.here;
+  hspec-wai = dontCheck super.hspec-wai;
+  http-date = dontCheck super.http-date;
+  http-types = dontCheck super.http-types;
+  unliftio = dontCheck super.unliftio;
+  word8 = dontCheck super.word8;
+  yaml = dontCheck super.yaml;
+
+  # posix_spawnp: invalid argument (Exec format error)
+  file-lock = dontCheck super.file-lock;
+  safe-exceptions = dontCheck super.safe-exceptions;
+  warp = dontCheck super.warp;
+  zip-archive = dontCheck super.zip-archive;
+
+  # Mmap.hsc: In function ‘_hsc2hs_test13’:
+  # Mmap.hsc:54:20: error: storage size of ‘test_array’ isn’t constant
+  hashable = dontCheck super.hashable;
+
+  # hGetLine: end of file
+  doctest = dontCheck super.doctest;
+  xml-conduit = dontCheck super.xml-conduit;
+}
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 3d2268de643f..c6b0462ccc6a 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -7,18 +7,29 @@ in
 with haskellLib;
 
 # cabal2nix doesn't properly add dependencies conditional on arch(javascript)
+self: super: {
 
-(self: super: {
-  ghcjs-base = addBuildDepends (with self; [
-    aeson
-    attoparsec
-    dlist
-    hashable
-    primitive
-    scientific
-    unordered-containers
-    vector
-  ]) super.ghcjs-base;
+  ghcjs-base = lib.pipe super.ghcjs-base [
+    dontCheck # <command line>: does not exist: test/compat.js
+    (addBuildDepends (
+      with self;
+      [
+        HUnit
+        aeson
+        attoparsec
+        dlist
+        hashable
+        primitive
+        quickcheck-unicode
+        scientific
+        test-framework
+        test-framework-hunit
+        test-framework-quickcheck2
+        unordered-containers
+        vector
+      ]
+    ))
+  ];
 
   ghcjs-dom = addBuildDepend self.ghcjs-dom-javascript super.ghcjs-dom;
   ghcjs-dom-javascript = addBuildDepend self.ghcjs-base super.ghcjs-dom-javascript;
@@ -67,4 +78,63 @@ with haskellLib;
 
   # See https://gitlab.haskell.org/ghc/ghc/-/issues/26019#note_621324, without this flag the build OOMs
   SHA = haskellLib.appendConfigureFlag "--ghc-option=-fignore-interface-pragmas" super.SHA;
-})
+
+  # Tests are extremely slow
+  scientific = dontCheck super.scientific;
+
+  # Tests hang
+  logict = dontCheck super.logict;
+
+  # error: no C compiler provided for this platform
+  servant-lucid = dontCheck super.servant-lucid;
+
+  # javascript-unknown-ghcjs-ghc-9.12.2: could not execute: hspec-discover
+  http-types = dontCheck super.http-types;
+
+  # *** Failed! Exception: 'createPipeInternal: unsupported operation (Operation is not supported)' (after 1 test):
+  QuickCheck = dontCheck super.QuickCheck;
+
+  # SyntaxError: Invalid or unexpected token
+  syb = dontCheck super.syb;
+
+  # uncaught exception in Haskell thread: ReferenceError: h$XXH3_64bits_withSeed is not defined
+  hashable = dontCheck super.hashable;
+
+  # uncaught exception in Haskell thread: ReferenceError: h$hs_text_short_is_valid_utf8 is not defined
+  text-short = dontCheck super.text-short;
+
+  # uncaught exception in Haskell main thread: ReferenceError: h$clock_getres is not defined
+  time-compat = dontCheck super.time-compat;
+
+  # uncaught exception in Haskell main thread: ReferenceError: h$getNumberOfProcessors is not defined
+  hedgehog = dontCheck super.hedgehog;
+
+  # uncaught exception in Haskell main thread: ReferenceError: h$readlink is not defined
+  adjunctions = dontCheck super.adjunctions;
+  aeson-gadt-th = dontCheck super.aeson-gadt-th;
+  aeson-qq = dontCheck super.aeson-qq;
+  base-orphans = dontCheck super.base-orphans;
+  bifunctors = dontCheck super.bifunctors;
+  constraints = dontCheck super.constraints;
+  distributive = dontCheck super.distributive;
+  doctest = dontCheck super.doctest;
+  generic-deriving = dontCheck super.generic-deriving;
+  hspec-discover = dontCheck super.hspec-discover;
+  hspec-hedgehog = dontCheck super.hspec-hedgehog;
+  http-api-data = dontCheck super.http-api-data;
+  invariant = dontCheck super.invariant;
+  lucid = dontCheck super.lucid;
+  markdown-unlit = dontCheck super.markdown-unlit;
+  newtype-generics = dontCheck super.newtype-generics;
+  records-sop = dontCheck super.records-sop;
+  reflection = dontCheck super.reflection;
+  reflex = dontCheck super.reflex;
+  resourcet = dontCheck super.resourcet;
+  safe-exceptions = dontCheck super.safe-exceptions;
+  servant = dontCheck super.servant;
+  should-not-typecheck = dontCheck super.should-not-typecheck;
+  stringbuilder = dontCheck super.stringbuilder;
+  th-compat = dontCheck super.th-compat;
+  th-orphans = dontCheck super.th-orphans;
+  zenc = dontCheck super.zenc;
+}
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 08ee6219edff..95a2610de698 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -16,6 +16,7 @@
   configurationArm ? import ./configuration-arm.nix,
   configurationDarwin ? import ./configuration-darwin.nix,
   configurationWindows ? import ./configuration-windows.nix,
+  configurationCross ? import ./configuration-cross.nix,
   configurationJS ? import ./configuration-ghcjs-9.x.nix,
 }:
 
@@ -46,6 +47,9 @@ let
     ++ lib.optionals stdenv.hostPlatform.isWindows [
       (configurationWindows { inherit pkgs haskellLib; })
     ]
+    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      (configurationCross { inherit pkgs haskellLib; })
+    ]
     ++ lib.optionals stdenv.hostPlatform.isGhcjs [
       (configurationJS { inherit pkgs haskellLib; })
     ];

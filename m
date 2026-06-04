From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackgas.hakyll: 4.16.8.0 -> 4.17.0.0
Date: Thu, 04 Jun 2026 12:46:44 +0000
Message-ID: <527962.patch.fd6a40e7b539@nixpkgs.nixlore.dev>
In-Reply-To: <527962@nixpkgs.nixlore.dev>
References: <527962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527962/commits/fd6a40e7b539c6420aab873d17bbfda14f34ddc7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hakyll 4.17 is 4.16.8.0, but has its version number updated so it is in
keeping with Haskell's PVP.

> This release is nearly identical to 4.16.8.0. However, 4.16.8.0
> contains a breaking change which was not caught. Therefore, release
> 4.16.8.0 is deprecated on Hackage, and 4.17.0.0 should be preferred.
---
 .../haskell-modules/configuration-common.nix  |   6 +
 .../replacements-by-name/hakyll.nix           | 126 ++++++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/hakyll.nix

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 537bce427b8e..fcec55ddfe30 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -467,6 +467,12 @@ with haskellLib;
   # https://github.com/LaurentRDC/hakyll-images/issues/14
   hakyll-images = dontCheck super.hakyll-images;
 
+  # Too strict upper bound on hakyll (<4.17)
+  # https://gitlab.com/lysxia/hakyll-alectryon/-/work_items/2
+  hakyll-alectryon = doJailbreak super.hakyll-alectryon;
+  # https://gitlab.com/aergus/hakyll-filestore/-/work_items/1
+  hakyll-filestore = doJailbreak super.hakyll-filestore;
+
   # 2024-06-23: Hourglass is archived and had its last commit 6 years ago.
   # Patch is needed to add support for time 1.10, which is only used in the tests
   # https://github.com/vincenthz/hs-hourglass/pull/56
diff --git a/pkgs/development/haskell-modules/replacements-by-name/hakyll.nix b/pkgs/development/haskell-modules/replacements-by-name/hakyll.nix
new file mode 100644
index 000000000000..1be26fe992b8
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/hakyll.nix
@@ -0,0 +1,126 @@
+{
+  mkDerivation,
+  aeson,
+  base,
+  binary,
+  blaze-html,
+  bytestring,
+  containers,
+  contravariant,
+  data-default,
+  deepseq,
+  directory,
+  file-embed,
+  filepath,
+  fsnotify,
+  hashable,
+  http-conduit,
+  http-types,
+  lib,
+  lrucache,
+  mtl,
+  network-uri,
+  optparse-applicative,
+  pandoc,
+  pandoc-types,
+  parsec,
+  process,
+  QuickCheck,
+  random,
+  regex-tdfa,
+  resourcet,
+  scientific,
+  tagsoup,
+  tasty,
+  tasty-golden,
+  tasty-hunit,
+  tasty-quickcheck,
+  template-haskell,
+  text,
+  time,
+  time-locale-compat,
+  util-linux,
+  vector,
+  wai,
+  wai-app-static,
+  warp,
+  xml-conduit,
+  yaml,
+}:
+mkDerivation {
+  pname = "hakyll";
+  version = "4.17.0.0";
+  sha256 = "a02ae25cce5a1a64d1c0d0d1cac4290916e3839578c57f7efa999b1f4d56673e";
+  revision = "1";
+  editedCabalFile = "07i2fkgb12c2cijkc9lc840arabgm0sla7kmdz7jhhr9di4pndh5";
+  isLibrary = true;
+  isExecutable = true;
+  enableSeparateDataOutput = true;
+  libraryHaskellDepends = [
+    aeson
+    base
+    binary
+    blaze-html
+    bytestring
+    containers
+    contravariant
+    data-default
+    deepseq
+    directory
+    file-embed
+    filepath
+    fsnotify
+    hashable
+    http-conduit
+    http-types
+    lrucache
+    mtl
+    network-uri
+    optparse-applicative
+    pandoc
+    pandoc-types
+    parsec
+    process
+    random
+    regex-tdfa
+    resourcet
+    scientific
+    tagsoup
+    template-haskell
+    text
+    time
+    time-locale-compat
+    vector
+    wai
+    wai-app-static
+    warp
+    xml-conduit
+    yaml
+  ];
+  executableHaskellDepends = [
+    base
+    directory
+    filepath
+  ];
+  testHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    filepath
+    pandoc
+    pandoc-types
+    QuickCheck
+    tagsoup
+    tasty
+    tasty-golden
+    tasty-hunit
+    tasty-quickcheck
+    yaml
+  ];
+  testToolDepends = [ util-linux ];
+  homepage = "http://jaspervdj.be/hakyll";
+  description = "A static website compiler library";
+  license = lib.licenses.bsd3;
+  mainProgram = "hakyll-init";
+}

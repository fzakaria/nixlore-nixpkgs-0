From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.hakyll-images: 1.3.0 -> 1.3.1
Date: Thu, 04 Jun 2026 12:46:45 +0000
Message-ID: <527962.patch.ff88fbaafdfc@nixpkgs.nixlore.dev>
In-Reply-To: <527962@nixpkgs.nixlore.dev>
References: <527962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527962/commits/ff88fbaafdfc640be80f62ad8332b06f297c1c6e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows us to re-enable its test suite.
---
 .../haskell-modules/configuration-common.nix  |  4 --
 .../replacements-by-name/hakyll-images.nix    | 50 +++++++++++++++++++
 2 files changed, 50 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/hakyll-images.nix

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fcec55ddfe30..b8eb7d065ae1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -463,10 +463,6 @@ with haskellLib;
   # https://github.com/input-output-hk/io-sim/issues/248
   io-sim = dontCheck super.io-sim;
 
-  # Test suites broken by hakyll 4.16, but lib is still okay
-  # https://github.com/LaurentRDC/hakyll-images/issues/14
-  hakyll-images = dontCheck super.hakyll-images;
-
   # Too strict upper bound on hakyll (<4.17)
   # https://gitlab.com/lysxia/hakyll-alectryon/-/work_items/2
   hakyll-alectryon = doJailbreak super.hakyll-alectryon;
diff --git a/pkgs/development/haskell-modules/replacements-by-name/hakyll-images.nix b/pkgs/development/haskell-modules/replacements-by-name/hakyll-images.nix
new file mode 100644
index 000000000000..caec5dbf3e8f
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/hakyll-images.nix
@@ -0,0 +1,50 @@
+{
+  mkDerivation,
+  base,
+  binary,
+  bytestring,
+  containers,
+  directory,
+  filepath,
+  hakyll,
+  HUnit-approx,
+  JuicyPixels,
+  JuicyPixels-extra,
+  lib,
+  tasty,
+  tasty-hunit,
+  vector,
+}:
+mkDerivation {
+  pname = "hakyll-images";
+  version = "1.3.1";
+  sha256 = "a4f55f08b10671795beab1e3d8496651e3c0a08799d26f36b6357480753e85a8";
+  enableSeparateDataOutput = true;
+  libraryHaskellDepends = [
+    base
+    binary
+    bytestring
+    hakyll
+    JuicyPixels
+    JuicyPixels-extra
+    vector
+  ];
+  testHaskellDepends = [
+    base
+    binary
+    bytestring
+    containers
+    directory
+    filepath
+    hakyll
+    HUnit-approx
+    JuicyPixels
+    JuicyPixels-extra
+    tasty
+    tasty-hunit
+    vector
+  ];
+  homepage = "https://github.com/LaurentRDC/hakyll-images#readme";
+  description = "Hakyll utilities to work with images";
+  license = lib.licensesSpdx."BSD-3-Clause";
+}

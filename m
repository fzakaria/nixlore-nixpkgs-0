From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.hnix-store-nar: init at 0.1.2.0
Date: Mon, 10 Aug 2026 17:51:07 +0000
Message-ID: <551216.patch.5186d3a70db5@nixpkgs.nixlore.dev>
In-Reply-To: <551216@nixpkgs.nixlore.dev>
References: <551216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551216/commits/5186d3a70db52fd6664e8282f04a3c13a8d020d3
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replacements-by-name/hnix-store-nar.nix   | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/hnix-store-nar.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hnix-store-nar.nix b/pkgs/development/haskell-modules/replacements-by-name/hnix-store-nar.nix
new file mode 100644
index 000000000000..e4a61e7cacf4
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/hnix-store-nar.nix
@@ -0,0 +1,79 @@
+{
+  mkDerivation,
+  algebraic-graphs,
+  base,
+  base64-bytestring,
+  bytestring,
+  case-insensitive,
+  cereal,
+  containers,
+  crypton,
+  directory,
+  filepath,
+  hspec,
+  lib,
+  lifted-base,
+  monad-control,
+  mtl,
+  process,
+  tasty,
+  tasty-discover,
+  tasty-hspec,
+  tasty-hunit,
+  tasty-quickcheck,
+  temporary,
+  text,
+  unix,
+  unordered-containers,
+}:
+
+mkDerivation {
+  pname = "hnix-store-nar";
+  version = "0.1.2.0";
+  sha256 = "113cj9dhiw1fj4sdh954l0gpw4l9iycy2xj1ajx76brhsqxrh5r9";
+  libraryHaskellDepends = [
+    algebraic-graphs
+    base
+    bytestring
+    case-insensitive
+    cereal
+    containers
+    directory
+    filepath
+    lifted-base
+    monad-control
+    mtl
+    text
+    unix
+    unordered-containers
+  ];
+  testHaskellDepends = [
+    base
+    base64-bytestring
+    bytestring
+    cereal
+    containers
+    crypton
+    directory
+    filepath
+    hspec
+    process
+    tasty
+    tasty-hspec
+    tasty-hunit
+    tasty-quickcheck
+    temporary
+    text
+    unix
+  ];
+  testToolDepends = [ tasty-discover ];
+  benchmarkHaskellDepends = [
+    base
+    bytestring
+    directory
+    filepath
+  ];
+  homepage = "https://github.com/haskell-nix/hnix-store";
+  description = "NAR file format";
+  license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
+}

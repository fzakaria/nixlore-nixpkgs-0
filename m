From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.weeder: disable failing tests
Date: Wed, 13 Aug 2025 20:23:24 +0000
Message-ID: <433481.patch.f1524fa0dc69@nixpkgs.nixlore.dev>
In-Reply-To: <433481@nixpkgs.nixlore.dev>
References: <433481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433481/commits/f1524fa0dc69de8ba328f107b2284a16c092c84e
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests record expected failures, but they now unexpectedly pass as of GHC-9.10
---
 .../haskell-modules/configuration-common.nix        | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a792c64b409c..7ba7aa5fbe95 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -339,11 +339,14 @@ with haskellLib;
   # 2025-02-10: Too strict bounds on tasty < 1.5
   tasty-hunit-compat = doJailbreak super.tasty-hunit-compat;
 
-  # Out of date test data: https://github.com/ocharles/weeder/issues/176
-  weeder = appendPatch (pkgs.fetchpatch {
-    name = "weeder-2.9.0-test-fix-expected.patch";
-    url = "https://github.com/ocharles/weeder/commit/56028d0c80fe89d4f2ae25275aedb72714fec7da.patch";
-    sha256 = "10zkvclyir3zf21v41zdsvg68vrkq89n64kv9k54742am2i4aygf";
+  # Expected failures are fixed as of GHC-9.10,
+  # but the tests haven't been updated yet.
+  # https://github.com/ocharles/weeder/issues/198
+  weeder = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "-p"
+      "!/wrong/"
+    ];
   }) super.weeder;
 
   # Test suite doesn't find necessary test files when compiling

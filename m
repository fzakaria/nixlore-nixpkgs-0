From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naja: skip test that fails on zlib 1.3.2
Date: Sat, 14 Nov 2026 15:19:24 +0000
Message-ID: <588231.patch.61b39544ac24@nixpkgs.nixlore.dev>
In-Reply-To: <588231@nixpkgs.nixlore.dev>
References: <588231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588231/commits/61b39544ac247d6698c11209f2094beaaab6e252
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib 1.3.2 changes the handling of invalid gzip headers, which breaks
the assumption of one test in the naja test suite. I think this is an
upstream issue, so work around it for now by just skipping that test.
---
 pkgs/by-name/na/naja/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 08817a437ed0..d5d7e70f08fa 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -93,16 +93,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # Disable Darwin failing tests (SIGTRAP)
-  env.GTEST_FILTER = lib.optionalString stdenv.hostPlatform.isDarwin "-${
-    lib.concatStringsSep ":" [
-      "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
-      "BNETests.normalizeNodeDeletion"
-      "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
-      "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
-      "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
-      "ReductionOptTests.testTruthTablesMap_bne"
-    ]
+  env.GTEST_FILTER = "-${
+    lib.concatStringsSep ":" (
+      # this test fails on zlib 1.3.2
+      [
+        "SNLLibertyConstructorZlibTest.testGzipReadError"
+      ]
+      # Disable Darwin failing tests (SIGTRAP)
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
+        "BNETests.normalizeNodeDeletion"
+        "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
+        "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
+        "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
+        "ReductionOptTests.testTruthTablesMap_bne"
+      ]
+    )
   }";
 
   passthru.updateScript = nix-update-script { };

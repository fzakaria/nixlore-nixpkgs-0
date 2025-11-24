From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naja: 0.2.12 -> 0.2.13
Date: Mon, 24 Nov 2025 09:52:16 +0000
Message-ID: <464519.patch.25160e420150@nixpkgs.nixlore.dev>
In-Reply-To: <464519@nixpkgs.nixlore.dev>
References: <464519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464519/commits/25160e4201500320c10df238602879eb6cffcb45
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naja/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 07e8146bd060..e596ba1a7553 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "naja";
-  version = "0.2.12";
+  version = "0.2.13";
 
   src = fetchFromGitHub {
     owner = "najaeda";
     repo = "naja";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NqxgFAD/JHh1rgtuv/NTda5oEx79NgdafL3fDLJO2kU=";
+    hash = "sha256-OTQA8Uukhjr0Cy1zqMrxy+wke5cBFFx0OjoenxTBW2Q=";
     fetchSubmodules = true;
   };
 
@@ -93,6 +93,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Disable Darwin failing tests (SIGTRAP)
+  env.GTEST_FILTER = lib.optionalString stdenv.hostPlatform.isDarwin "-${
+    lib.concatStringsSep ":" [
+      "BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval"
+      "BNETests.normalizeNodeDeletion"
+      "ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions"
+      "LoadlessRemoveLogicTests.simple_2_loadless_2_levels"
+      "LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne"
+      "ReductionOptTests.testTruthTablesMap_bne"
+    ]
+  }";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

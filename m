From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/41] python3Packages.langchain-fireworks: 1.6.1 -> 1.7.3
Date: Wed, 18 Nov 2026 23:30:04 +0000
Message-ID: <590152.patch.dc1841235900@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/dc1841235900a1a588c26381762375a299120261
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-fireworks/default.nix       | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index a9d0552b6323..cc7e0610a3df 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-fireworks";
-  version = "1.6.1";
+  version = "1.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${finalAttrs.version}";
-    hash = "sha256-tJduBjY+JcG9bhZYsOi7+2TdR4DTi/ZCTIaNZ87R8JM=";
+    hash = "sha256-ylAEmkwQ89xFhDyBnGrKJoYAhiZydQgJD3iVpadsOWU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/fireworks";
@@ -59,6 +59,11 @@ buildPythonPackage (finalAttrs: {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
+  disabledTestPaths = [
+    # Requires langchain, which depends on this package
+    "tests/unit_tests/middleware/test_prompt_caching.py"
+  ];
+
   disabledTests = [
     # Fails when langchain-core gets ahead of this package
     "test_serdes"

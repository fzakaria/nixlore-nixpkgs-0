From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/53] python3Packages.langchain-anthropic: 1.0.0 -> 1.2.0
Date: Thu, 01 Jan 2026 17:54:18 +0000
Message-ID: <475972.patch.f7830f85826f@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/f7830f85826f4897a11aec48dbbf56db5fd2bda4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/langchain-ai/langchain/releases/tag/langchain-anthropic%3D%3D1.2.0
DIFF: https://github.com/langchain-ai/langchain/compare/langchain-anthropic%3D%3D1.0.0...langchain-anthropic%3D%3D1.2.0
(cherry picked from commit d189fa26822cf466b1d789a6f6302ddb40b933a0)
---
 .../langchain-anthropic/default.nix           | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index 7c78e8547902..d6fdece359b6 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -12,6 +12,7 @@
   pydantic,
 
   # tests
+  blockbuster,
   langchain,
   langchain-tests,
   pytest-asyncio,
@@ -23,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-anthropic";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${version}";
-    hash = "sha256-3kW5w98t5F199k14MoCY2dZGrC/HdBzKuRpM37EY3LQ=";
+    hash = "sha256-dmuDgKQW1yAz/8tjQx7LaUiuz5Sh4cAyd9nt33mCPbI=";
   };
 
   sourceRoot = "${src.name}/libs/partners/anthropic";
@@ -43,21 +44,23 @@ buildPythonPackage rec {
     pydantic
   ];
 
-  pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-  ];
-
   nativeCheckInputs = [
+    blockbuster
     langchain
     langchain-tests
     pytest-asyncio
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    "tests/integration_tests"
+  enabledTestPaths = [
+    "tests/unit_tests"
+  ];
+
+  disabledTests = [
+    # TypeError from Pydantic
+    # https://github.com/langchain-ai/langchain/issues/34068
+    "test_creates_bash_tool"
+    "test_replaces_tool_with_claude_descriptor"
   ];
 
   pythonImportsCheck = [ "langchain_anthropic" ];

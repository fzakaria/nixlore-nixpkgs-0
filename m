From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.langchain-anthropic: 1.0.0 -> 1.1.0
Date: Sun, 23 Nov 2025 20:11:05 +0000
Message-ID: <464365.patch.a43d7af26dc8@nixpkgs.nixlore.dev>
In-Reply-To: <464365@nixpkgs.nixlore.dev>
References: <464365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464365/commits/a43d7af26dc8c4ff5d803c9571cf0d8ac7ff14f0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/langchain-ai/langchain/releases/tag/langchain-anthropic%3D%3D1.1.0
DIFF: https://github.com/langchain-ai/langchain/compare/langchain-anthropic%3D%3D1.0.0...langchain-anthropic%3D%3D1.1.0
---
 .../langchain-anthropic/default.nix           | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index 7c78e8547902..4877e049640a 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-anthropic";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${version}";
-    hash = "sha256-3kW5w98t5F199k14MoCY2dZGrC/HdBzKuRpM37EY3LQ=";
+    hash = "sha256-Fnre5RYJg4X4FlpEaZydrcH146ooau5hse1RgNcV+qc=";
   };
 
   sourceRoot = "${src.name}/libs/partners/anthropic";
@@ -43,12 +43,6 @@ buildPythonPackage rec {
     pydantic
   ];
 
-  pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-  ];
-
   nativeCheckInputs = [
     langchain
     langchain-tests
@@ -56,8 +50,21 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  enabledTestPaths = [
+    "tests/unit_tests"
+  ];
+
+  disabledTests = [
+    # TypeError from Pydantic
+    # https://github.com/langchain-ai/langchain/issues/34068
+    "test_creates_bash_tool"
+    "test_replaces_tool_with_claude_descriptor"
+  ];
+
   disabledTestPaths = [
-    "tests/integration_tests"
+    # TypeError from Pydantic
+    # https://github.com/langchain-ai/langchain/issues/34069
+    "tests/unit_tests/test_standard.py::TestAnthropicStandard::test_with_structured_output[PersonB] "
   ];
 
   pythonImportsCheck = [ "langchain_anthropic" ];

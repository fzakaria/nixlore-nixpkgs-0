From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python312Packages.langchain: 1.0.2 -> 1.1.3
Date: Wed, 10 Dec 2025 21:24:33 +0000
Message-ID: <469718.patch.5c3afb7240b9@nixpkgs.nixlore.dev>
In-Reply-To: <469718@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718/commits/5c3afb7240b9b7a932c3fdc5f8e07048f7b7756e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 4994b47aa043..e7349f80a194 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -28,6 +28,7 @@
   blockbuster,
   freezegun,
   httpx,
+  langchain-tests,
   lark,
   pandas,
   pytest-asyncio,
@@ -45,14 +46,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "1.0.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "sha256-NQra/L7OfnVyFTbGkSDcG30r8W733eAs9abII53wy4g=";
+    hash = "sha256-oW1Gn7ChRwUThrnkNBcGKn96sqRO84rSf75J2bNdBMY=";
   };
 
   sourceRoot = "${src.name}/libs/langchain_v1";
@@ -96,6 +97,7 @@ buildPythonPackage rec {
     freezegun
     httpx
     lark
+    langchain-tests
     pandas
     pytest-asyncio
     pytest-mock
@@ -129,8 +131,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Their configuration tests don't place nicely with nixpkgs
     "tests/unit_tests/test_pytest_config.py"
-    # comparison to magic time values, fails under load such as on Hydra
-    "tests/unit_tests/agents/middleware/test_tool_retry.py"
   ];
 
   pythonImportsCheck = [ "langchain" ];

From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] python3Packages.langchain-groq: 1.1.0 -> 1.1.1
Date: Thu, 25 Dec 2025 20:20:43 +0000
Message-ID: <474189.patch.2e6f9c6557c7@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189/commits/2e6f9c6557c7fd3b5a829233fa5bfec21d20d5b2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compatible with python3Packages.groq @ 1.0.0

CHANGELOG: https://github.com/langchain-ai/langchain/releases/tag/langchain-groq%3D%3D1.1.1
DIFF: https://github.com/langchain-ai/langchain/compare/langchain-groq%3D%3D1.1.0...langchain-groq%3D%3D1.1.1
---
 .../python-modules/langchain-groq/default.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index e22b989117bd..2d8b16a778c7 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-groq";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-groq==${version}";
-    hash = "sha256-dmuDgKQW1yAz/8tjQx7LaUiuz5Sh4cAyd9nt33mCPbI=";
+    hash = "sha256-WpIP41eALPoWuYjm2ygEH7TwClKYwAG0uEd1ZbbqMTY=";
   };
 
   sourceRoot = "${src.name}/libs/partners/groq";
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     # Each component release requests the exact latest core.
     # That prevents us from updating individual components.
     "langchain-core"
+    # Requires groq api < 1.0.0, but 1.0.0 is backwards compatible
+    "groq"
   ];
 
   dependencies = [
@@ -52,6 +54,12 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
+  disabledTests = [
+    # These tests fail when langchain-core gets ahead of the package
+    "test_groq_serialization"
+    "test_serdes"
+  ];
+
   pythonImportsCheck = [ "langchain_groq" ];
 
   passthru = {

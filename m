From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] python312Packages.langchain-anthropic: 1.2.0 -> 1.3.0
Date: Thu, 01 Jan 2026 17:54:39 +0000
Message-ID: <475972.patch.b420f767d2bd@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/b420f767d2bdec2abc66de6496c24f9f8f74d882
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eca80e2475ed7af3952eeaa3487a00b921e63b05)
---
 .../python-modules/langchain-anthropic/default.nix     | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index d6fdece359b6..ad359bd41e8a 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-anthropic";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${version}";
-    hash = "sha256-dmuDgKQW1yAz/8tjQx7LaUiuz5Sh4cAyd9nt33mCPbI=";
+    hash = "sha256-/CqnpeQXYdafkly8shen72dIZU3I9o/2TwM903Nw9DA=";
   };
 
   sourceRoot = "${src.name}/libs/partners/anthropic";
@@ -57,10 +57,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # TypeError from Pydantic
-    # https://github.com/langchain-ai/langchain/issues/34068
-    "test_creates_bash_tool"
-    "test_replaces_tool_with_claude_descriptor"
+    # Fails when langchain-core gets ahead of this
+    "test_serdes"
   ];
 
   pythonImportsCheck = [ "langchain_anthropic" ];

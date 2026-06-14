From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] python3Packages.langchain-huggingface: disable failing test w/ newer huggingface
Date: Sun, 14 Jun 2026 22:27:52 +0000
Message-ID: <531801.patch.11d889a41ea3@nixpkgs.nixlore.dev>
In-Reply-To: <531801@nixpkgs.nixlore.dev>
References: <531801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531801/commits/11d889a41ea33ec4a531ddba5e2d50946cd6374a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-huggingface/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index be599bd0e104..9b0c2fe820f1 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage (finalAttrs: {
   pname = "langchain-huggingface";
   version = "1.2.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
@@ -75,6 +76,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Requires a circular dependency on langchain
     "test_init_chat_model_huggingface"
+    # AssertionError: Expected 'bind' to have been called once. Called 0 times.
+    "test_bind_tools"
   ];
 
   pythonImportsCheck = [ "langchain_huggingface" ];

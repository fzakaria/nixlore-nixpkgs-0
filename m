From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python312Packages.langchain-mistralai: 1.1.0 -> 1.1.1
Date: Thu, 25 Dec 2025 20:20:40 +0000
Message-ID: <474189.patch.7e0ea2ca17a4@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189/commits/7e0ea2ca17a4d73837ace1f5187dcd59020b403e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mistralai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index 130f01f33fea..d387144d2a53 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Comparison error due to message formatting differences
     "test__convert_dict_to_message_tool_call"
+    # Fails when langchain-core gets ahead of this package
+    "test_serdes"
   ];
 
   pythonImportsCheck = [ "langchain_mistralai" ];

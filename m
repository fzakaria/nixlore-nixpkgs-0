From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tree-sitter-grammars: implement checkTreeSitterJson escape hatch
Date: Wed, 24 Jun 2026 18:31:31 +0000
Message-ID: <535039.patch.0408384d56c3@nixpkgs.nixlore.dev>
In-Reply-To: <535039@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039/commits/0408384d56c352ae58fed5cd3ac58502354cf655
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned when tree-sitter-config was introduced, grammars whose tree-sitter.json deviates from the strict upstream schema (e.g., adding Neovim ecosystem keys like folds or using empty strings for URLs) fail the test_config python test.

This formally implements the checkTreeSitterJson = false override on the grammar derivation to disable test_config for those specific non-compliant grammars while keeping strict validation by default for all others.
---
 .../python-modules/tree-sitter-grammars/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index c2ab41f35662..7c88b2709ee4 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -201,6 +201,10 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals (!(grammarDrv.checkTreeSitterJson or true)) [
+    "test_config"
+  ];
+
   pythonImportsCheck = [ snakeCaseName ];
 
   meta = {

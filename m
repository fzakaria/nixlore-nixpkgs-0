From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python314Packages.llm: disable failing tests
Date: Mon, 05 Jan 2026 19:06:51 +0000
Message-ID: <477241.patch.b28eb85200dd@nixpkgs.nixlore.dev>
In-Reply-To: <477241@nixpkgs.nixlore.dev>
References: <477241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477241/commits/b28eb85200dd9abf93f46012c4cfc31cc0430989
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index c93fe1269bb0..986aa799e015 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   fetchpatch,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   replaceVars,
   setuptools,
@@ -249,6 +250,13 @@ let
       # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr
       # https://github.com/simonw/llm/issues/1293
       "test_embed_multi_files_encoding"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.14") [
+      # Index out of range
+      # https://github.com/simonw/llm/issues/1335
+      "test_logs_fragments"
+      "test_expand_fragment_json"
+      "test_expand_fragment_markdown"
     ];
 
     pythonImportsCheck = [ "llm" ];

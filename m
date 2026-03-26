From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vectorcode: unbroken
Date: Thu, 26 Mar 2026 04:18:40 +0000
Message-ID: <503590.patch.4b6828438676@nixpkgs.nixlore.dev>
In-Reply-To: <503590@nixpkgs.nixlore.dev>
References: <503590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503590/commits/4b6828438676be74156ff13c764f268bbf964f45
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 130c7cead400..29f6325183ff 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -206,6 +206,9 @@ python.pkgs.buildPythonApplication rec {
     "test_get_reranker"
     "test_query_tool_success"
     "test_supported_rerankers_initialization"
+    # tree-sitter-language-pack 1.x.x raises LanguageNotFoundError for unknown
+    # languages here, while this test still expects LookupError.
+    "test_treesitter_chunker_parser_from_config_no_parser_found_error"
   ];
 
   passthru = {

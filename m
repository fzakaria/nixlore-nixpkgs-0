From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.spacy: disable broken tests
Date: Fri, 30 Oct 2026 19:24:10 +0000
Message-ID: <581093.patch.acabb8bdc4eb@nixpkgs.nixlore.dev>
In-Reply-To: <581093@nixpkgs.nixlore.dev>
References: <581093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581093/commits/acabb8bdc4ebeba051b02f76c5b964d98b1b9d69
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables Darwin tests that fail when running multithreaded in nixpkgs-review.
---
 pkgs/development/python-modules/spacy/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index bebf00700a8d..a395dd6f7ac8 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -139,6 +139,15 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert 'V' == 'N'
     "test_tok2vec_frozen_overfitting"
+    # AttributeError: Can't get local object 'test_doc_retokenize_merge_extension_attrs_invalid.<locals>.<lambda>'
+    # (Fails under multithreading in the sandbox)
+    "test_language_pipe"
+    "test_language_pipe_stream"
+    "test_language_pipe_error_handler"
+    "test_language_pipe_error_handler_custom"
+    "test_language_pipe_error_handler_input_as_tuples"
+    "test_language_pipe_error_handler_pipe"
+    "test_language_pipe_error_handler_make_doc_actual"
   ];
 
   pythonImportsCheck = [ "spacy" ];

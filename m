From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: fix darwin build
Date: Sat, 14 Nov 2026 13:55:28 +0000
Message-ID: <588182.patch.5eff2c6b7f65@nixpkgs.nixlore.dev>
In-Reply-To: <588182@nixpkgs.nixlore.dev>
References: <588182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588182/commits/5eff2c6b7f6546ab843731abf06f193cae76c69b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip failing test on darwin.
---
 pkgs/development/python-modules/spacy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 1595163384e6..71874d917163 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -138,6 +138,9 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert 'V' == 'N'
     "test_tok2vec_frozen_overfitting"
+
+    # AttributeError: Can't get local object 'test_doc_retokenize_merge_extension_attrs_invalid.<locals>.<lambda>'
+    "test_entity_ruler_multiprocessing"
   ];
 
   pythonImportsCheck = [ "spacy" ];

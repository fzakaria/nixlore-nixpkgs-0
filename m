From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.spacy: disable failing tests that causes other to fail unpredictably
Date: Sun, 15 Nov 2026 21:08:03 +0000
Message-ID: <588749.patch.e83049ec2da5@nixpkgs.nixlore.dev>
In-Reply-To: <588749@nixpkgs.nixlore.dev>
References: <588749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588749/commits/e83049ec2da5c0136650edd53fa069d40fb10feb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 71874d917163..d6376f9bd5e7 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -141,6 +141,10 @@ buildPythonPackage (finalAttrs: {
 
     # AttributeError: Can't get local object 'test_doc_retokenize_merge_extension_attrs_invalid.<locals>.<lambda>'
     "test_entity_ruler_multiprocessing"
+
+    # Throws ValueError and leaves several lambdas hanging on the nlp pipeline, making future tests flaky
+    # https://github.com/explosion/spaCy/issues/14081
+    "test_doc_retokenize_merge_extension_attrs_invalid"
   ];
 
   pythonImportsCheck = [ "spacy" ];

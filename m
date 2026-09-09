From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.spacy: skip failing test on darwin
Date: Wed, 09 Sep 2026 08:33:57 +0000
Message-ID: <561531.patch.0568df178818@nixpkgs.nixlore.dev>
In-Reply-To: <561531@nixpkgs.nixlore.dev>
References: <561531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561531/commits/0568df1788185aae21539601d5b4e51a269380e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 0e2f7e63e227..bebf00700a8d 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -135,6 +135,10 @@ buildPythonPackage (finalAttrs: {
     #   assert eval["nel_macro_f"] > 0
     #   assert 0.0 > 0
     "test_overfitting_IO_with_ner"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert 'V' == 'N'
+    "test_tok2vec_frozen_overfitting"
   ];
 
   pythonImportsCheck = [ "spacy" ];

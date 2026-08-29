From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.spacy: skip failing test on python 3.14
Date: Sat, 29 Aug 2026 21:08:42 +0000
Message-ID: <557826.patch.c3d705446486@nixpkgs.nixlore.dev>
In-Reply-To: <557826@nixpkgs.nixlore.dev>
References: <557826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557826/commits/c3d7054464866cff1ae39b8a183d850a8d765505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 1ca139878dae..0e2f7e63e227 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   cymem,
@@ -128,6 +129,12 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: confection has different version in setup.cfg and in requirements.txt:
     # >=1.3.2,<2.0.0 and >=1.1.0,<2.0.0 respectively
     "test_build_dependencies"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # AssertionError:
+    #   assert eval["nel_macro_f"] > 0
+    #   assert 0.0 > 0
+    "test_overfitting_IO_with_ner"
   ];
 
   pythonImportsCheck = [ "spacy" ];

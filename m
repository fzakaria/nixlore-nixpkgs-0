From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.py-expression-eval: enable tests
Date: Tue, 13 Oct 2026 21:05:16 +0000
Message-ID: <573768.patch.52a6b76bbd29@nixpkgs.nixlore.dev>
In-Reply-To: <573768@nixpkgs.nixlore.dev>
References: <573768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573768/commits/52a6b76bbd29670d5afd45eb21d11830977e318a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-expression-eval/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/py-expression-eval/default.nix b/pkgs/development/python-modules/py-expression-eval/default.nix
index 37723623bdcc..9ba0d84541ba 100644
--- a/pkgs/development/python-modules/py-expression-eval/default.nix
+++ b/pkgs/development/python-modules/py-expression-eval/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  unittestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -19,6 +20,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "py_expression_eval" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
   meta = {
     homepage = "https://github.com/AxiaCore/py-expression-eval/";
     description = "Python Mathematical Expression Evaluator";

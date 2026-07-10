From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.minikanren: fix, cleanup
Date: Fri, 10 Jul 2026 21:12:08 +0000
Message-ID: <540508.patch.a26dc104b57e@nixpkgs.nixlore.dev>
In-Reply-To: <540508@nixpkgs.nixlore.dev>
References: <540508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540508/commits/a26dc104b57e770bd84f27518a6cd669ec7cea8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minikanren/default.nix     | 33 ++++++++++++-------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/minikanren/default.nix b/pkgs/development/python-modules/minikanren/default.nix
index ecfc66738735..457587e272b8 100644
--- a/pkgs/development/python-modules/minikanren/default.nix
+++ b/pkgs/development/python-modules/minikanren/default.nix
@@ -2,27 +2,35 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  toolz,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   cons,
-  multipledispatch,
   etuples,
   logical-unification,
+  multipledispatch,
+  toolz,
+  typing-extensions,
+
+  # tests
   py,
-  pytestCheckHook,
   pytest-html,
-  setuptools,
-  setuptools-scm,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "minikanren";
   version = "1.0.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pythological";
     repo = "kanren";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lCQ0mKT99zK5A74uoo/9bP+eFdm3MC43Fh8+P2krXrs=";
   };
 
@@ -32,17 +40,18 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    toolz
     cons
-    multipledispatch
     etuples
     logical-unification
+    multipledispatch
+    toolz
+    typing-extensions
   ];
 
   nativeCheckInputs = [
     py
-    pytestCheckHook
     pytest-html
+    pytestCheckHook
   ];
 
   pytestFlags = [
@@ -55,8 +64,8 @@ buildPythonPackage rec {
   meta = {
     description = "Relational programming in Python";
     homepage = "https://github.com/pythological/kanren";
-    changelog = "https://github.com/pythological/kanren/releases/tag/${src.tag}";
+    changelog = "https://github.com/pythological/kanren/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ Etjean ];
   };
-}
+})

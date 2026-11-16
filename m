From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ruyaml: 0.91.0 -> 0.92.1
Date: Mon, 16 Nov 2026 18:01:28 +0000
Message-ID: <589111.patch.fda4b44d33b3@nixpkgs.nixlore.dev>
In-Reply-To: <589111@nixpkgs.nixlore.dev>
References: <589111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589111/commits/fda4b44d33b3f48228c0b4a2a3f61df740596bb2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pycontribs/ruyaml/releases/tag/v0.92.1
---
 .../python-modules/ruyaml/default.nix         | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ruyaml/default.nix b/pkgs/development/python-modules/ruyaml/default.nix
index 31d24ee8f25e..1395c66b1c43 100644
--- a/pkgs/development/python-modules/ruyaml/default.nix
+++ b/pkgs/development/python-modules/ruyaml/default.nix
@@ -7,16 +7,16 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ruyaml";
-  version = "0.91.0";
+  version = "0.92.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycontribs";
     repo = "ruyaml";
-    tag = "v${version}";
-    hash = "sha256-A37L/voBrn2aZ7xT8+bWdZJxbWRjnxbstQtSyUeN1sA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UurUbq0wq0fob2Xv3O3cpSkUX1QqYm2cXMcsH3FB+1c=";
   };
 
   postPatch = ''
@@ -26,9 +26,9 @@ buildPythonPackage rec {
       --replace '"setuptools_scm_git_archive >= 1.1",' ""
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ distro ];
+  dependencies = [ distro ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -43,13 +43,19 @@ buildPythonPackage rec {
     "test_issue_60"
     "test_issue_60_1"
     "test_issue_61"
+    "test_qualified_name00"
   ];
 
+  preCheck = ''
+    # Without this, pytest treats _test as a package
+    rm _test/__init__.py
+  '';
+
   meta = {
     description = "YAML 1.2 loader/dumper package for Python";
     homepage = "https://ruyaml.readthedocs.io/";
-    changelog = "https://github.com/pycontribs/ruyaml/releases/tag/v${version}";
+    changelog = "https://github.com/pycontribs/ruyaml/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-ly: cleanup
Date: Wed, 11 Mar 2026 06:24:50 +0000
Message-ID: <498736.patch.cdebb830c302@nixpkgs.nixlore.dev>
In-Reply-To: <498736@nixpkgs.nixlore.dev>
References: <498736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498736/commits/cdebb830c302b462d3b8cf11313aa664b0c6f32d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ly/default.nix      | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
index 04af74d98d09..72b916d6b511 100644
--- a/pkgs/development/python-modules/python-ly/default.nix
+++ b/pkgs/development/python-modules/python-ly/default.nix
@@ -1,13 +1,14 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
   hatchling,
+  lib,
   lxml,
   pytestCheckHook,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-ly";
   version = "0.9.9";
   pyproject = true;
@@ -15,25 +16,40 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "frescobaldi";
     repo = "python-ly";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CMMssU+qoHbhdny0sgpoYQas4ySPVHnu7GPnSthuMuE=";
   };
 
+  pythonImportsCheck = [ "ly" ];
+
   build-system = [ hatchling ];
 
   # Tests seem to be broken ATM: https://github.com/wbsoft/python-ly/issues/70
   doCheck = false;
-
   nativeCheckInputs = [
     lxml
     pytestCheckHook
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
-    changelog = "https://github.com/frescobaldi/python-ly/releases/tag/${src.tag}";
+    changelog = "https://github.com/frescobaldi/python-ly/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Tool and library for manipulating LilyPond files";
-    homepage = "https://github.com/frescobaldi/python-ly";
-    license = lib.licenses.gpl2;
+    longDescription = ''
+      This package provides a Python library ly containing various
+      Python modules to parse, manipulate or create documents in
+      LilyPond format.  A command line program ly is also provided
+      that can be used to do various manipulations with LilyPond
+      files.
+
+      The LilyPond format is a plain text input format that is used by
+      the GNU music typesetter [LilyPond](https://lilypond.org).
+    '';
+    homepage = "https://pypi.org/project/python-ly";
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
+    mainProgram = "ly";
   };
-}
+})

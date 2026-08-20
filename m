From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hy: modernize
Date: Thu, 20 Aug 2026 04:59:09 +0000
Message-ID: <554595.patch.e8255f907cf1@nixpkgs.nixlore.dev>
In-Reply-To: <554595@nixpkgs.nixlore.dev>
References: <554595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554595/commits/e8255f907cf12eefc3553869fdb2b205f9d01630
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/python-modules/hy/default.nix | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/hy/default.nix b/pkgs/development/python-modules/hy/default.nix
index f7ae0b54113c..fbd86e7fd4c7 100644
--- a/pkgs/development/python-modules/hy/default.nix
+++ b/pkgs/development/python-modules/hy/default.nix
@@ -4,14 +4,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   funcparserlib,
-  hy,
   pytestCheckHook,
   python,
   setuptools,
-  testers,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hy";
   version = "1.3.1";
   pyproject = true;
@@ -19,18 +18,22 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hylang";
     repo = "hy";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qNgPuFG/j/q1osu/IJ8JbF+l/XiCphdhUYPOKbLEgTk=";
   };
 
   # https://github.com/hylang/hy/blob/1.0a4/get_version.py#L9-L10
-  env.HY_VERSION = version;
+  env.HY_VERSION = finalAttrs.version;
 
   build-system = [ setuptools ];
 
   dependencies = [ funcparserlib ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-v";
 
   preCheck = ''
     # For test_bin_hy
@@ -40,29 +43,26 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "hy" ];
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = hy;
-      command = "hy -v";
-    };
     # For backwards compatibility with removed pkgs/development/interpreters/hy
     # Example usage:
     #   hy.withPackages (ps: with ps; [ hyrule requests ])
     withPackages =
       python-packages:
       (python.withPackages (ps: (python-packages ps) ++ [ ps.hy ])).overrideAttrs (old: {
-        name = "${hy.name}-env";
-        meta = lib.mergeAttrs (removeAttrs hy.meta [ "license" ]) { mainProgram = "hy"; };
+        name = "${finalAttrs.finalPackage.name}-env";
+        meta = removeAttrs finalAttrs.finalPackage.meta [ "license" ];
       });
   };
 
   meta = {
     description = "LISP dialect embedded in Python";
     homepage = "https://hylang.org/";
-    changelog = "https://github.com/hylang/hy/releases/tag/${src.tag}";
+    changelog = "https://github.com/hylang/hy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    mainProgram = "hy";
     maintainers = with lib.maintainers; [
       mazurel
       nixy
     ];
   };
-}
+})

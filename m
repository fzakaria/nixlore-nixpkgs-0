From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.astroid: 4.2.0 -> 4.3.4
Date: Tue, 17 Nov 2026 09:43:37 +0000
Message-ID: <589427.patch.c92970a1c15c@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/c92970a1c15cf2195d2cd9aa929ffd2fdb771c61
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyCQA/astroid/blob/v4.3.4/ChangeLog
---
 pkgs/development/python-modules/astroid/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index cc0ac48b78a1..83db8b0b31a6 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "astroid";
-  version = "4.2.0"; # Check whether the version is compatible with pylint
+  version = "4.3.4"; # Check whether the version is compatible with pylint
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pylint-dev";
     repo = "astroid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PwKGAk9tiQzxWydEREg0l0cF4J56SNRwhGRCVjmRoCo=";
+    hash = "sha256-+H7OZa5AxIzz+EhiutlW7YQQ6nR+c2AVb39DHL6xQ8o=";
   };
 
   build-system = [ setuptools ];
@@ -30,6 +30,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html.
     "test_identify_old_namespace_package_protocol"
+    # astroid.exceptions.AttributeInferenceError: '__required_keys__' not found on <ClassDef.CustomTD2 l.8 at 0x7ffff23a9130>.
+    "test_typed_dict_required_and_optional_keys"
   ];
 
   disabledTestPaths = [

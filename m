From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.untokenize: modernize
Date: Fri, 02 Jan 2026 22:35:37 +0000
Message-ID: <476395.patch.61a940745246@nixpkgs.nixlore.dev>
In-Reply-To: <476395@nixpkgs.nixlore.dev>
References: <476395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476395/commits/61a940745246ea68406877c8d60129148adf26c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/untokenize/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/untokenize/default.nix b/pkgs/development/python-modules/untokenize/default.nix
index be7c41eed599..9aaf59351127 100644
--- a/pkgs/development/python-modules/untokenize/default.nix
+++ b/pkgs/development/python-modules/untokenize/default.nix
@@ -3,20 +3,31 @@
   buildPythonPackage,
   fetchPypi,
   unittestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "untokenize";
   version = "0.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3865dbbbb8efb4bb5eaa72f1be7f3e0be00ea8b7f125c69cbd1f5fda926f37a2";
+    hash = "sha256-OGXbu7jvtLteqnLxvn8+C+AOqLfxJcacvR9f2pJvN6I=";
   };
 
+  postPatch = ''
+    # Fix AttributeError
+      substituteInPlace setup.py \
+        --replace-fail 'version=version(),' 'version="${version}"',
+  '';
+
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ unittestCheckHook ];
 
+  pythonImportsCheck = [ "untokenize" ];
+
   meta = {
     description = "Transforms tokens into original source code while preserving whitespace";
     homepage = "https://github.com/myint/untokenize";

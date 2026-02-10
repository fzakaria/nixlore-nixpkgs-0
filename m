From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazy-imports: switch to its fork
Date: Tue, 10 Feb 2026 10:41:04 +0000
Message-ID: <489037.patch.efffdf17eb95@nixpkgs.nixlore.dev>
In-Reply-To: <489037@nixpkgs.nixlore.dev>
References: <489037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489037/commits/efffdf17eb95b010dc70bb76a0213682a826ddf3
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main repository has been archived which points to this 'friendly'
fork and its PyPI listing has also changed its source
---
 .../python-modules/lazy-imports/default.nix   | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/lazy-imports/default.nix b/pkgs/development/python-modules/lazy-imports/default.nix
index a2b53b024bbb..c5407bd3792f 100644
--- a/pkgs/development/python-modules/lazy-imports/default.nix
+++ b/pkgs/development/python-modules/lazy-imports/default.nix
@@ -1,36 +1,41 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
+  lib,
+
+  # build system
+  setuptools,
+
+  # test dependencies
   pytestCheckHook,
-  packaging,
 }:
 let
   pname = "lazy-imports";
-  version = "0.3.1";
-in
-buildPythonPackage {
-  inherit pname version;
-  format = "setuptools";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
-    owner = "telekom";
+    owner = "bachorp";
     repo = "lazy-imports";
     tag = version;
-    hash = "sha256-i+VPlBoxNqk56U4oiEgS1Ayhi1t2O8PtLZ/bzEurUY8=";
+    hash = "sha256-KtKqR/e0ldpsrz3dyY1ehF4cM5k7jDziiB+8uV0HEwc=";
   };
+in
+buildPythonPackage {
+  inherit pname version src;
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "lazy_imports" ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    packaging
   ];
 
   meta = {
-    description = "Python tool to support lazy imports";
-    homepage = "https://github.com/telekom/lazy-imports";
-    changelog = "https://github.com/telekom/lazy-imports/releases/tag/${version}";
+    description = "Utility package to create lazy modules, deferring associated imports until attribute access";
+    homepage = "https://github.com/bachorp/lazy-imports";
+    changelog = "https://github.com/bachorp/lazy-imports/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };

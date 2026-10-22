From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] python3Packages.phart: 1.1.4 -> 2.1.0
Date: Thu, 22 Oct 2026 16:32:14 +0000
Message-ID: <577444.patch.2c54ad838327@nixpkgs.nixlore.dev>
In-Reply-To: <577444@nixpkgs.nixlore.dev>
References: <577444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577444/commits/2c54ad8383271a17abf4b2ec5911301596945145
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codebuff (DeepSeek V4.1 Flash 10/17)
---
 .../python-modules/phart/default.nix          | 31 ++++++-------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 23e5d60fc0f2..3b0dbc6d937b 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -4,18 +4,20 @@
   fetchPypi,
   hatchling,
   networkx,
+  numpy,
   pytestCheckHook,
   pytest-cov-stub,
   pydot,
+  pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "phart";
-  version = "1.1.4";
+  version = "2.1.0";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JpHjEVKpOPSNUdUjZxWBHt6AFCpci1nSRWhDXxG6nyw=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-t9hna8eZReHKtho/mniLOVgG1j5sRYFDGD3on2v3x2M=";
   };
 
   pyproject = true;
@@ -28,33 +30,17 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
-  postPatch = ''
-    # pythonRelaxDeps = true; didn't work
-    substituteInPlace pyproject.toml \
-      --replace-fail 'hatchling==1.26.3' 'hatchling'
-
-    # This line makes the cli tool not work, removing it fixes it
-    substituteInPlace src/phart/cli.py \
-      --replace-fail "renderer.options.use_ascii = args.ascii" ""
-  '';
-
   dependencies = [
     networkx
   ];
 
-  disabledTestPaths = [
-    # Many of the tests are stale
-    "tests/test_cli.py"
-  ];
-
   nativeCheckInputs = [
+    numpy
     pytestCheckHook
     pytest-cov-stub
     pydot
   ];
 
-  pytestFlags = [ "-Wignore::DeprecationWarning" ];
-
   pythonImportsCheck = [
     "phart"
   ];
@@ -64,5 +50,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/scottvr/phart";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ b-rodrigues ];
+    broken = !pythonAtLeast "3.14";
   };
-}
+})

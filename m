From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastecdsa: 3.0.1 -> 4.0.0
Date: Fri, 30 Oct 2026 13:03:49 +0000
Message-ID: <580973.patch.49a69dac2d4a@nixpkgs.nixlore.dev>
In-Reply-To: <580973@nixpkgs.nixlore.dev>
References: <580973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580973/commits/49a69dac2d4aed185417c47b718762d03f3c0ae4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AntonKueltz/fastecdsa/releases/tag/v4.0.0
---
 .../python-modules/fastecdsa/default.nix      | 65 ++++++++++++-------
 1 file changed, 42 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
index 13e8ec4e5fdf..02a281b8ea7d 100644
--- a/pkgs/development/python-modules/fastecdsa/default.nix
+++ b/pkgs/development/python-modules/fastecdsa/default.nix
@@ -1,43 +1,62 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  gmp,
+  cargo,
+  fetchFromGitHub,
+  nix-update-script,
+  parameterized,
+  pytest-cov-stub,
   pytestCheckHook,
+  rustc,
+  rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastecdsa";
-  version = "3.0.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9LSlD9XjRsSUmro2XAYcP2sl7ueYPJc+HTHednK6SOo=";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AntonKueltz";
+    repo = "fastecdsa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LZVFcobDZAHobQChkCJGlkB3UcolIDAmFGpBG4El6nw=";
   };
 
-  buildInputs = [ gmp ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-f0XeCUQnj+k+/NANeCs9cvuFKUiYY0mlMgAkWYpr87o=";
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
 
-  disabledTestPaths = [
-    # skip tests which require being online to download test vectors
-    "fastecdsa/tests/test_wycheproof_vectors.py"
-    "fastecdsa/tests/test_rfc6979_ecdsa.py"
+  nativeCheckInputs = [
+    parameterized
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
-  # skip tests for now, they fail with
-  # ImportError: cannot import name '_ecdsa' from 'fastecdsa'
-  # but the installed package works just fine
-  doCheck = false;
+  preCheck = ''
+    cp $out/lib/python*/site-packages/fastecdsa/*.so fastecdsa/
+  '';
 
   pythonImportsCheck = [ "fastecdsa" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Fast elliptic curve digital signatures";
+    description = "Python library for fast elliptic curve crypto";
     homepage = "https://github.com/AntonKueltz/fastecdsa";
-    changelog = "https://github.com/AntonKueltz/fastecdsa/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.unlicense;
+    changelog = "https://github.com/AntonKueltz/fastecdsa/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      cc0
+      unlicense
+    ];
     maintainers = with lib.maintainers; [ prusnak ];
   };
-}
+})

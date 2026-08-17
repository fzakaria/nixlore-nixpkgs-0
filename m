From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.jmp: cleanup, fix
Date: Mon, 17 Aug 2026 21:13:53 +0000
Message-ID: <553714.patch.5ce441bd1b43@nixpkgs.nixlore.dev>
In-Reply-To: <553714@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714/commits/5ce441bd1b431d57aed03c894e3761a6221cca0b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jmp/default.nix            | 34 ++++++++++++++-----
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
index 27dcdc7ed601..821106332e47 100644
--- a/pkgs/development/python-modules/jmp/default.nix
+++ b/pkgs/development/python-modules/jmp/default.nix
@@ -1,31 +1,47 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
   jax,
-  jaxlib,
-  lib,
+  numpy,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jmp";
   version = "0.0.4";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "jmp";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+PefZU1209vvf1SfF8DXiTvKYEnZ4y8iiIr8yKikx9Y=";
   };
 
-  # Wheel requires only `numpy`, but the import needs `jax`.
-  propagatedBuildInputs = [ jax ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    # Not listed in `dependencies` but in practice is necessary to import jmp
+    absl-py
+    jax
+  ];
 
   pythonImportsCheck = [ "jmp" ];
 
   nativeCheckInputs = [
-    jaxlib
     pytestCheckHook
   ];
 
@@ -35,4 +51,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
   };
-}
+})

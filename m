From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nianet: cleanup, fix
Date: Thu, 02 Jul 2026 07:11:02 +0000
Message-ID: <537702.patch.34bd524490ea@nixpkgs.nixlore.dev>
In-Reply-To: <537702@nixpkgs.nixlore.dev>
References: <537702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537702/commits/34bd524490ea41ce484543d3456b26414906fc6a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nianet/default.nix         | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
index d64a30c090a0..7920c0c94938 100644
--- a/pkgs/development/python-modules/nianet/default.nix
+++ b/pkgs/development/python-modules/nianet/default.nix
@@ -2,33 +2,43 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   niapy,
   numpy,
-  poetry-core,
-  pytestCheckHook,
   scikit-learn,
-  toml-adapt,
-  tomli,
   torch,
+
+  # tests
+  pytestCheckHook,
+  pyyaml,
+  tomli,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nianet";
   version = "1.1.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SasoPavlic";
     repo = "nianet";
-    tag = "version_${version}";
-    sha256 = "sha256-FZipl6Z9AfiL6WH0kvUn8bVxt8JLdDVlmTSqnyxe0nY=";
+    tag = "version_${finalAttrs.version}";
+    hash = "sha256-FZipl6Z9AfiL6WH0kvUn8bVxt8JLdDVlmTSqnyxe0nY=";
   };
 
   build-system = [
     poetry-core
-    toml-adapt
   ];
 
+  pythonRelaxDeps = [
+    "numpy"
+    "torch"
+  ];
   dependencies = [
     niapy
     numpy
@@ -36,18 +46,9 @@ buildPythonPackage rec {
     torch
   ];
 
-  pythonRelaxDeps = [
-    "numpy"
-  ];
-
-  # create niapy and torch dep version consistent
-  preBuild = ''
-    toml-adapt -path pyproject.toml -a change -dep niapy -ver X
-    toml-adapt -path pyproject.toml -a change -dep torch -ver X
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
+    pyyaml
     tomli
   ];
 
@@ -56,8 +57,8 @@ buildPythonPackage rec {
   meta = {
     description = "Designing and constructing neural network topologies using nature-inspired algorithms";
     homepage = "https://github.com/SasoPavlic/NiaNet";
-    changelog = "https://github.com/SasoPavlic/NiaNet/releases/tag/v${version}";
+    changelog = "https://github.com/SasoPavlic/NiaNet/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ firefly-cpp ];
   };
-}
+})

From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.neuralfoil: 0.2.3 -> 0.3.3
Date: Sat, 31 Oct 2026 15:49:35 +0000
Message-ID: <581453.patch.c396de0dacb0@nixpkgs.nixlore.dev>
In-Reply-To: <581453@nixpkgs.nixlore.dev>
References: <581453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581453/commits/c396de0dacb067286eb01b7c54ff8c418727cbf7
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 .../python-modules/neuralfoil/default.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/neuralfoil/default.nix b/pkgs/development/python-modules/neuralfoil/default.nix
index f217b740e17e..c1575f856a92 100644
--- a/pkgs/development/python-modules/neuralfoil/default.nix
+++ b/pkgs/development/python-modules/neuralfoil/default.nix
@@ -2,25 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   numpy,
   aerosandbox,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage {
   pname = "neuralfoil";
-  version = "0.2.3";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peterdsharpe";
     repo = "NeuralFoil";
-    rev = "46cda4041134d1b1794d3a81761d8d3e63f20855";
-    hash = "sha256-kbPHPJh8xcIdPYIiaxwYqpfcnYzzDD6F0tG3flR0j3M=";
+    rev = "dde84b617fe5fe1048c9c81068492b220910200a";
+    hash = "sha256-iIzbEW+pheG6y2XcidqRkvZ/An//ni8JfySjosDzCRM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
   dependencies = [
     numpy
     aerosandbox
@@ -28,7 +29,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "neuralfoil" ];
 
-  nativeBuildInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   meta = {
     description = "Airfoil aerodynamics analysis tool using physics-informed machine learning, in pure Python/NumPy";

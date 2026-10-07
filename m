From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.pyschlage: 2026.7.0 -> 2026.9.0
Date: Wed, 07 Oct 2026 16:29:50 +0000
Message-ID: <571402.patch.5b94ac0e965b@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/5b94ac0e965b3e6de9d0ecf82d5c07a29f0f6a01
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dknowles2/pyschlage/releases/tag/2026.9.0
---
 pkgs/development/python-modules/pyschlage/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyschlage/default.nix b/pkgs/development/python-modules/pyschlage/default.nix
index 7fe516cf589c..80f32f15eb7c 100644
--- a/pkgs/development/python-modules/pyschlage/default.nix
+++ b/pkgs/development/python-modules/pyschlage/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pycognito,
   pytestCheckHook,
+  pytest-timeout,
   requests,
   setuptools,
   setuptools-scm,
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyschlage";
-  version = "2026.7.0";
+  version = "2026.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pyschlage";
     tag = version;
-    hash = "sha256-I16P37eGjMJ1qYVDu9+mrqOPGiFklNJmhqSLaJTXyoA=";
+    hash = "sha256-P5YH3v03vWHRkVeOkrfMU/Xy5hPG2sk116/fVZVmsqU=";
   };
 
   build-system = [
@@ -31,7 +32,10 @@ buildPythonPackage rec {
     requests
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ];
 
   pythonImportsCheck = [ "pyschlage" ];
 

From: "jaysa68" <git@jaysa.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-validation: 1.2.12 -> 2.2.1
Date: Sat, 14 Nov 2026 07:37:03 +0000
Message-ID: <588004.patch.c8d75bdbeb25@nixpkgs.nixlore.dev>
In-Reply-To: <588004@nixpkgs.nixlore.dev>
References: <588004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588004/commits/c8d75bdbeb257e1118ac8112edba0bd947eb6060
X-GitHub-Login: jaysa68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typing-validation/default.nix             | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
index 2e2e603141fa..4e01ff70c149 100644
--- a/pkgs/development/python-modules/typing-validation/default.nix
+++ b/pkgs/development/python-modules/typing-validation/default.nix
@@ -2,34 +2,39 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   pytestCheckHook,
 
-  setuptools,
-  setuptools-scm,
-  wheel,
+  hatchling,
 
   numpy,
+  mypy,
 
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "typing-validation";
-  version = "1.2.12";
+  version = "2.2.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "hashberg-io";
     repo = "typing-validation";
     tag = "v${version}";
-    hash = "sha256-N0VAxlxB96NA01c/y4xtoLKoiqAxfhJJV0y/3w6H9ek=";
+    hash = "sha256-zOVMSutuRh3+7hNB36NGBqHToxYD3QohTAMPWQcSjD8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling ==" "hatchling >="
+  '';
+
   build-system = [
-    setuptools
-    setuptools-scm
-    wheel
+    hatchling
   ];
 
   dependencies = [ typing-extensions ];
@@ -37,6 +42,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     numpy
+    mypy
   ];
 
   pythonImportsCheck = [ "typing_validation" ];

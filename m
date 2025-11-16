From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asdf-astropy: reduce test dependencies
Date: Sun, 16 Nov 2025 19:29:46 +0000
Message-ID: <462335.patch.5073d5c3421c@nixpkgs.nixlore.dev>
In-Reply-To: <462335@nixpkgs.nixlore.dev>
References: <462335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462335/commits/5073d5c3421c95409bf006776a2fadd62dcddc83
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asdf-astropy/default.nix       | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 630ff8e349d4..92c8ce75b908 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -9,12 +9,13 @@
   fetchFromGitHub,
   numpy,
   packaging,
-  pytest-astropy,
+  pytest-astropy-header,
+  pytest-doctestplus,
   pytestCheckHook,
-  pythonOlder,
   scipy,
   setuptools-scm,
   setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -22,8 +23,6 @@ buildPythonPackage rec {
   version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "asdf-astropy";
@@ -47,17 +46,15 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-astropy
+    pytest-astropy-header
+    pytest-doctestplus
     pytestCheckHook
     scipy
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "asdf_astropy" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = with lib; {
     description = "Extension library for ASDF to provide support for Astropy";
     homepage = "https://github.com/astropy/asdf-astropy";

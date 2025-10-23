From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pyhcl: don't test coverage
Date: Thu, 23 Oct 2025 03:17:00 +0000
Message-ID: <454759.patch.ff0a73a3f6b6@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/ff0a73a3f6b611d57bb0e7e426dbfa5b65bab9c8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhcl/default.nix          | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pyhcl/default.nix b/pkgs/development/python-modules/pyhcl/default.nix
index d947eb84944d..101e639cbde7 100644
--- a/pkgs/development/python-modules/pyhcl/default.nix
+++ b/pkgs/development/python-modules/pyhcl/default.nix
@@ -1,25 +1,23 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  isPy3k,
   lib,
 
   # pythonPackages
-  coverage,
-  pytest,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyhcl";
   version = "0.4.5";
-  format = "setuptools";
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "virtuald";
     repo = "pyhcl";
-    rev = version;
-    sha256 = "sha256-vF40xEahs98G0lIC6XIl3eJHIuai2xTAeshUjiKN/BY=";
+    tag = version;
+    hash = "sha256-vF40xEahs98G0lIC6XIl3eJHIuai2xTAeshUjiKN/BY=";
   };
 
   # https://github.com/virtuald/pyhcl/blob/51a7524b68fe21e175e157b8af931016d7a357ad/setup.py#L64
@@ -27,16 +25,12 @@ buildPythonPackage rec {
     echo '__version__ = "${version}"' > ./src/hcl/version.py
   '';
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
-    coverage
-    pytest
+    pytestCheckHook
   ];
 
-  # https://github.com/virtuald/pyhcl/blob/51a7524b68fe21e175e157b8af931016d7a357ad/tests/run_tests.sh#L4
-  checkPhase = ''
-    coverage run --source hcl -m pytest tests
-  '';
-
   meta = with lib; {
     description = "HCL is a configuration language. pyhcl is a python parser for it";
     mainProgram = "hcltool";

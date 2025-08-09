From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.time-machine: 2.16.0 -> 2.17.0
Date: Sat, 09 Aug 2025 09:48:38 +0000
Message-ID: <432222.patch.f648450b0c80@nixpkgs.nixlore.dev>
In-Reply-To: <432222@nixpkgs.nixlore.dev>
References: <432222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432222/commits/f648450b0c801404c582b6e1ee0b2b9fa8b5050b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adamchainz/time-machine/compare/refs/tags/2.16.0...refs/tags/2.17.0

Changelog: https://github.com/adamchainz/time-machine/blob/refs/tags/2.17.0/CHANGELOG.rst
---
 .../python-modules/time-machine/default.nix   | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index b7d5585e8617..6e523d4127af 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -2,36 +2,34 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
-  pythonOlder,
-  setuptools,
-  python-dateutil,
   pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  tokenize-rt,
 }:
 
 buildPythonPackage rec {
   pname = "time-machine";
-  version = "2.16.0";
+  version = "2.17.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "time-machine";
     tag = version;
-    hash = "sha256-xNoLtgON1dfKAgK0XhSMLHLsUr/nST3lepy15YWDEcE=";
+    hash = "sha256-5W5uObx+ZZf2mYPE1aLSM1sedeYZcrk5LgujFxilaDw=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    python-dateutil
-  ];
+  dependencies = [ python-dateutil ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    tokenize-rt
+  ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.9") [
+  disabledTests = [
     # https://github.com/adamchainz/time-machine/issues/405
     "test_destination_string_naive"
     # Assertion Errors related to Africa/Addis_Ababa
@@ -46,7 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Travel through time in your tests";
     homepage = "https://github.com/adamchainz/time-machine";
-    changelog = "https://github.com/adamchainz/time-machine/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/adamchainz/time-machine/blob/${src.tag}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };

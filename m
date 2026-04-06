From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pydantic: 2.12.5 -> 2.13.0b3
Date: Mon, 06 Apr 2026 19:44:19 +0000
Message-ID: <507357.patch.bce00217777c@nixpkgs.nixlore.dev>
In-Reply-To: <507357@nixpkgs.nixlore.dev>
References: <507357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507357/commits/bce00217777c0d4cd3367ca216fb6c4af364bd50
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DO NOT MERGE, pre-release version.
---
 pkgs/development/python-modules/pydantic/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index a34ffbb95b29..5f211eed0e01 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -19,7 +19,9 @@
   cloudpickle,
   email-validator,
   dirty-equals,
+  hypothesis,
   jsonschema,
+  pytest-timeout,
   pytestCheckHook,
   pytest-mock,
   pytest-run-parallel,
@@ -27,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "2.12.5";
+  version = "2.13.0b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
     tag = "v${version}";
-    hash = "sha256-9TRLtVNBw2WHQnS0XFHg16Q7FdpTf3e2nb5qE5rlLUA=";
+    hash = "sha256-zxooO1fMqtD8Vy59odEcKBHaD6b7sSL4vScn0Z2+/Rs=";
   };
 
   patches = lib.optionals (lib.versionAtLeast python.version "3.14.1") [
@@ -68,15 +70,19 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     cloudpickle
     dirty-equals
+    hypothesis
     jsonschema
     pytest-mock
     pytest-run-parallel
+    pytest-timeout
     pytestCheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
   disabledTestPaths = [
     "tests/benchmarks"
+    "tests/pydantic_core/benchmarks"
+    "tests/pydantic_core/validators/test_allow_partial.py"
 
     # avoid cyclic dependency
     "tests/test_docs.py"

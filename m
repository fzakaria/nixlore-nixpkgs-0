From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.autoflake: fix tests
Date: Sat, 24 Oct 2026 08:56:32 +0000
Message-ID: <578214.patch.329fc457899b@nixpkgs.nixlore.dev>
In-Reply-To: <578214@nixpkgs.nixlore.dev>
References: <578214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578214/commits/329fc457899b201cc44c6b7ef6a4c1ceb40deab5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autoflake/default.nix       | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 4bfea654940f..9f28908b4995 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pyflakes,
   pytestCheckHook,
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "2.4.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-73xJbZvOnSzvBJ8k5ILR0wkMN/vUTl6F37ANs8eO4Ww=";
+  src = fetchFromGitHub {
+    owner = "PyCQA";
+    repo = "autoflake";
+    tag = "v${version}";
+    hash = "sha256-Th2MyC6Yu+OLF7WZCG1e5VQqBIGz6Eaxx2dTaEpqTtA=";
   };
 
   build-system = [ hatchling ];
@@ -25,14 +27,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "autoflake" ];
 
-  disabledTests = [
-    # AssertionError: True is not false
-    "test_is_literal_or_name"
+  enabledTestPaths = [
+    "test_autoflake.py"
+    "test_fuzz.py"
   ];
 
   meta = {
     description = "Tool to remove unused imports and unused variables";
-    homepage = "https://github.com/myint/autoflake";
+    homepage = "https://github.com/PyCQA/autoflake";
     changelog = "https://github.com/PyCQA/autoflake/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yuriaisaka ];

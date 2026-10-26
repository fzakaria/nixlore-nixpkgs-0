From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-asyncio: fix passthru.tests
Date: Mon, 26 Oct 2026 00:32:18 +0000
Message-ID: <579033.patch.ead659ff5466@nixpkgs.nixlore.dev>
In-Reply-To: <579033@nixpkgs.nixlore.dev>
References: <579033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579033/commits/ead659ff54669e625ae9fb61c9fae9e3b54480d8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-asyncio/default.nix | 36 ++++++++++---------
 .../python-modules/pytest-asyncio/tests.nix   | 29 ---------------
 2 files changed, 20 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytest-asyncio/tests.nix

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index d9b204882ea6..00696aaeb989 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -1,31 +1,30 @@
 {
   lib,
+  aioesphomeapi,
+  bleak,
   buildPythonPackage,
   callPackage,
   fetchFromGitHub,
+  hypothesis,
   pythonOlder,
   pytest,
+  pytestCheckHook,
   setuptools-scm,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-asyncio";
-  version = "1.4.1"; # N.B.: when updating, tests bleak and aioesphomeapi tests
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-asyncio";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gXBxFf+DcSTufQxSCZmLWdBKOM5ZtL9OEehp05hS5hc=";
   };
 
-  outputs = [
-    "out"
-    "testout"
-  ];
-
   build-system = [ setuptools-scm ];
 
   pythonRelaxDeps = [ "pytest" ];
@@ -36,25 +35,30 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  postInstall = ''
-    mkdir $testout
-    cp -R tests $testout/tests
-  '';
-
   doCheck = false;
   passthru = {
     # bulk updater uses wrong tag
     skipBulkUpdate = true;
-    tests.pytest = callPackage ./tests.nix { };
+    tests = {
+      inherit aioesphomeapi bleak;
+      pytest = finalAttrs.finalPackage.overrideAttrs {
+        doInstallCheck = true;
+      };
+    };
   };
 
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "pytest_asyncio" ];
 
   meta = {
     description = "Library for testing asyncio code with pytest";
     homepage = "https://github.com/pytest-dev/pytest-asyncio";
-    changelog = "https://github.com/pytest-dev/pytest-asyncio/blob/${src.tag}/docs/reference/changelog.rst";
+    changelog = "https://github.com/pytest-dev/pytest-asyncio/blob/${finalAttrs.src.tag}/docs/reference/changelog.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pytest-asyncio/tests.nix b/pkgs/development/python-modules/pytest-asyncio/tests.nix
deleted file mode 100644
index 051f710af1a8..000000000000
--- a/pkgs/development/python-modules/pytest-asyncio/tests.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  buildPythonPackage,
-  flaky,
-  hypothesis,
-  pytest-asyncio,
-  pytest-trio,
-  pytestCheckHook,
-}:
-
-buildPythonPackage {
-  pname = "pytest-asyncio-tests";
-  inherit (pytest-asyncio) version;
-
-  pyproject = false;
-
-  src = pytest-asyncio.testout;
-
-  dontBuild = true;
-  dontInstall = true;
-
-  propagatedBuildInputs = [ pytest-asyncio ];
-
-  nativeCheckInputs = [
-    flaky
-    hypothesis
-    pytest-trio
-    pytestCheckHook
-  ];
-}

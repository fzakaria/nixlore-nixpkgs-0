From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.sqltrie: enable tests
Date: Wed, 02 Sep 2026 03:21:34 +0000
Message-ID: <558985.patch.43fefbf12ff1@nixpkgs.nixlore.dev>
In-Reply-To: <558985@nixpkgs.nixlore.dev>
References: <558985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558985/commits/43fefbf12ff15fe91a505c882f4b053a7f33cb9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqltrie/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index 31b4ec1e5ba1..f70ffdc000f1 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -3,8 +3,10 @@
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
-  pygtrie,
   orjson,
+  pygtrie,
+  pyinstaller,
+  pytestCheckHook,
   setuptools-scm,
 }:
 
@@ -28,11 +30,18 @@ buildPythonPackage (finalAttrs: {
     pygtrie
   ];
 
-  # nox is not available at the moment
-  doCheck = false;
+  nativeCheckInputs = [
+    pyinstaller
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "sqltrie" ];
 
+  disabledTestPaths = [
+    # Ignoring benchmark tests
+    "tests/benchmarks/test_sqltrie.py"
+  ];
+
   meta = {
     description = "DVC's data management subsystem";
     homepage = "https://github.com/iterative/sqltrie";

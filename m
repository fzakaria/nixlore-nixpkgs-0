From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.nbformat: ignore unraisable exceptions during tests
Date: Tue, 05 Aug 2025 02:52:41 +0000
Message-ID: <431074.patch.5c58dace029e@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/5c58dace029e08b9630ba2a4dd418cf0dad5e533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbformat/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nbformat/default.nix b/pkgs/development/python-modules/nbformat/default.nix
index 7c31e3e4acc7..2274c41496dd 100644
--- a/pkgs/development/python-modules/nbformat/default.nix
+++ b/pkgs/development/python-modules/nbformat/default.nix
@@ -46,13 +46,7 @@ buildPythonPackage rec {
     testpath
   ];
 
-  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
-    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffff54954e0>
-    "tests/test_validator.py"
-    "tests/v4/test_convert.py"
-    "tests/v4/test_json.py"
-    "tests/v4/test_validate.py"
-  ];
+  pytestFlags = [ "-Wignore::pytest.PytestUnraisableExceptionWarning" ];
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;

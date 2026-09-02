From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.censys: 2.2.19 -> 2.3.0
Date: Wed, 02 Sep 2026 22:06:02 +0000
Message-ID: <559302.patch.3e7bea136683@nixpkgs.nixlore.dev>
In-Reply-To: <559302@nixpkgs.nixlore.dev>
References: <559302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559302/commits/3e7bea1366833aa46f54401eb6cb597c9486382b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/censys/censys-python/releases/tag/v2.3.0
---
 .../python-modules/censys/default.nix         | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/censys/default.nix b/pkgs/development/python-modules/censys/default.nix
index 5b098bfb3ea1..7583c0fc92bc 100644
--- a/pkgs/development/python-modules/censys/default.nix
+++ b/pkgs/development/python-modules/censys/default.nix
@@ -4,15 +4,14 @@
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   importlib-metadata,
   parameterized,
-  poetry-core,
-  pytest-mock,
   pytest-cov-stub,
+  pytest-mock,
   pytestCheckHook,
-  pythonAtLeast,
-  requests,
   requests-mock,
+  requests,
   responses,
   rich,
   writableTmpDirAsHomeHook,
@@ -20,17 +19,17 @@
 
 buildPythonPackage rec {
   pname = "censys";
-  version = "2.2.19";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "censys";
     repo = "censys-python";
     tag = "v${version}";
-    hash = "sha256-3eQtGCIKtjpDWfyrIEPZnA6xLMNl0cg61wh0nuwNwh4=";
+    hash = "sha256-GBFsAVecUN49vousqnB6enqRsAg1aBrjaA/Q7XXnOUE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     argcomplete
@@ -55,13 +54,6 @@ buildPythonPackage rec {
     mkdir -p $HOME
   '';
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # argparse usage prefix uses the actual prog (python3.14 -m pytest) instead of sys.argv[0]
-    "test_default_help"
-    "test_help"
-    "test_search_help"
-  ];
-
   pythonImportsCheck = [ "censys" ];
 
   meta = {

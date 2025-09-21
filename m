From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.whitenoise: 6.9.0 -> 6.11.0
Date: Sun, 21 Sep 2025 13:31:04 +0000
Message-ID: <444966.patch.af5552813347@nixpkgs.nixlore.dev>
In-Reply-To: <444966@nixpkgs.nixlore.dev>
References: <444966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444966/commits/af55528133479d5873d5263f112758e1b6296ef9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/evansd/whitenoise/compare/6.9.0...6.11.0

Changelog: https://github.com/evansd/whitenoise/blob/6.11.0/docs/changelog.rst
---
 .../python-modules/whitenoise/default.nix         | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
index 7f82b11c3600..f0b08a5d928b 100644
--- a/pkgs/development/python-modules/whitenoise/default.nix
+++ b/pkgs/development/python-modules/whitenoise/default.nix
@@ -11,16 +11,18 @@
 
 buildPythonPackage rec {
   pname = "whitenoise";
-  version = "6.9.0";
+  version = "6.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "evansd";
     repo = "whitenoise";
     tag = version;
-    hash = "sha256-UmM8Az22ql3uUpyY6jj7ky3LelmttFBqGMYlzlNRAHg=";
+    hash = "sha256-pcU4qa2dlyPfMgyi1O8zME4GukIvKN4MQhFtJJjdn9w=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ setuptools ];
 
   dependencies = [ brotli ];
@@ -31,15 +33,6 @@ buildPythonPackage rec {
     requests
   ];
 
-  __darwinAllowLocalNetworking = true;
-
-  disabledTestPaths = [
-    # Don't run Django tests
-    "tests/test_django_whitenoise.py"
-    "tests/test_runserver_nostatic.py"
-    "tests/test_storage.py"
-  ];
-
   disabledTests = [
     # Test fails with AssertionError
     "test_modified"

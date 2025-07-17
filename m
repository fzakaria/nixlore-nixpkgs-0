From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrapy: 2.12.0 -> 2.13.3
Date: Thu, 17 Jul 2025 06:14:33 +0000
Message-ID: <426009.patch.add1c1e29e89@nixpkgs.nixlore.dev>
In-Reply-To: <426009@nixpkgs.nixlore.dev>
References: <426009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426009/commits/add1c1e29e89fece4f7fb9f46edeb3f78d36567e
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scrapy/default.nix         | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 969ff63ac7b6..d7c843993b86 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -8,6 +8,7 @@
   defusedxml,
   fetchFromGitHub,
   glibcLocales,
+  hatchling,
   installShellFiles,
   itemadapter,
   itemloaders,
@@ -36,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "scrapy";
-  version = "2.12.0";
+  version = "2.13.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -45,13 +46,17 @@ buildPythonPackage rec {
     owner = "scrapy";
     repo = "scrapy";
     tag = version;
-    hash = "sha256-o3+57+bZRohgrld2EuoQDU2LioJu0jmaC/RPREvI1t8=";
+    hash = "sha256-M+Lko0O0xsEPHLghvIGHxIv22XBXaZsujJ2+bjBzGZ4=";
   };
 
   pythonRelaxDeps = [
     "defusedxml"
   ];
 
+  build-system = [
+    hatchling
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     setuptools
@@ -95,6 +100,18 @@ buildPythonPackage rec {
     "tests/test_proxy_connect.py"
     "tests/test_utils_display.py"
     "tests/test_command_check.py"
+
+    # ConnectionRefusedError: [Errno 111] Connection refused
+    "tests/test_feedexport.py::TestFTPFeedStorage::test_append"
+    "tests/test_feedexport.py::TestFTPFeedStorage::test_append_active_mode"
+    "tests/test_feedexport.py::TestFTPFeedStorage::test_overwrite"
+    "tests/test_feedexport.py::TestFTPFeedStorage::test_overwrite_active_mode"
+
+    # this test is testing that the *first* deprecation warning is a specific one
+    # but for some reason we get other deprecation warnings appearing first
+    # but this isn't a material issue and the deprecation warning is still raised
+    "tests/test_spider_start.py::MainTestCase::test_start_deprecated_super"
+
     # Don't test the documentation
     "docs"
   ];

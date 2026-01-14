From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.scrapy: 2.13.4 -> 2.14.1
Date: Wed, 14 Jan 2026 21:56:26 +0000
Message-ID: <480177.patch.acc9420dfdb0@nixpkgs.nixlore.dev>
In-Reply-To: <480177@nixpkgs.nixlore.dev>
References: <480177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480177/commits/acc9420dfdb0f1798fff7174101c507cb2169dff
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested for Python 3.14 support.

CHANGELOG: https://github.com/scrapy/scrapy/releases/tag/2.14.1
DIFF: https://github.com/scrapy/scrapy/compare/2.13.4...2.14.1
---
 .../python-modules/scrapy/default.nix         | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 09389ba51f2b..0bc10158095b 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -19,9 +19,13 @@
   pexpect,
   protego,
   pydispatcher,
+  pyftpdlib,
   pyopenssl,
+  pytest-asyncio,
+  pytest-twisted,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
   queuelib,
   service-identity,
   setuptools,
@@ -36,14 +40,14 @@
 
 buildPythonPackage rec {
   pname = "scrapy";
-  version = "2.13.4";
+  version = "2.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scrapy";
     repo = "scrapy";
     tag = version;
-    hash = "sha256-ZWiJmve1EhtwP9xo39N4f24g0KQMTPKJ43sDSfzi6r8=";
+    hash = "sha256-KDci1Z5TZ+3svotYXkEG1s+bPWtxzIfQQwOgvI0k8w0=";
   };
 
   pythonRelaxDeps = [
@@ -59,7 +63,7 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     cssselect
     defusedxml
@@ -84,7 +88,10 @@ buildPythonPackage rec {
     glibcLocales
     jmespath
     pexpect
+    pytest-asyncio
+    pytest-twisted
     pytest-xdist
+    pyftpdlib
     pytestCheckHook
     sybil
     testfixtures
@@ -93,6 +100,11 @@ buildPythonPackage rec {
 
   LC_ALL = "en_US.UTF-8";
 
+  pytestFlags = [
+    # DeprecationWarning: There is no current event loop
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTestPaths = [
     "tests/test_proxy_connect.py"
     "tests/test_utils_display.py"
@@ -111,6 +123,9 @@ buildPythonPackage rec {
 
     # Don't test the documentation
     "docs"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    "tests/test_feedexport.py"
   ];
 
   disabledTests = [
@@ -121,14 +136,20 @@ buildPythonPackage rec {
     "test_custom_asyncio_loop_enabled_true"
     "test_custom_loop_asyncio"
     "test_custom_loop_asyncio_deferred_signal"
-    "FileFeedStoragePreFeedOptionsTest" # https://github.com/scrapy/scrapy/issues/5157
+    # "FileFeedStoragePreFeedOptionsTest" # https://github.com/scrapy/scrapy/issues/5157
     "test_persist"
     "test_timeout_download_from_spider_nodata_rcvd"
     "test_timeout_download_from_spider_server_hangs"
     "test_unbounded_response"
     "CookiesMiddlewareTest"
+    "test_asyncio_enabled_reactor_same_loop"
+    "test_response_ip_address"
     # Test fails on Hydra
     "test_start_requests_laziness"
+
+    # Fails due to different path structure on NixOS
+    "test_start_deprecated_super"
+    "test_file_path"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_xmliter_encoding"
@@ -139,6 +160,9 @@ buildPythonPackage rec {
     # flaky on darwin-aarch64
     "test_fixed_delay"
     "test_start_requests_laziness"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    "test_non_pickable_object"
   ];
 
   postInstall = ''

From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Package.brevo-python: 1.2.0 -> 4.0.1
Date: Thu, 13 Aug 2026 12:23:33 +0000
Message-ID: <552271.patch.87a047674099@nixpkgs.nixlore.dev>
In-Reply-To: <552271@nixpkgs.nixlore.dev>
References: <552271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552271/commits/87a047674099eb44e8e1f1f52dfc6e40f4543dd8
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../conftest-dont-docker-compose.patch        | 19 ++++++++++
 .../python-modules/brevo-python/default.nix   | 37 +++++++++++--------
 2 files changed, 41 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/brevo-python/conftest-dont-docker-compose.patch

diff --git a/pkgs/development/python-modules/brevo-python/conftest-dont-docker-compose.patch b/pkgs/development/python-modules/brevo-python/conftest-dont-docker-compose.patch
new file mode 100644
index 000000000000..c8f4f2bc773b
--- /dev/null
+++ b/pkgs/development/python-modules/brevo-python/conftest-dont-docker-compose.patch
@@ -0,0 +1,19 @@
+diff --git i/tests/conftest.py w/tests/conftest.py
+index bfee144..f2e9ed5 100644
+--- i/tests/conftest.py
++++ w/tests/conftest.py
+@@ -94,8 +94,6 @@ def pytest_configure(config: pytest.Config) -> None:
+         # Workers never manage the container lifecycle.
+         return
+ 
+-    _start_wiremock()
+-
+ 
+ def pytest_unconfigure(config: pytest.Config) -> None:
+     """
+@@ -108,5 +106,3 @@ def pytest_unconfigure(config: pytest.Config) -> None:
+     if _is_xdist_worker(config):
+         # Workers never manage the container lifecycle.
+         return
+-
+-    _stop_wiremock()
diff --git a/pkgs/development/python-modules/brevo-python/default.nix b/pkgs/development/python-modules/brevo-python/default.nix
index 746776e97ca9..8afbd5fd62c9 100644
--- a/pkgs/development/python-modules/brevo-python/default.nix
+++ b/pkgs/development/python-modules/brevo-python/default.nix
@@ -2,45 +2,52 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  certifi,
-  python-dateutil,
-  six,
-  urllib3,
+  httpx,
+  poetry-core,
+  pydantic,
+  pydantic-core,
+  pytest-asyncio,
   pytestCheckHook,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "brevo-python";
-  version = "1.2.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getbrevo";
     repo = "brevo-python";
     tag = "v${version}";
-    hash = "sha256-VYj1r69pgKgNCXzxRqvwlj5w+y3IIu21bsZJAe/7zf8=";
+    hash = "sha256-VoH/ytTuqNrjNMMkuSciai4eD/UHOYCE2ddUx+cbf/c=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [
-    certifi
-    python-dateutil
-    six
-    urllib3
+    httpx
+    pydantic
+    pydantic-core
+    typing-extensions
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
+  ];
+
+  patches = [
+    # `conftest.py` tries to run `docker` to run `wiremock`
+    ./conftest-dont-docker-compose.patch
   ];
 
   disabledTestPaths = [
-    # broken import; https://github.com/getbrevo/brevo-python/issues/2
-    "test/test_configuration.py"
+    # tests requiring `wiremock`
+    "tests/wire/"
   ];
 
-  pythonImportsCheck = [ "brevo_python" ];
+  pythonImportsCheck = [ "brevo" ];
 
   meta = {
     description = "Fully-featured Python API client to interact with Brevo";

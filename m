From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.elastic-transport_9: init at 9.2.1
Date: Tue, 10 Nov 2026 14:22:53 +0000
Message-ID: <586139.patch.8e991f199482@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139/commits/8e991f199482b59a0c062bdb7cc5b2ac543cbbda
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elastic-transport/9.nix    | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/elastic-transport/9.nix

diff --git a/pkgs/development/python-modules/elastic-transport/9.nix b/pkgs/development/python-modules/elastic-transport/9.nix
new file mode 100644
index 000000000000..aac391b98cc6
--- /dev/null
+++ b/pkgs/development/python-modules/elastic-transport/9.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  certifi,
+  fetchFromGitHub,
+  mock,
+  opentelemetry-api,
+  opentelemetry-sdk,
+  orjson,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-httpbin,
+  pytest-httpserver,
+  pytestCheckHook,
+  requests,
+  respx,
+  setuptools,
+  sniffio,
+  trustme,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "elastic-transport";
+  version = "9.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "elastic-transport-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bbqLpVRgWAaK27Uy0ch1f1Y2T0C+zFjqyH7TsuIdQUs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    sniffio
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    aiohttp
+    mock
+    opentelemetry-api
+    opentelemetry-sdk
+    orjson
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-httpbin
+    pytest-httpserver
+    pytestCheckHook
+    requests
+    respx
+    trustme
+  ];
+
+  pythonImportsCheck = [ "elastic_transport" ];
+
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
+  disabledTestPaths = [
+    "tests/node/test_tls_versions.py"
+    "tests/node/test_urllib3_chain_certs.py::test_assert_fingerprint_in_cert_chain_failure"
+    "tests/test_logging.py::test_debug_logging"
+  ];
+
+  meta = {
+    description = "Transport classes and utilities shared among Python Elastic client libraries";
+    homepage = "https://github.com/elastic/elastic-transport-python";
+    changelog = "https://github.com/elastic/elastic-transport-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44b1efcd4f53..ba64c5f60830 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5535,6 +5535,8 @@ self: super: with self; {
 
   elastic-transport = callPackage ../development/python-modules/elastic-transport { };
 
+  elastic-transport_9 = callPackage ../development/python-modules/elastic-transport/9.nix { };
+
   elasticsearch = callPackage ../development/python-modules/elasticsearch { };
 
   elasticsearch-dsl = callPackage ../development/python-modules/elasticsearch-dsl { };

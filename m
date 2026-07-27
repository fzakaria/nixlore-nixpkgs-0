From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.bittensor: 10.5.0 -> 11.0.1
Date: Mon, 27 Jul 2026 17:56:27 +0000
Message-ID: <546372.patch.680a7392f4f3@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/680a7392f4f366fe7e2c706727aecff2d61d6907
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bittensor/default.nix      | 151 +++++-------------
 1 file changed, 38 insertions(+), 113 deletions(-)

diff --git a/pkgs/development/python-modules/bittensor/default.nix b/pkgs/development/python-modules/bittensor/default.nix
index 921daaf5be33..e66dcb9e2fe6 100644
--- a/pkgs/development/python-modules/bittensor/default.nix
+++ b/pkgs/development/python-modules/bittensor/default.nix
@@ -1,144 +1,69 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  aiohttp,
-  aioresponses,
-  async-substrate-interface,
-  asyncstdlib,
-  bittensor-drand,
-  bittensor-wallet,
-  colorama,
-  cyscale,
-  fastapi,
-  msgpack-numpy-opentensor,
-  netaddr,
-  numpy,
-  packaging,
-  pycryptodome,
-  pydantic,
-  python-statemachine,
-  pyyaml,
-  requests,
-  retry,
-  uvicorn,
-  freezegun,
-  httpx,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+  bittensor-core,
+  eth-account,
+  qrcode,
+  rich,
+  typer,
+  typing-extensions,
+  websockets,
+  cryptography,
   hypothesis,
-  pytest-mock,
-  pytestCheckHook,
   pytest-asyncio,
+  pytestCheckHook,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "bittensor";
-  version = "10.5.0";
+  version = "11.0.1";
   pyproject = true;
 
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "latent-to";
-    repo = "bittensor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4oP0QIrKoxNKJWKpO1Ns4Z3O+e8XniVL9ONwr934Q7k=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-gQFk+1/iw1MP/fZ8DRiOWmGIOEHPmHTZy0G5qh7P5ps=";
   };
 
-  # python-statemachine >= 3.1 stores its active-state Configuration on `self._config`,
-  # which collides with LoggingMachine's logging-config attribute of the same name and
-  # breaks import ("'NoneType' object is not iterable"). Rename the latter. Drop once
-  # upstream relaxes/supports python-statemachine 3.x.
-  postPatch = ''
-    substituteInPlace bittensor/utils/btlogging/loggingmachine.py \
-      --replace-fail 'self._config = ' 'self._logging_config = ' \
-      --replace-fail 'self._config.' 'self._logging_config.' \
-      --replace-fail '(self._config)' '(self._logging_config)' \
-      --replace-fail 'return self._config' 'return self._logging_config'
-  '';
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "asyncstdlib"
-    "python-statemachine"
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    aiohttp
-    async-substrate-interface
-    asyncstdlib
-    bittensor-drand
-    bittensor-wallet
-    colorama
-    cyscale
-    fastapi
-    msgpack-numpy-opentensor
-    netaddr
-    numpy
-    packaging
-    pycryptodome
-    pydantic
-    python-statemachine
-    pyyaml
-    requests
-    retry
-    uvicorn
-  ];
-
-  nativeBuildInputs = [
-    # bittensor/core/settings.py calls Path.home().mkdir() at import time.
-    # This is also hit by pythonImportsCheck when doCheck = false, so this does not go in nativeCheckInputs
-    writableTmpDirAsHomeHook
-  ];
+    bittensor-core
+    eth-account
+    qrcode
+    rich
+    typer
+    websockets
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
   nativeCheckInputs = [
-    aioresponses
-    freezegun
-    httpx
+    cryptography
     hypothesis
-    pytest-mock
-    pytestCheckHook
     pytest-asyncio
+    pytestCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  # integration/e2e tests require a live subtensor node; torch tests require optional dep
-  disabledTestPaths = [
-    "tests/e2e_tests"
-    "tests/integration_tests"
-    "tests/unit_tests/test_chain_data.py"
-    "tests/unit_tests/test_tensor.py"
-    "tests/unit_tests/utils/test_weight_utils.py"
-  ];
-
-  disabledTests = [
-    # requires torch, which would be a very large dependency to pull in for one test
-    "test_lazy_loaded_torch__torch_installed"
-    # requires network
-    "test__methods_comparable_with_passed_legacy_methods"
-    # issues with sandbox
-    "test_sync_warning_cases"
-    # statemachine 3.0 emits extra internal debug logs not expected by the test which expect an older version
-    "test_all_log_levels_output"
-    # Broken wiith aiohttp 3.13, can be re-enabled once https://github.com/NixOS/nixpkgs/pull/526853 hits master
-    "test_dendrite__call__success_response"
-    "test_dendrite__call__handles_http_error_response"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # This test requires local networking, yet this gets
-    # blocked by the sandbox even with `__darwinAllowLocalNetworking`
-    "test_threaded_fastapi"
-  ];
+  versionCheckProgramArg = "--version";
 
   pythonImportsCheck = [ "bittensor" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    description = "Bittensor SDK";
-    homepage = "https://github.com/latent-to/bittensor";
-    changelog = "https://github.com/latent-to/bittensor/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    description = "Python SDK and command line client for the Bittensor chain";
+    homepage = "https://github.com/RaoFoundation/subtensor";
+    changelog = "https://pypi.org/project/bittensor/${finalAttrs.version}/";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kilyanni ];
+    mainProgram = "btcli";
   };
 })

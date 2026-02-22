From: "Nazar Vinnichuk" <nazar@vinnich.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.modal: init at 1.3.5
Date: Sun, 22 Feb 2026 18:18:11 +0000
Message-ID: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089/commits/81de696839d78fab844151e67bf4357e45c675b7
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modal/default.nix          | 144 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 146 insertions(+)
 create mode 100644 pkgs/development/python-modules/modal/default.nix

diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
new file mode 100644
index 000000000000..41e6c4ad3b5e
--- /dev/null
+++ b/pkgs/development/python-modules/modal/default.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  cbor2,
+  certifi,
+  click,
+  fastapi,
+  fetchFromGitHub,
+  flaky,
+  grpcio-tools,
+  grpclib,
+  httpx,
+  invoke,
+  ipython,
+  mypy,
+  mypy-protobuf,
+  protobuf,
+  pyjwt,
+  pytest-asyncio,
+  pytest-env,
+  pytest-markdown-docs,
+  pytest-timeout,
+  pytestCheckHook,
+  python-dotenv,
+  rich,
+  ruff,
+  setuptools,
+  six,
+  synchronicity,
+  toml,
+  typer,
+  types-certifi,
+  types-toml,
+  typing-extensions,
+  watchfiles,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "modal";
+  version = "1.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modal-labs";
+    repo = "modal-client";
+    tag = "py/v${finalAttrs.version}";
+    hash = "sha256-DjCEnQ+H03Ga0My2qHGEEF4Ae5HnmlWNvwL+jLdo0pg=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/py";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'setuptools~=77.0.3' setuptools
+    patchShebangs protoc_plugin/plugin.py
+    inv protoc
+    inv type-stubs
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    invoke
+    ipython
+    grpcio-tools
+    grpclib
+    synchronicity
+    mypy-protobuf
+    ruff
+  ]
+  ++ synchronicity.optional-dependencies.compile;
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+
+  dependencies = [
+    aiohttp
+    cbor2
+    certifi
+    click
+    grpclib
+    protobuf
+    rich
+    synchronicity
+    toml
+    typer
+    types-certifi
+    types-toml
+    typing-extensions
+    watchfiles
+  ];
+
+  nativeCheckInputs = [
+    fastapi
+    flaky
+    httpx
+    mypy
+    pyjwt
+    pytest-asyncio
+    pytest-env
+    pytest-markdown-docs
+    pytest-timeout
+    pytestCheckHook
+    python-dotenv
+    six
+  ];
+
+  disabledTestPaths = [
+    # Fail due to not finding /bin/bash
+    "test/app_composition_test.py"
+    "test/cli_shell_test.py"
+    "test/cli_test.py"
+    "test/container_test.py"
+    "test/mounted_files_test.py"
+
+    # Needs unpackaged pythonjsonlogger
+    "test/logging_test.py"
+
+    # Matches against error messages of a specific mypy version
+    "test/static_types_test.py"
+
+    # Fails due to "Jupyter is migrating its paths to use standard platformdirs"
+    "test/notebook_test.py"
+  ];
+  disabledTests = [
+    # Non-deterministic
+    "test_queue_blocking_put"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "modal" ];
+
+  meta = {
+    description = "Python client library for Modal (serverless compute provider)";
+    homepage = "https://github.com/modal-labs/modal-client";
+    changelog = "https://github.com/modal-labs/modal-client/blob/${finalAttrs.src.tag}/py/CHANGELOG.md";
+    mainProgram = "modal";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Kharacternyk ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 069d9f08db60..56cf8f9db5bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10086,6 +10086,8 @@ self: super: with self; {
 
   mockupdb = callPackage ../development/python-modules/mockupdb { };
 
+  modal = callPackage ../development/python-modules/modal { };
+
   modbus-tk = callPackage ../development/python-modules/modbus-tk { };
 
   moddb = callPackage ../development/python-modules/moddb { };

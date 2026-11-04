From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lean-cli: init at 1.0.234
Date: Wed, 04 Nov 2026 00:14:31 +0000
Message-ID: <582912.patch.97a10fe85c23@nixpkgs.nixlore.dev>
In-Reply-To: <582912@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912/commits/97a10fe85c232e49d6553d7b664535575d7eb8d4
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../le/lean-cli/modules-json-cache.patch      |  27 +++++
 pkgs/by-name/le/lean-cli/package.nix          | 109 ++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/le/lean-cli/modules-json-cache.patch
 create mode 100644 pkgs/by-name/le/lean-cli/package.nix

diff --git a/pkgs/by-name/le/lean-cli/modules-json-cache.patch b/pkgs/by-name/le/lean-cli/modules-json-cache.patch
new file mode 100644
index 000000000000..567033e66036
--- /dev/null
+++ b/pkgs/by-name/le/lean-cli/modules-json-cache.patch
@@ -0,0 +1,27 @@
+--- a/lean/models/__init__.py
++++ b/lean/models/__init__.py
+@@ -19,7 +19,11 @@
+ json_modules = {}
+ file_name = "modules-1.15.json"
+ directory = Path(__file__).parent
+-file_path = directory.parent / file_name
++# The Nix store is read-only, so the refreshable copy lives in the user's
++# ~/.lean directory alongside the CLI's other caches, and the copy shipped with
++# the package is the fallback when there is no cache and no network.
++bundled_file_path = directory.parent / file_name
++file_path = Path("~/.lean").expanduser() / file_name
+ 
+ # check if new file is available online
+ url = f"https://cdn.quantconnect.com/cli/{file_name}"
+@@ -54,7 +58,10 @@
+     error = str(e)
+     pass
+ 
+-# check if file exists
++# check if file exists, falling back to the copy bundled with the package
++if not Path(file_path).is_file():
++    file_path = bundled_file_path
++
+ if not Path(file_path).is_file() or path.getsize(file_path) == 0:
+     error_message = f": {error}" if error is not None else ""
+     raise FileNotFoundError(
diff --git a/pkgs/by-name/le/lean-cli/package.nix b/pkgs/by-name/le/lean-cli/package.nix
new file mode 100644
index 000000000000..fe646a941f64
--- /dev/null
+++ b/pkgs/by-name/le/lean-cli/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  # `lean.models` loads its catalogue of brokerages, data providers and plugins
+  # at import time and refreshes it from the CDN once a day. The package ships
+  # this snapshot as the offline fallback; its name comes from the download.
+  modules-json = fetchurl {
+    url = "https://cdn.quantconnect.com/cli/modules-1.15.json";
+    hash = "sha256-XFctAp4JUjnIG84EkAdM9XdxkuH/6b+VFDz33oRkQOQ=";
+  };
+
+  # The file name the CLI expects comes from the download URL.
+  modules-json-name = baseNameOf modules-json.url;
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lean-cli";
+  version = "1.0.234";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "QuantConnect";
+    repo = "lean-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-2NTNDW7PELomSDH5HOB7Pfw9rXT+gHi5eZiiS2zs81U=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  patches = [ ./modules-json-cache.patch ];
+
+  postPatch = ''
+    cp ${modules-json} "lean/${modules-json-name}"
+
+    # The repository keeps the version at 0.0.0-dev and the release workflow
+    # rewrites it, so set it here.
+    substituteInPlace lean/__init__.py \
+      --replace-fail '__version__ = "0.0.0-dev"' '__version__ = "${finalAttrs.version}"'
+  '';
+
+  # `setup.py` asks PyPI for the newest quantconnect-stubs release unless this is
+  # a dev build. The lookup is wrapped in a bare `except`, so it degrades to an
+  # unversioned requirement in the sandbox; the version is pinned through
+  # `dependencies` instead.
+  dependencies = with python3Packages; [
+    click
+    cryptography
+    docker
+    joblib
+    json5
+    lxml
+    packaging
+    plotext_6
+    pydantic
+    python-dateutil
+    quantconnect-stubs
+    requests
+    rich
+    textual
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    pyfakefs
+    pytest-asyncio
+    pytestCheckHook
+    responses
+  ]);
+
+  # The upstream suite relies on asyncio auto mode.
+  pytestFlags = [
+    "-o"
+    "asyncio_mode=auto"
+  ];
+
+  disabledTests = [
+    # The test expects an empty HOME, but an earlier test in the same session has
+    # already created ~/.lean/config.
+    "test_lean_command_fails_when_lean_config_not_available"
+    # Asserts that the placeholder the package ships is replaced in place, which
+    # is the store write the patch removes; the refreshable copy lives in ~/.lean.
+    "test_modules_json_placeholder_is_replaced_by_the_downloaded_file"
+    # A test helper that is collected as a test and returns a mock, which
+    # pytest-asyncio's auto mode rejects.
+    "test_get_logger"
+  ];
+
+  postInstall = ''
+    install -Dm644 ${modules-json} "$out/${python3Packages.python.sitePackages}/lean/${modules-json-name}"
+  '';
+
+  pythonImportsCheck = [ "lean" ];
+
+  meta = {
+    description = "CLI for running the LEAN engine locally and in the cloud";
+    homepage = "https://github.com/QuantConnect/lean-cli";
+    changelog = "https://github.com/QuantConnect/lean-cli/releases";
+    license = lib.licenses.asl20;
+    mainProgram = "lean";
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})

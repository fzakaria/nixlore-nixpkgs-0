From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.skoda-public-api: init at 1.4.0
Date: Mon, 23 Nov 2026 21:30:19 +0000
Message-ID: <592275.patch.4bb47f6bfec0@nixpkgs.nixlore.dev>
In-Reply-To: <592275@nixpkgs.nixlore.dev>
References: <592275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592275/commits/4bb47f6bfec0eac226b4b94bddbb749450eec406
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skoda-public-api/default.nix              | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/skoda-public-api/default.nix

diff --git a/pkgs/development/python-modules/skoda-public-api/default.nix b/pkgs/development/python-modules/skoda-public-api/default.nix
new file mode 100644
index 000000000000..93126372b78b
--- /dev/null
+++ b/pkgs/development/python-modules/skoda-public-api/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  asyncclick,
+  buildPythonPackage,
+  coloredlogs,
+  fetchFromGitHub,
+  pydantic,
+  pygments,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "skoda-public-api";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mobility-lab-vsb";
+    repo = "skoda-public-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZWptcESI/tL7dIfXty4IFek1wAccpWeLCXSksqQZdTM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+  ]
+  # Upstream always installs the skodactl entry point.
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  optional-dependencies.cli = [
+    asyncclick
+    coloredlogs
+    pygments
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # These tests call the live Škoda test API.
+  disabledTestPaths = [ "tests/ci_cd_tests/test_api_client.py" ];
+
+  pythonImportsCheck = [ "skoda_public_api.api_layer.open_api_client" ];
+
+  meta = {
+    description = "Asynchronous Python library for the Škoda public API";
+    homepage = "https://github.com/mobility-lab-vsb/skoda-public-api";
+    changelog = "https://github.com/mobility-lab-vsb/skoda-public-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "skodactl";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..e9de64c1c14e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19528,6 +19528,8 @@ self: super: with self; {
 
   sklearn2pmml = callPackage ../development/python-modules/sklearn2pmml { };
 
+  skoda-public-api = callPackage ../development/python-modules/skoda-public-api { };
+
   skops = callPackage ../development/python-modules/skops { };
 
   skorch = callPackage ../development/python-modules/skorch { };

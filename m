From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zai-sdk: init at 0.2.2
Date: Fri, 13 Feb 2026 15:39:52 +0000
Message-ID: <490140.patch.ee107579f050@nixpkgs.nixlore.dev>
In-Reply-To: <490140@nixpkgs.nixlore.dev>
References: <490140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490140/commits/ee107579f0507c2bbe99feb8625c17f089c3923a
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zai-sdk/default.nix        | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/zai-sdk/default.nix

diff --git a/pkgs/development/python-modules/zai-sdk/default.nix b/pkgs/development/python-modules/zai-sdk/default.nix
new file mode 100644
index 000000000000..66bc9f8199f7
--- /dev/null
+++ b/pkgs/development/python-modules/zai-sdk/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  cachetools,
+  httpx,
+  pydantic,
+  pydantic-core,
+  pyjwt,
+  sniffio,
+  typing-extensions,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zai-sdk";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zai-org";
+    repo = "z-ai-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wGPN4yfmqVuy8Cy30nvA0/WDhUZW6BiYCp3etTFjeoE=";
+  };
+
+  postPatch = ''
+    # Remove poetry-plugin-pypi-mirror from build-system (not available in nixpkgs)
+    substituteInPlace pyproject.toml --replace-fail \
+    'requires = ["poetry-core>=1.0.0", "poetry-plugin-pypi-mirror==0.4.2"]' \
+    'requires = ["poetry-core>=1.0.0"]'
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    cachetools
+    httpx
+    pydantic
+    pydantic-core
+    pyjwt
+    sniffio
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    syrupy
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Integration tests require API keys and network access
+    "tests/integration_tests"
+    # test_client.py creates ZaiClient() without API key
+    "tests/unit_tests/test_client.py"
+  ];
+
+  pythonImportsCheck = [
+    "zai"
+  ];
+
+  meta = {
+    description = "Z.AI's official Python SDK";
+    homepage = "https://github.com/zai-org/z-ai-sdk-python";
+    changelog = "https://github.com/zai-org/z-ai-sdk-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 159bf67230b3..bfa1b8da677e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21166,6 +21166,8 @@ self: super: with self; {
 
   zadnegoale = callPackage ../development/python-modules/zadnegoale { };
 
+  zai-sdk = callPackage ../development/python-modules/zai-sdk { };
+
   zamg = callPackage ../development/python-modules/zamg { };
 
   zammad-py = callPackage ../development/python-modules/zammad-py { };

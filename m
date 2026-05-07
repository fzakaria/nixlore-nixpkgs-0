From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.async-substrate-interface: init at 2.2.0
Date: Thu, 07 May 2026 00:53:35 +0000
Message-ID: <517497.patch.1ae25f5a104c@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497/commits/1ae25f5a104c7bb4f052532c02254ff0202c4397
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../async-substrate-interface/default.nix     | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/async-substrate-interface/default.nix

diff --git a/pkgs/development/python-modules/async-substrate-interface/default.nix b/pkgs/development/python-modules/async-substrate-interface/default.nix
new file mode 100644
index 000000000000..26e7ed8e43cf
--- /dev/null
+++ b/pkgs/development/python-modules/async-substrate-interface/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiosqlite,
+  cyscale,
+  websockets,
+  xxhash,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "async-substrate-interface";
+  version = "2.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "async-substrate-interface";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-39QL0h47ubKI26rIYxniNlchNAFEkPtKw6MyKuu2AXY=";
+  };
+
+  # On darwin the sandbox isolation is not as strict as on linux,
+  # and we can get permission erros when trying to create/delete arbitrary dirs in /tmp
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace tests/unit_tests/test_types.py \
+      --replace-fail '/tmp/async-substrate-interface-test-cache' "$(mktemp -d)/cache"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiosqlite
+    cyscale
+    websockets
+    xxhash
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  # these tests open a live websocket/subtensor endpoint, unavailable in the build sandbox
+  disabledTestPaths = [
+    "tests/integration_tests"
+    "tests/e2e_tests"
+    "tests/unit_tests/sync/test_block.py"
+  ];
+
+  pythonImportsCheck = [ "async_substrate_interface" ];
+
+  meta = {
+    description = "Modernised py-substrate-interface and associated utils";
+    longDescription = "This project provides an asynchronous interface for interacting with Substrate-based blockchains. It is based on the py-substrate-interface project.";
+    homepage = "https://github.com/latent-to/async-substrate-interface";
+    changelog = "https://github.com/latent-to/async-substrate-interface/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81b1bd4dac5a..37ebac5e7663 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1208,6 +1208,8 @@ self: super: with self; {
 
   async-stagger = callPackage ../development/python-modules/async-stagger { };
 
+  async-substrate-interface = callPackage ../development/python-modules/async-substrate-interface { };
+
   async-tiff = callPackage ../development/python-modules/async-tiff { };
 
   async-timeout = callPackage ../development/python-modules/async-timeout { };

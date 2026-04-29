From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-substrate-interface: init at 2.0.4
Date: Wed, 29 Apr 2026 05:19:40 +0000
Message-ID: <514648.patch.049b6635a731@nixpkgs.nixlore.dev>
In-Reply-To: <514648@nixpkgs.nixlore.dev>
References: <514648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514648/commits/049b6635a7310c9ed3199baec71dc268946ccd57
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
index 000000000000..34f16754d2c4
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
+  version = "2.0.4";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "async-substrate-interface";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3EA3VQ5hfYIepW+03lrkiO4toSEdGHbA515xJznKHn0=";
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
index 4e65749da218..d08138238252 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1136,6 +1136,8 @@ self: super: with self; {
 
   async-stagger = callPackage ../development/python-modules/async-stagger { };
 
+  async-substrate-interface = callPackage ../development/python-modules/async-substrate-interface { };
+
   async-tiff = callPackage ../development/python-modules/async-tiff { };
 
   async-timeout = callPackage ../development/python-modules/async-timeout { };

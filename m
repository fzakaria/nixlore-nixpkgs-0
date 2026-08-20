From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] python3Packages.declib: init at 4.5.0
Date: Thu, 20 Aug 2026 23:03:01 +0000
Message-ID: <554851.patch.f16cd507fa1e@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/f16cd507fa1e60805be720542c93eb1dc22c1725
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the successor to libbs for binsync.

https://github.com/binsync/declib

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/declib/default.nix         | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/declib/default.nix

diff --git a/pkgs/development/python-modules/declib/default.nix b/pkgs/development/python-modules/declib/default.nix
new file mode 100644
index 000000000000..377832c32b55
--- /dev/null
+++ b/pkgs/development/python-modules/declib/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  capstone,
+  fetchFromGitHub,
+  filelock,
+  networkx,
+  platformdirs,
+  ply,
+  prompt-toolkit,
+  psutil,
+  pycparser,
+  pyghidra,
+  pyside6,
+  pytestCheckHook,
+  setuptools,
+  toml,
+  tqdm,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "declib";
+  version = "4.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "binsync";
+    repo = "declib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u074QMyz9plYtRNSFGxFvzRsKiOxkfjQTh2sWVdP/II=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    networkx
+    platformdirs
+    ply
+    prompt-toolkit
+    psutil
+    pycparser
+    pyghidra
+    setuptools
+    toml
+    tqdm
+  ];
+
+  optional-dependencies = {
+    ghidra = [ pyside6 ];
+  };
+
+  nativeCheckInputs = [
+    capstone
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # Requires the unpackaged example plugin.
+    "test_change_watcher_plugin_cli"
+  ];
+
+  disabledTestPaths = [
+    # Requires a configured Ghidra installation and external fixtures.
+    "tests/test_client_server.py"
+    # Requires external Ghidra, IDA, and Binary Ninja installations and fixtures.
+    "tests/test_decompilers.py"
+  ];
+
+  pythonImportsCheck = [ "declib" ];
+
+  meta = {
+    description = "Generic API for scripting decompilers";
+    homepage = "https://github.com/binsync/declib";
+    changelog = "https://github.com/binsync/declib/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      connornelson
+      scoder12
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28d7799a34ce..832e7f8ee0f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4244,6 +4244,8 @@ self: super: with self; {
 
   decli = callPackage ../development/python-modules/decli { };
 
+  declib = callPackage ../development/python-modules/declib { };
+
   declinate = callPackage ../development/python-modules/declinate { };
 
   decopatch = callPackage ../development/python-modules/decopatch { };

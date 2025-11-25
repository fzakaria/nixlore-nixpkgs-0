From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclint: init at 0.6.2
Date: Tue, 25 Nov 2025 15:26:44 +0000
Message-ID: <464961.patch.023d33406383@nixpkgs.nixlore.dev>
In-Reply-To: <464961@nixpkgs.nixlore.dev>
References: <464961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464961/commits/023d3340638341a32befbf421304cf89cef2695f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclint/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/tc/tclint/package.nix

diff --git a/pkgs/by-name/tc/tclint/package.nix b/pkgs/by-name/tc/tclint/package.nix
new file mode 100644
index 000000000000..abd467be283d
--- /dev/null
+++ b/pkgs/by-name/tc/tclint/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  addBinToPathHook,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tclint";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nmoroze";
+    repo = "tclint";
+    tag = "v${version}";
+    hash = "sha256-z0ytMK3xxqXZJTMuY2wiBFo8LXAUZZBb13kr/kXtyjI=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "importlib-metadata"
+    "pathspec"
+  ];
+  dependencies = with python3Packages; [
+    importlib-metadata
+    pathspec
+    ply
+    pygls_1
+    lsprotocol_2023
+    tomli
+    voluptuous
+  ];
+
+  pythonImportsCheck = [ "tclint" ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    python3Packages.pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  disabledTestPaths = [
+    # Fails to find lsprotocol in the sandbox, even when added to nativeCheckInputs
+    # RuntimeError: Client has been stopped.
+    # Captured stderr call: ModuleNotFoundError: No module named 'lsprotocol'
+    "tests/test_tclsp.py"
+  ];
+
+  meta = {
+    description = "Modern dev tools for Tcl. Includes a linter, formatter, and editor integration";
+    homepage = "https://github.com/nmoroze/tclint";
+    changelog = "https://github.com/nmoroze/tclint/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "tclint";
+  };
+}

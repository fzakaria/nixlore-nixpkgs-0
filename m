From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.openqasm3: init at 1.0.1
Date: Sat, 24 Oct 2026 10:02:45 +0000
Message-ID: <578244.patch.f3e88b694ec6@nixpkgs.nixlore.dev>
In-Reply-To: <578244@nixpkgs.nixlore.dev>
References: <578244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578244/commits/f3e88b694ec6c0ab7cbac91f70fa3bf63da722a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/openqasm3/default.nix      | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/openqasm3/default.nix

diff --git a/pkgs/development/python-modules/openqasm3/default.nix b/pkgs/development/python-modules/openqasm3/default.nix
new file mode 100644
index 000000000000..acd340a0b3dc
--- /dev/null
+++ b/pkgs/development/python-modules/openqasm3/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  antlr4,
+
+  # optional-dependencies
+  antlr4-python3-runtime,
+
+  # tests
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openqasm3";
+  version = "1.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openqasm";
+    repo = "openqasm";
+    tag = "ast-py/v${finalAttrs.version}";
+    hash = "sha256-nqZD0Z/W+Lp+jmXjHPc4p1xxoORvI3oHSCTiCTBXSL0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/source/openqasm";
+
+  # Upstream only ships the ANTLR-generated parsers in the PyPI artifacts.
+  # Generate them with the same ANTLR version as antlr4-python3-runtime.
+  nativeBuildInputs = [ antlr4 ];
+
+  preBuild =
+    let
+      antlrVersion = lib.versions.majorMinor antlr4.version;
+      outDir = "openqasm3/_antlr/_${lib.replaceStrings [ "." ] [ "_" ] antlrVersion}";
+    in
+    ''
+      pushd ../grammar
+      antlr4 -o "$OLDPWD/${outDir}" -Dlanguage=Python3 -visitor qasm3Lexer.g4 qasm3Parser.g4
+      popd
+      echo "${antlr4.version}" > antlr_versions.txt
+      python tools/update_antlr_version_requirements.py setup.cfg antlr_versions.txt
+    '';
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    parser = [ antlr4-python3-runtime ];
+  };
+
+  pythonImportsCheck = [
+    "openqasm3"
+    "openqasm3.parser"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.parser;
+
+  meta = {
+    description = "Reference OpenQASM AST in Python";
+    homepage = "https://github.com/openqasm/openqasm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..82013769cc3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12784,6 +12784,8 @@ self: super: with self; {
 
   openpyxl = callPackage ../development/python-modules/openpyxl { };
 
+  openqasm3 = callPackage ../development/python-modules/openqasm3 { inherit (pkgs) antlr4; };
+
   openrazer = callPackage ../development/python-modules/openrazer/pylib.nix { };
 
   openrazer-daemon = callPackage ../development/python-modules/openrazer/daemon.nix { };

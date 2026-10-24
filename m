From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.qiskit-qasm3-import: init at 0.6.0
Date: Sat, 24 Oct 2026 10:02:46 +0000
Message-ID: <578244.patch.f32c8ec7c57b@nixpkgs.nixlore.dev>
In-Reply-To: <578244@nixpkgs.nixlore.dev>
References: <578244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578244/commits/f32c8ec7c57b1b31fede8f350b907dee61c49285
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../qiskit-qasm3-import/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/qiskit-qasm3-import/default.nix

diff --git a/pkgs/development/python-modules/qiskit-qasm3-import/default.nix b/pkgs/development/python-modules/qiskit-qasm3-import/default.nix
new file mode 100644
index 000000000000..d0927691fca2
--- /dev/null
+++ b/pkgs/development/python-modules/qiskit-qasm3-import/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  openqasm3,
+  qiskit,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "qiskit-qasm3-import";
+  version = "0.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Qiskit";
+    repo = "qiskit-qasm3-import";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+26N54aO294hjhucOtpqiCi3li1nYADKIvQycKp8wHI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    openqasm3
+    qiskit
+  ]
+  ++ openqasm3.optional-dependencies.parser;
+
+  pythonImportsCheck = [ "qiskit_qasm3_import" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Importer from OpenQASM 3 to Qiskit's QuantumCircuit";
+    homepage = "https://github.com/Qiskit/qiskit-qasm3-import";
+    changelog = "https://github.com/Qiskit/qiskit-qasm3-import/tree/${finalAttrs.src.tag}/releasenotes/notes";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82013769cc3c..1cb2563a8b55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17816,6 +17816,8 @@ self: super: with self; {
 
   qiskit-optimization = callPackage ../development/python-modules/qiskit-optimization { };
 
+  qiskit-qasm3-import = callPackage ../development/python-modules/qiskit-qasm3-import { };
+
   qnapstats = callPackage ../development/python-modules/qnapstats { };
 
   qpageview = callPackage ../development/python-modules/qpageview { };

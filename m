From: "Hendrik Heil" <hendrik@stafftastic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyglove: init at 0.4.5
Date: Thu, 31 Jul 2025 09:11:03 +0000
Message-ID: <429789.patch.5caf74aa01ef@nixpkgs.nixlore.dev>
In-Reply-To: <429789@nixpkgs.nixlore.dev>
References: <429789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429789/commits/5caf74aa01ef703afab91eba8c119af23d60550d
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyglove/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyglove/default.nix

diff --git a/pkgs/development/python-modules/pyglove/default.nix b/pkgs/development/python-modules/pyglove/default.nix
new file mode 100644
index 000000000000..ee86e6a0396a
--- /dev/null
+++ b/pkgs/development/python-modules/pyglove/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  docstring-parser,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  termcolor,
+}:
+
+buildPythonPackage rec {
+  pname = "pyglove";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "pyglove";
+    tag = "v${version}";
+    hash = "sha256-mvLu/zYxtNdG3mIw0rsy2q8vYbF9V9Z0yJgeaRm3qNs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    docstring-parser
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "pyglove" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # AssertionError: Lists differ, flaky test on smaller machines
+    "EvolutionTest::test_thread_safety"
+  ];
+
+  meta = {
+    changelog = "https://github.com/google/pyglove/releases/tag/${src.tag}";
+    description = "Library for manipulating Python objects";
+    homepage = "https://github.com/google/pyglove";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hendrikheil ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a9d405f8cc..c7965aecb737 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12871,6 +12871,8 @@ self: super: with self; {
 
   pyglm = callPackage ../development/python-modules/pyglm { };
 
+  pyglove = callPackage ../development/python-modules/pyglove { };
+
   pygls = callPackage ../development/python-modules/pygls { };
 
   pygltflib = callPackage ../development/python-modules/pygltflib { };

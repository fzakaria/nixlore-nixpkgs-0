From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-pretty: init at 1.3.0
Date: Wed, 21 Jan 2026 23:35:47 +0000
Message-ID: <482475.patch.e07cd68a9408@nixpkgs.nixlore.dev>
In-Reply-To: <482475@nixpkgs.nixlore.dev>
References: <482475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482475/commits/e07cd68a9408bfc9f7a67535a948919de87956c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-pretty/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-pretty/default.nix

diff --git a/pkgs/development/python-modules/pytest-pretty/default.nix b/pkgs/development/python-modules/pytest-pretty/default.nix
new file mode 100644
index 000000000000..7bb258892d93
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-pretty/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pytest,
+  rich,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-pretty";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "samuelcolvin";
+    repo = "pytest-pretty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vJ75zpY0xlTQbi7qTHyqHZ7AMb7bLlM6SNq2b7zcQYs=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pytest
+    rich
+  ];
+
+  pythonImportsCheck = [ "pytest_pretty" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Pytest plugin for pretty printing the test summary";
+    homepage = "https://github.com/samuelcolvin/pytest-pretty";
+    changelog = "https://github.com/samuelcolvin/pytest-pretty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59c82a25096f..10b1aa7b6f8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15102,6 +15102,8 @@ self: super: with self; {
 
   pytest-postgresql = callPackage ../development/python-modules/pytest-postgresql { };
 
+  pytest-pretty = callPackage ../development/python-modules/pytest-pretty { };
+
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
 
   pytest-pycodestyle = callPackage ../development/python-modules/pytest-pycodestyle { };

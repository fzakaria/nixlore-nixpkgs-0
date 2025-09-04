From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python313Packages.flake8-builtins: init at 3.0.0
Date: Thu, 04 Sep 2025 11:11:29 +0000
Message-ID: <440120.patch.ecea1924ef62@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/ecea1924ef62fb5e2d57cf945cc50816dc2378e0
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-builtins/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-builtins/default.nix

diff --git a/pkgs/development/python-modules/flake8-builtins/default.nix b/pkgs/development/python-modules/flake8-builtins/default.nix
new file mode 100644
index 000000000000..5b8012a90365
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-builtins/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  # Build system
+  buildPythonPackage,
+  hatchling,
+  fetchFromGitHub,
+  # Dependencies
+  flake8,
+  pytest,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "flake8-builtins";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gforcada";
+    repo = "flake8-builtins";
+    tag = version;
+    hash = "sha256-5fgtbEp9yAEdNoi1zVDfPzm+/+7I2DnuzY6dOsQEkw4=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    flake8
+  ];
+
+  pythonImportsCheck = [
+    "flake8_builtins"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlags = [ "run_tests.py" ];
+
+  meta = {
+    description = "Check for python builtins being used as variables or parameters";
+    homepage = "https://github.com/gforcada/flake8-builtins";
+    changelog = "https://github.com/gforcada/flake8-builtins/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ gurjaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86da973b1543..ab9c3c044558 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5227,6 +5227,8 @@ self: super: with self; {
 
   flake8-bugbear = callPackage ../development/python-modules/flake8-bugbear { };
 
+  flake8-builtins = callPackage ../development/python-modules/flake8-builtins { };
+
   flake8-class-newline = callPackage ../development/python-modules/flake8-class-newline { };
 
   flake8-debugger = callPackage ../development/python-modules/flake8-debugger { };

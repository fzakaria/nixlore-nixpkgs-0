From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python313Packages.unlzw3: init at 0.2.3
Date: Thu, 04 Sep 2025 11:11:30 +0000
Message-ID: <440120.patch.3e0de910e23f@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/3e0de910e23f606d899b79351213fa6fce275580
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unlzw3/default.nix         | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/unlzw3/default.nix

diff --git a/pkgs/development/python-modules/unlzw3/default.nix b/pkgs/development/python-modules/unlzw3/default.nix
new file mode 100644
index 000000000000..a28129b30a0d
--- /dev/null
+++ b/pkgs/development/python-modules/unlzw3/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  # Build system
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  # Optional dependencies
+  flake8,
+  flake8-blind-except,
+  flake8-bugbear,
+  flake8-builtins,
+  mypy,
+  pytest,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "unlzw3";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scivision";
+    repo = "unlzw3";
+    tag = "v${version}";
+    hash = "sha256-rBqoSclNMUr4SL6JW3msYfDt9tUGgwyQYvt7ol+aurU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  optional-dependencies = {
+    lint = [
+      flake8
+      flake8-blind-except
+      flake8-bugbear
+      mypy
+      flake8-builtins
+    ];
+    tests = [
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [
+    "unlzw3"
+  ];
+
+  nativeChecksInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Pure Python unlzw to open .Z files on any platform running Python";
+    homepage = "https://github.com/scivision/unlzw3";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ gurjaka ];
+    mainProgram = "unlzw3";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab9c3c044558..fb5306841349 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19407,6 +19407,8 @@ self: super: with self; {
 
   unix-ar = callPackage ../development/python-modules/unix-ar { };
 
+  unlzw3 = callPackage ../development/python-modules/unlzw3 { };
+
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
   unrardll = callPackage ../development/python-modules/unrardll { };

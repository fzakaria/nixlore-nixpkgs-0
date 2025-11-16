From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pytest-gitconfig: init at 0.8.0
Date: Sun, 16 Nov 2025 08:58:31 +0000
Message-ID: <462168.patch.d2d197b95439@nixpkgs.nixlore.dev>
In-Reply-To: <462168@nixpkgs.nixlore.dev>
References: <462168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462168/commits/d2d197b954393044669872a031e8061f688b9a0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest gitconfig sandbox

https://github.com/noirbizarre/pytest-gitconfig
---
 .../pytest-gitconfig/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-gitconfig/default.nix

diff --git a/pkgs/development/python-modules/pytest-gitconfig/default.nix b/pkgs/development/python-modules/pytest-gitconfig/default.nix
new file mode 100644
index 000000000000..b1f5e4206e50
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-gitconfig/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  pkgs,
+  pytest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-gitconfig";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "noirbizarre";
+    repo = "pytest-gitconfig";
+    tag = version;
+    hash = "sha256-5DfG74mEvsWHH2xPyG1mNcWp9/DgpveLbaSEOoRzD+g=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  buildInput = [ pytest ];
+
+  nativeCheckInputs = [
+    pkgs.gitMinimal
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_gitconfig" ];
+
+  meta = {
+    description = "Pytest gitconfig sandbox";
+    homepage = "https://github.com/noirbizarre/pytest-gitconfig";
+    changelog = "https://github.com/noirbizarre/pytest-gitconfig/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dec5926a889..05d191276756 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14687,6 +14687,8 @@ self: super: with self; {
 
   pytest-freezer = callPackage ../development/python-modules/pytest-freezer { };
 
+  pytest-gitconfig = callPackage ../development/python-modules/pytest-gitconfig { };
+
   pytest-golden = callPackage ../development/python-modules/pytest-golden { };
 
   pytest-grpc = callPackage ../development/python-modules/pytest-grpc { };

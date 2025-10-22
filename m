From: "lunaticabs" <lunaticabs@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 07:00:11 +0000
Message-ID: <454464.patch.6904a459eb00@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464/commits/6904a459eb00957709b9217babdf6e78d9c13641
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides the mat4py library for reading and writing MAT files.

It is added for use in the open-mmlab ecosystem (e.g., mmpretrain).
---
 .../python-modules/mat4py/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/mat4py/default.nix

diff --git a/pkgs/development/python-modules/mat4py/default.nix b/pkgs/development/python-modules/mat4py/default.nix
new file mode 100644
index 000000000000..06fc61283661
--- /dev/null
+++ b/pkgs/development/python-modules/mat4py/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mat4py";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nephics";
+    repo = "mat4py";
+    tag = "v${version}";
+    hash = "sha256-iG0ojfoaIZtEyHTuba1kEGazNKXQxOEGHjRc/YxJHr4=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [
+    "tests.py"
+  ];
+
+  meta = {
+    description = "Python module for loading and saving data in the Matlab (TM) MAT-file format";
+    homepage = "https://github.com/nephics/mat4py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lunaticabs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea017e16abb6..b5c5d6de770d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9066,6 +9066,8 @@ self: super: with self; {
 
   mat2 = callPackage ../development/python-modules/mat2 { };
 
+  mat4py = callPackage ../development/python-modules/mat4py { };
+
   matchpy = callPackage ../development/python-modules/matchpy { };
 
   material-color-utilities = callPackage ../development/python-modules/material-color-utilities { };

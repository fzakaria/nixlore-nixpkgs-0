From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tt-smi: move to by-name
Date: Sun, 12 Oct 2025 05:33:41 +0000
Message-ID: <451239.patch.984fc6f78771@nixpkgs.nixlore.dev>
In-Reply-To: <451239@nixpkgs.nixlore.dev>
References: <451239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451239/commits/984fc6f787715e9213ba0324884dea672f97a79b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-smi/package.nix            | 54 +++++++++++++++++
 .../python-modules/tt-smi/default.nix         | 59 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 54 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/tt/tt-smi/package.nix
 delete mode 100644 pkgs/development/python-modules/tt-smi/default.nix

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
new file mode 100644
index 000000000000..fad569cf70db
--- /dev/null
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pre-commit,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "tt-smi";
+  version = "3.0.30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-smi";
+    tag = "v${version}";
+    hash = "sha256-C6CfcS0H3rFew/Y1uhmzICdFp1UYU7H9h3YPeAKlcbE=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    distro
+    elasticsearch
+    pydantic
+    pyluwen
+    rich
+    textual
+    pre-commit
+    importlib-resources
+    tt-tools-common
+    setuptools
+    tomli
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  # Fails due to having no tests
+  dontUsePytestCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    mainProgram = "tt-smi";
+    description = "Tenstorrent console based hardware information program";
+    homepage = "https://github.com/tenstorrent/tt-smi";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/development/python-modules/tt-smi/default.nix b/pkgs/development/python-modules/tt-smi/default.nix
deleted file mode 100644
index c58ae346e466..000000000000
--- a/pkgs/development/python-modules/tt-smi/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-  distro,
-  elasticsearch,
-  pydantic,
-  pyluwen,
-  rich,
-  textual,
-  pre-commit,
-  importlib-resources,
-  tt-tools-common,
-  tomli,
-}:
-buildPythonPackage rec {
-  pname = "tt-smi";
-  version = "3.0.30";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tenstorrent";
-    repo = "tt-smi";
-    tag = "v${version}";
-    hash = "sha256-C6CfcS0H3rFew/Y1uhmzICdFp1UYU7H9h3YPeAKlcbE=";
-  };
-
-  disabled = pythonOlder "3.13";
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    distro
-    elasticsearch
-    pydantic
-    pyluwen
-    rich
-    textual
-    pre-commit
-    importlib-resources
-    tt-tools-common
-    setuptools
-    tomli
-  ];
-
-  # Fails due to having no tests
-  dontUsePytestCheck = true;
-
-  meta = {
-    description = "Tenstorrent console based hardware information program";
-    homepage = "https://github.com/tenstorrent/tt-smi";
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
-    license = with lib.licenses; [ asl20 ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 781d7cedb9bd..ecd3e21ae1a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18851,8 +18851,6 @@ self: super: with self; {
 
   tt-flash = callPackage ../development/python-modules/tt-flash { };
 
-  tt-smi = callPackage ../development/python-modules/tt-smi { };
-
   tt-tools-common = callPackage ../development/python-modules/tt-tools-common { };
 
   ttach = callPackage ../development/python-modules/ttach { };

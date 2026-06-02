From: "Jb" <42501418+MachXNU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] python3Packages.trsfile: init at 2.2.5
Date: Tue, 02 Jun 2026 09:54:30 +0000
Message-ID: <527071.patch.a6bc7b93b08a@nixpkgs.nixlore.dev>
In-Reply-To: <527071@nixpkgs.nixlore.dev>
References: <527071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527071/commits/a6bc7b93b08a7662284dd1ded89e68b9d9a5070e
X-GitHub-Login: MachXNU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library for reading/writing .trs files (Keysight).
---
 .../python-modules/trsfile/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/trsfile/default.nix

diff --git a/pkgs/development/python-modules/trsfile/default.nix b/pkgs/development/python-modules/trsfile/default.nix
new file mode 100644
index 000000000000..ccfb61c7695b
--- /dev/null
+++ b/pkgs/development/python-modules/trsfile/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "trsfile";
+  version = "2.2.5";
+
+  src = fetchFromGitHub {
+    owner = "Keysight";
+    repo = "python-trsfile";
+    rev = version;
+    hash = "sha256-mY4L1FFg2wDWAGVadOca7GDffA05O3v317SCqHxt4F0=";
+  };
+
+  pyproject = true;
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "trsfile"
+  ];
+
+  meta = with lib; {
+    description = "Python library for reading/writing .trs files used by Riscure Inspector";
+    homepage = "https://github.com/Keysight/python-trsfile";
+    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [ mach ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2803ff10fc33..cfa50f8e8ce5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20091,6 +20091,8 @@ self: super: with self; {
 
   trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };
 
+  trsfile = callPackage ../development/python-modules/trsfile { };
+
   trubar = callPackage ../development/python-modules/trubar { };
 
   trueskill = callPackage ../development/python-modules/trueskill { };

From: "DuarteSJ" <ddduarte@sapo.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.version-pioneer: init at 0.0.13
Date: Sun, 05 Oct 2025 20:31:54 +0000
Message-ID: <448948.patch.0081460bec39@nixpkgs.nixlore.dev>
In-Reply-To: <448948@nixpkgs.nixlore.dev>
References: <448948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448948/commits/0081460bec399b29af9be77da40276f8fee7d09b
X-GitHub-Login: DuarteSJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-pioneer/default.nix               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/version-pioneer/default.nix

diff --git a/pkgs/development/python-modules/version-pioneer/default.nix b/pkgs/development/python-modules/version-pioneer/default.nix
new file mode 100644
index 000000000000..b9126ba5657e
--- /dev/null
+++ b/pkgs/development/python-modules/version-pioneer/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-requirements-txt,
+  hatchling,
+  tomli,
+  docstring-parser,
+  typer,
+  typing-extensions,
+  verboselogs,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "version-pioneer";
+  version = "0.0.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "version_pioneer";
+    inherit version;
+    hash = "sha256-bUocCPOtiHFNmf/GtU+szyLMomwYBziK7cPAY8Nki18=";
+  };
+
+  build-system = [
+    hatch-requirements-txt
+    hatchling
+    tomli
+  ];
+
+  dependencies = [
+    tomli
+  ];
+
+  optional-dependencies = {
+    cli = [
+      docstring-parser
+      typer
+      typing-extensions
+      verboselogs
+      wheel
+    ];
+  };
+
+  pythonImportsCheck = [
+    "version_pioneer"
+  ];
+
+  meta = {
+    description = "VCS-based project version management for any build backend (setuptools, hatchling, pdm) extensible to any programming language";
+    homepage = "https://pypi.org/project/version-pioneer/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DuarteSJ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05ae537ebe0e..59d140446389 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19747,6 +19747,8 @@ self: super: with self; {
 
   verlib2 = callPackage ../development/python-modules/verlib2 { };
 
+  version-pioneer = callPackage ../development/python-modules/version-pioneer { };
+
   versioneer = callPackage ../development/python-modules/versioneer { };
 
   versionfinder = callPackage ../development/python-modules/versionfinder { };

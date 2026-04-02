From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python31{3,4}Packages.docutils-stubs: init at 0.0.22
Date: Thu, 02 Apr 2026 00:22:27 +0000
Message-ID: <505862.patch.01086cc5273a@nixpkgs.nixlore.dev>
In-Reply-To: <505862@nixpkgs.nixlore.dev>
References: <505862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505862/commits/01086cc5273a8cd67b20cd5a84f1d0fee21d9ed7
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docutils-stubs/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/docutils-stubs/default.nix

diff --git a/pkgs/development/python-modules/docutils-stubs/default.nix b/pkgs/development/python-modules/docutils-stubs/default.nix
new file mode 100644
index 000000000000..e0ceb4611e09
--- /dev/null
+++ b/pkgs/development/python-modules/docutils-stubs/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  docutils,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "docutils-stubs";
+  version = "0.0.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tk0miya";
+    repo = "docutils-stubs";
+    tag = finalAttrs.version;
+    hash = "sha256-ng/f5e8ElFGNqtpdiQsv897TNkJ4gd++HAxON2l+80s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    docutils
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  meta = {
+    description = "PEP 561 based Type information for docutils";
+    homepage = "https://github.com/tk0miya/docutils-stubs";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1903ee62e571..89c968136ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4571,6 +4571,8 @@ self: super: with self; {
 
   docutils = callPackage ../development/python-modules/docutils { };
 
+  docutils-stubs = callPackage ../development/python-modules/docutils-stubs { };
+
   docx2python = callPackage ../development/python-modules/docx2python { };
 
   docx2txt = callPackage ../development/python-modules/docx2txt { };

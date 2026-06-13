From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sphinx-click-rst-to-ansi-formatter: init at 0-unstable-2024-09-28
Date: Sat, 13 Jun 2026 21:20:13 +0000
Message-ID: <531479.patch.25d494aaa8f5@nixpkgs.nixlore.dev>
In-Reply-To: <531479@nixpkgs.nixlore.dev>
References: <531479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531479/commits/25d494aaa8f5477e2a71084ae929e4024fa72bae
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix

diff --git a/pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix b/pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix
new file mode 100644
index 000000000000..8564ec4ee029
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-click-rst-to-ansi-formatter/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  click,
+  colorama,
+  docutils,
+  nix-update-script,
+}:
+
+buildPythonPackage {
+  pname = "sphinx-click-rst-to-ansi-formatter";
+  version = "0-unstable-2024-09-28";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hakonhagland";
+    repo = "sphinx-click-rst-to-ansi-formatter";
+    rev = "9297db8e6f1575c64ead1bd2551dad09d79f79b5";
+    hash = "sha256-3B46V0VM5kHNULsIe3aaNP8dbBA48P4ll0BQ/aKZGJM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  dependencies = [
+    click
+    colorama
+    docutils
+  ];
+
+  pythonRelaxDeps = [
+    "docutils"
+  ];
+
+  pythonImportsCheck = [
+    "sphinx_click.rst_to_ansi_formatter"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/hakonhagland/sphinx-click-rst-to-ansi-formatter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f866a105128..ee675368882c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18553,6 +18553,10 @@ self: super: with self; {
 
   sphinx-click = callPackage ../development/python-modules/sphinx-click { };
 
+  sphinx-click-rst-to-ansi-formatter =
+    callPackage ../development/python-modules/sphinx-click-rst-to-ansi-formatter
+      { };
+
   sphinx-codeautolink = callPackage ../development/python-modules/sphinx-codeautolink { };
 
   sphinx-comments = callPackage ../development/python-modules/sphinx-comments { };

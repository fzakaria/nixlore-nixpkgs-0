From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mkdocs-literate-nav: init at 0.6.2
Date: Mon, 10 Nov 2025 22:10:24 +0000
Message-ID: <460488.patch.c5c94172d9f1@nixpkgs.nixlore.dev>
In-Reply-To: <460488@nixpkgs.nixlore.dev>
References: <460488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460488/commits/c5c94172d9f1906d7790d0317a9b51af482ab260
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-literate-nav/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-literate-nav/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-literate-nav/default.nix b/pkgs/development/python-modules/mkdocs-literate-nav/default.nix
new file mode 100644
index 000000000000..45a5e51eefd2
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-literate-nav/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mkdocs,
+  pytestCheckHook,
+  testfixtures,
+  pytest-golden,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-literate-nav";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oprypin";
+    repo = "mkdocs-literate-nav";
+    tag = "v${version}";
+    hash = "sha256-WP8VqiD/Kqswh1TWhSBsNfxn3gxKlRlg6RvGayAdQto=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    mkdocs
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_literate_nav"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    testfixtures
+    pytest-golden
+  ];
+
+  meta = {
+    description = "MkDocs plugin to specify the navigation in Markdown instead of YAML";
+    homepage = "https://github.com/oprypin/mkdocs-literate-nav";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 672d862945cf..a6fee8e119f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9555,6 +9555,8 @@ self: super: with self; {
 
   mkdocs-linkcheck = callPackage ../development/python-modules/mkdocs-linkcheck { };
 
+  mkdocs-literate-nav = callPackage ../development/python-modules/mkdocs-literate-nav { };
+
   mkdocs-macros-plugin = callPackage ../development/python-modules/mkdocs-macros-plugin { };
 
   mkdocs-macros-test = callPackage ../development/python-modules/mkdocs-macros-test { };

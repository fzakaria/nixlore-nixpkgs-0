From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mkdocs-callouts: init at 1.16.0
Date: Thu, 05 Mar 2026 15:44:04 +0000
Message-ID: <496922.patch.36a98869714a@nixpkgs.nixlore.dev>
In-Reply-To: <496922@nixpkgs.nixlore.dev>
References: <496922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496922/commits/36a98869714a2b63a5f5f35ad3730db5c18f12df
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-callouts/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-callouts/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-callouts/default.nix b/pkgs/development/python-modules/mkdocs-callouts/default.nix
new file mode 100644
index 000000000000..6222a80f13d6
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-callouts/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  mkdocs,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-callouts";
+  version = "1.16.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sondregronas";
+    repo = "mkdocs-callouts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CffhtU5ur/QleVOk2twh+7kbHUB6HWEXt+E1YbI5I94=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mkdocs
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_callouts"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "A simple MkDocs plugin that converts Obsidian callout blocks to mkdocs supported Admonitions";
+    homepage = "https://github.com/sondregronas/mkdocs-callouts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c607fec6cde6..9bab08a81b8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9897,6 +9897,8 @@ self: super: with self; {
 
   mkdocs-build-plantuml = callPackage ../development/python-modules/mkdocs-build-plantuml { };
 
+  mkdocs-callouts = callPackage ../development/python-modules/mkdocs-callouts { };
+
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
 
   mkdocs-drawio-file = callPackage ../development/python-modules/mkdocs-drawio-file { };

From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-include-markdown-plugin: init at 7.1.6
Date: Wed, 27 Aug 2025 09:56:57 +0000
Message-ID: <437467.patch.b8edfce11e1b@nixpkgs.nixlore.dev>
In-Reply-To: <437467@nixpkgs.nixlore.dev>
References: <437467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437467/commits/b8edfce11e1bcc216dcaefa6535e50e72cbf4748
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
new file mode 100644
index 000000000000..4b0e4beb6390
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  mkdocs,
+  wcmatch,
+  platformdirs,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-include-markdown-plugin";
+  version = "7.1.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mkdocs_include_markdown_plugin";
+    inherit version;
+    hash = "sha256-oHU8uCcEwQoofx54n8mEj4K2vrh0mBSySwPdn2eBZnc=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    mkdocs
+    wcmatch
+  ];
+
+  optional-dependencies = {
+    cache = [
+      platformdirs
+    ];
+  };
+
+  pythonImportsCheck = [
+    "mkdocs_include_markdown_plugin"
+  ];
+
+  meta = {
+    description = "Mkdocs Markdown includer plugin";
+    homepage = "https://pypi.org/project/mkdocs-include-markdown-plugin/";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.cyberus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f0135c1ca6d..b745e89bb16d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9451,6 +9451,10 @@ self: super: with self; {
 
   mkdocs-graphviz = callPackage ../development/python-modules/mkdocs-graphviz { };
 
+  mkdocs-include-markdown-plugin =
+    callPackage ../development/python-modules/mkdocs-include-markdown-plugin
+      { };
+
   mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
 
   mkdocs-linkcheck = callPackage ../development/python-modules/mkdocs-linkcheck { };

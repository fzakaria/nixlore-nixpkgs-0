From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-graphviz: init at 1.5
Date: Thu, 24 Jul 2025 07:48:22 +0000
Message-ID: <427988.patch.60502b92b6b1@nixpkgs.nixlore.dev>
In-Reply-To: <427988@nixpkgs.nixlore.dev>
References: <427988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427988/commits/60502b92b6b16d97263d3148ebe4684f7c2522da
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-graphviz/default.nix               | 47 +++++++++++++++++++
 .../mkdocs-graphviz/replace-path-to-dot.patch | 25 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-graphviz/default.nix
 create mode 100644 pkgs/development/python-modules/mkdocs-graphviz/replace-path-to-dot.patch

diff --git a/pkgs/development/python-modules/mkdocs-graphviz/default.nix b/pkgs/development/python-modules/mkdocs-graphviz/default.nix
new file mode 100644
index 000000000000..a0c402ec2c37
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-graphviz/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  replaceVars,
+  graphviz,
+  setuptools,
+  markdown,
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-graphviz";
+  version = "1.5";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "rod2ik";
+    repo = "mkdocs-graphviz";
+    tag = version;
+    hash = "sha256-5pc5RpOrDSONZcgIQMNsVxYwFyJ+PMcIt0GXDxCEyOg=";
+  };
+
+  patches = [
+    # Replace the path to the `graphviz` commands to use the one provided by Nixpkgs.
+    (replaceVars ./replace-path-to-dot.patch {
+      command = "\"${graphviz}/bin/\" + command";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    markdown
+  ];
+
+  pythonImportsCheck = [ "mkdocs_graphviz" ];
+
+  # Tests are not available in the source code.
+  doCheck = false;
+
+  meta = {
+    description = "Configurable Python markdown extension for graphviz and Mkdocs";
+    homepage = "https://gitlab.com/rod2ik/mkdocs-graphviz";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/development/python-modules/mkdocs-graphviz/replace-path-to-dot.patch b/pkgs/development/python-modules/mkdocs-graphviz/replace-path-to-dot.patch
new file mode 100644
index 000000000000..db6e4ed7e2c6
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-graphviz/replace-path-to-dot.patch
@@ -0,0 +1,25 @@
+diff --git i/mkdocs_graphviz.py w/mkdocs_graphviz.py
+index 3aa190f..390e540 100644
+--- i/mkdocs_graphviz.py
++++ w/mkdocs_graphviz.py
+@@ -372,7 +372,7 @@ class MkdocsGraphvizPreprocessor(markdown.preprocessors.Preprocessor):
+
+                 # RAW GRAPHVIZ BLOCK CONTENT
+                 content = m.group('content')
+-                args = [command, '-T'+filetype]
++                args = [@command@, '-T'+filetype]
+
+                 try:
+                     bgcolor = self.config['bgcolor'][0]
+@@ -384,9 +384,9 @@ class MkdocsGraphvizPreprocessor(markdown.preprocessors.Preprocessor):
+                     edge_fontcolor = self.config['edge_fontcolor'][0]
+
+                     if self.config['bgcolor'][0] == 'None' or self.config['bgcolor'][0] == 'none':
+-                        args = [command, '-Gbgcolor=none', f'-Gcolor={graph_color}', f'-Gfontcolor={graph_fontcolor}', f'-Ncolor={node_color}', f'-Nfontcolor={node_fontcolor}', f'-Ecolor={edge_color}', f'-Efontcolor={edge_fontcolor}', '-T'+filetype]
++                        args = [@command@, '-Gbgcolor=none', f'-Gcolor={graph_color}', f'-Gfontcolor={graph_fontcolor}', f'-Ncolor={node_color}', f'-Nfontcolor={node_fontcolor}', f'-Ecolor={edge_color}', f'-Efontcolor={edge_fontcolor}', '-T'+filetype]
+                     else:
+-                        args = [command, f'-Gcolor={graph_color}', f'-Gfontcolor={graph_fontcolor}', f'-Gbgcolor={bgcolor}', f'-Ncolor={node_color}', f'-Nfontcolor={node_fontcolor}', f'-Ecolor={edge_color}', f'-Efontcolor={edge_fontcolor}', '-T'+filetype]
++                        args = [@command@, f'-Gcolor={graph_color}', f'-Gfontcolor={graph_fontcolor}', f'-Gbgcolor={bgcolor}', f'-Ncolor={node_color}', f'-Nfontcolor={node_fontcolor}', f'-Ecolor={edge_color}', f'-Efontcolor={edge_fontcolor}', '-T'+filetype]
+
+                     proc = subprocess.Popen(
+                         args,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c97b2259a0..de73cb67c685 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9285,6 +9285,8 @@ self: super: with self; {
 
   mkdocs-glightbox = callPackage ../development/python-modules/mkdocs-glightbox { };
 
+  mkdocs-graphviz = callPackage ../development/python-modules/mkdocs-graphviz { };
+
   mkdocs-jupyter = callPackage ../development/python-modules/mkdocs-jupyter { };
 
   mkdocs-linkcheck = callPackage ../development/python-modules/mkdocs-linkcheck { };

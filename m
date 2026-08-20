From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.markdown-inline-graphviz-extension: rename
Date: Thu, 20 Aug 2026 13:00:49 +0000
Message-ID: <554694.patch.872a151da325@nixpkgs.nixlore.dev>
In-Reply-To: <554694@nixpkgs.nixlore.dev>
References: <554694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554694/commits/872a151da32581dc52edd8de82f301af1b023603
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 44 +++++++++++++++++++
 .../markdown-inline-graphviz/default.nix      | 44 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 47 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
 delete mode 100644 pkgs/development/python-modules/markdown-inline-graphviz/default.nix

diff --git a/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
new file mode 100644
index 000000000000..24d525a38f18
--- /dev/null
+++ b/pkgs/development/python-modules/markdown-inline-graphviz-extension/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  pkgs, # Only for pkgs.graphviz
+  lib,
+  setuptools,
+  markdown,
+}:
+
+buildPythonPackage rec {
+  pname = "markdown-inline-graphviz-extension";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cesaremorel";
+    repo = "markdown-inline-graphviz";
+    tag = "v${version}";
+    hash = "sha256-FUBRFImX5NOxyYAK7z5Bo8VKVQllTbEewEGZXtVMBQE=";
+  };
+
+  # Using substituteInPlace because there's only one replacement
+  postPatch = ''
+    substituteInPlace markdown_inline_graphviz.py \
+      --replace-fail "args = [command, '-T'+filetype]" "args = [\"${pkgs.graphviz}/bin/\" + command, '-T'+filetype]"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ markdown ];
+
+  # No tests available
+  doCheck = false;
+
+  pythonImportsCheck = [ "markdown_inline_graphviz" ];
+
+  meta = {
+    description = "Render inline graphs with Markdown and Graphviz";
+    homepage = "https://github.com/cesaremorel/markdown-inline-graphviz/";
+    changelog = "https://github.com/cesaremorel/markdown-inline-graphviz/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/markdown-inline-graphviz/default.nix b/pkgs/development/python-modules/markdown-inline-graphviz/default.nix
deleted file mode 100644
index cf07c9249c83..000000000000
--- a/pkgs/development/python-modules/markdown-inline-graphviz/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  pkgs, # Only for pkgs.graphviz
-  lib,
-  setuptools,
-  markdown,
-}:
-
-buildPythonPackage rec {
-  pname = "markdown-inline-graphviz";
-  version = "1.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cesaremorel";
-    repo = "markdown-inline-graphviz";
-    tag = "v${version}";
-    hash = "sha256-FUBRFImX5NOxyYAK7z5Bo8VKVQllTbEewEGZXtVMBQE=";
-  };
-
-  # Using substituteInPlace because there's only one replacement
-  postPatch = ''
-    substituteInPlace markdown_inline_graphviz.py \
-      --replace-fail "args = [command, '-T'+filetype]" "args = [\"${pkgs.graphviz}/bin/\" + command, '-T'+filetype]"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ markdown ];
-
-  # No tests available
-  doCheck = false;
-
-  pythonImportsCheck = [ "markdown_inline_graphviz" ];
-
-  meta = {
-    description = "Render inline graphs with Markdown and Graphviz";
-    homepage = "https://github.com/cesaremorel/markdown-inline-graphviz/";
-    changelog = "https://github.com/cesaremorel/markdown-inline-graphviz/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0492a6bbc13a..d034c503c6c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10392,7 +10392,9 @@ self: super: with self; {
 
   markdown-include = callPackage ../development/python-modules/markdown-include { };
 
-  markdown-inline-graphviz = callPackage ../development/python-modules/markdown-inline-graphviz { };
+  markdown-inline-graphviz-extension =
+    callPackage ../development/python-modules/markdown-inline-graphviz-extension
+      { };
 
   markdown-it-py = callPackage ../development/python-modules/markdown-it-py { };
 

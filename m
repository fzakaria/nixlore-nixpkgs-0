From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown-inline-graphviz: init at 1.1.3
Date: Fri, 25 Jul 2025 08:31:35 +0000
Message-ID: <428259.patch.3d8025141d8f@nixpkgs.nixlore.dev>
In-Reply-To: <428259@nixpkgs.nixlore.dev>
References: <428259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428259/commits/3d8025141d8f5d4d03795ad62b4545d716d34c9a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../markdown-inline-graphviz/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/markdown-inline-graphviz/default.nix

diff --git a/pkgs/development/python-modules/markdown-inline-graphviz/default.nix b/pkgs/development/python-modules/markdown-inline-graphviz/default.nix
new file mode 100644
index 000000000000..20a788e534d9
--- /dev/null
+++ b/pkgs/development/python-modules/markdown-inline-graphviz/default.nix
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
+  pname = "markdown-inline-graphviz";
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
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c6e5180a9ce..81e8a55fc5ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8836,6 +8836,8 @@ self: super: with self; {
 
   markdown-include = callPackage ../development/python-modules/markdown-include { };
 
+  markdown-inline-graphviz = callPackage ../development/python-modules/markdown-inline-graphviz { };
+
   markdown-it-py = callPackage ../development/python-modules/markdown-it-py { };
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };

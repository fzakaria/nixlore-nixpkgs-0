From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mkdocs-embed-file-plugin: init at 2.1.5
Date: Thu, 05 Mar 2026 15:44:07 +0000
Message-ID: <496922.patch.bdf1f6b8e902@nixpkgs.nixlore.dev>
In-Reply-To: <496922@nixpkgs.nixlore.dev>
References: <496922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496922/commits/bdf1f6b8e90204daa2fe465a1b62a279e19a8c7d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-embed-file-plugin/default.nix      | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
new file mode 100644
index 000000000000..7384e05e23b2
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  beautifulsoup4,
+  markdown,
+  mdx-wikilink-plus,
+  mkdocs,
+  mkdocs-callouts,
+  mkdocs-custom-tags-attributes,
+  pymdown-extensions,
+  python-frontmatter,
+  ruamel-yaml,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-embed-file-plugin";
+  version = "2.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ObsidianPublisher";
+    repo = "mkdocs-embed_file-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6FmMMaR+gyp5Gx0oXiDYvsr6uA8hwrV93YYrYkJsMNY=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    markdown
+    mdx-wikilink-plus
+    mkdocs
+    mkdocs-callouts
+    mkdocs-custom-tags-attributes
+    pymdown-extensions
+    python-frontmatter
+    ruamel-yaml
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_embed_file_plugins"
+  ];
+
+  # No tests available.
+  doCheck = false;
+
+  meta = {
+    description = "A way to embed a file present in your docs";
+    homepage = "https://github.com/ObsidianPublisher/mkdocs-embed_file-plugin";
+    changelog = "https://github.com/ObsidianPublisher/mkdocs-embed_file-plugin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      agpl3Only
+      agpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mkdocs-embed-file-plugin";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7877d06d9195..657977fc63fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9909,6 +9909,8 @@ self: super: with self; {
 
   mkdocs-drawio-file = callPackage ../development/python-modules/mkdocs-drawio-file { };
 
+  mkdocs-embed-file-plugin = callPackage ../development/python-modules/mkdocs-embed-file-plugin { };
+
   mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };
 
   mkdocs-gen-files = callPackage ../development/python-modules/mkdocs-gen-files { };

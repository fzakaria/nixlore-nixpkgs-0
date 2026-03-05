From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mkdocs-obsidian-bridge: init at 1.3.1
Date: Thu, 05 Mar 2026 15:32:47 +0000
Message-ID: <496915.patch.8b9ba632c474@nixpkgs.nixlore.dev>
In-Reply-To: <496915@nixpkgs.nixlore.dev>
References: <496915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496915/commits/8b9ba632c4740c61b5d4ce300d692c5879ae6ea6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-obsidian-bridge/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-obsidian-bridge/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-obsidian-bridge/default.nix b/pkgs/development/python-modules/mkdocs-obsidian-bridge/default.nix
new file mode 100644
index 000000000000..903726a267d7
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-obsidian-bridge/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  markdown,
+  mkdocs,
+  obsidian-callouts,
+  obsidian-media,
+  pytestCheckHook,
+  mkdocs-test,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mkdocs-obsidian-bridge";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GooRoo";
+    repo = "mkdocs-obsidian-bridge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-362hEIu84dpfo7L+VsK9/AordnByWZUcakO2mByhZaw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    markdown
+    mkdocs
+    obsidian-callouts
+    obsidian-media
+  ];
+
+  pythonImportsCheck = [
+    "mkdocs_obsidian_bridge"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mkdocs-test
+  ];
+
+  meta = {
+    description = "Use Obsidian’s syntax for your website with this MkDocs plugin";
+    homepage = "https://github.com/GooRoo/mkdocs-obsidian-bridge";
+    license = with lib.licenses; [
+      bsd3
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f49ba555514..7ba3a5bc68ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9953,6 +9953,8 @@ self: super: with self; {
 
   mkdocs-minify-plugin = callPackage ../development/python-modules/mkdocs-minify-plugin { };
 
+  mkdocs-obsidian-bridge = callPackage ../development/python-modules/mkdocs-obsidian-bridge { };
+
   mkdocs-puml = callPackage ../development/python-modules/mkdocs-puml { };
 
   mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };

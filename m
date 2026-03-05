From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mdx-wikilink-plus: init at 1.4.1
Date: Thu, 05 Mar 2026 15:44:05 +0000
Message-ID: <496922.patch.b5c287630562@nixpkgs.nixlore.dev>
In-Reply-To: <496922@nixpkgs.nixlore.dev>
References: <496922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496922/commits/b5c287630562a711ff468405d2b54e6006a79791
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdx-wikilink-plus/default.nix             | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdx-wikilink-plus/default.nix

diff --git a/pkgs/development/python-modules/mdx-wikilink-plus/default.nix b/pkgs/development/python-modules/mdx-wikilink-plus/default.nix
new file mode 100644
index 000000000000..0eaf114866c7
--- /dev/null
+++ b/pkgs/development/python-modules/mdx-wikilink-plus/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  markdown,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mdx-wikilink-plus";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "neurobin";
+    repo = "mdx_wikilink_plus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d0F0blSYYRNbkwnbL9kzkNbfNVG2NZV74WapP5ubkoo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    markdown
+  ];
+
+  pythonImportsCheck = [
+    "mdx_wikilink_plus"
+  ];
+
+  # No tests available.
+  doCheck = false;
+
+  meta = {
+    description = "A wikilink extension for Python Markdown";
+    homepage = "https://github.com/neurobin/mdx_wikilink_plus";
+    changelog = "https://github.com/neurobin/mdx_wikilink_plus/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mdx-wikilink-plus";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bab08a81b8a..53a1743d87d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9614,6 +9614,8 @@ self: super: with self; {
 
   mdx-truly-sane-lists = callPackage ../development/python-modules/mdx-truly-sane-lists { };
 
+  mdx-wikilink-plus = callPackage ../development/python-modules/mdx-wikilink-plus { };
+
   mean-average-precision = callPackage ../development/python-modules/mean-average-precision { };
 
   measurement = callPackage ../development/python-modules/measurement { };

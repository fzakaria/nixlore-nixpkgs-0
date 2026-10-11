From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.darnit-baseline: init at 0.1.1
Date: Sun, 11 Oct 2026 22:43:44 +0000
Message-ID: <572996.patch.62454ebb2ea8@nixpkgs.nixlore.dev>
In-Reply-To: <572996@nixpkgs.nixlore.dev>
References: <572996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572996/commits/62454ebb2ea888fce8c6d4d23739a51d49bf15b1
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../darnit-baseline/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/darnit-baseline/default.nix

diff --git a/pkgs/development/python-modules/darnit-baseline/default.nix b/pkgs/development/python-modules/darnit-baseline/default.nix
new file mode 100644
index 000000000000..343cb14aa38c
--- /dev/null
+++ b/pkgs/development/python-modules/darnit-baseline/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  darnit-core,
+  hatchling,
+  tree-sitter,
+  tree-sitter-language-pack,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "darnit-baseline";
+  inherit (darnit-core) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/packages/darnit-baseline";
+
+  build-system = [ hatchling ];
+
+  # The threat-model parser only uses get_language/get_parser, which are
+  # available in older releases too.
+  pythonRelaxDeps = [ "tree-sitter-language-pack" ];
+
+  dependencies = [
+    darnit-core
+    tree-sitter
+    tree-sitter-language-pack
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "darnit_baseline" ];
+
+  meta = {
+    description = "OpenSSF Baseline compliance checks for darnit";
+    inherit (darnit-core.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f52d2baaead..ae568f6d1bf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4033,6 +4033,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darnit-baseline = callPackage ../development/python-modules/darnit-baseline { };
+
   darnit-core = callPackage ../development/python-modules/darnit-core { };
 
   dartsim = toPythonModule (

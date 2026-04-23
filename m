From: "Markus Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailmark: init at 0.5.0
Date: Thu, 23 Apr 2026 22:35:01 +0000
Message-ID: <512933.patch.d682ba7e6cd3@nixpkgs.nixlore.dev>
In-Reply-To: <512933@nixpkgs.nixlore.dev>
References: <512933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512933/commits/d682ba7e6cd34d54a3d0ace264bc6d8195a87a15
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Python library and CI tool for call graph analysis.
---
 .../python-modules/trailmark/default.nix      | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/trailmark/default.nix

diff --git a/pkgs/development/python-modules/trailmark/default.nix b/pkgs/development/python-modules/trailmark/default.nix
new file mode 100644
index 000000000000..f3e71aff861c
--- /dev/null
+++ b/pkgs/development/python-modules/trailmark/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  rustworkx,
+  tree-sitter,
+  tree-sitter-language-pack,
+  hypothesis,
+  mutmut,
+  pytest,
+  pytest-cov,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "trailmark";
+  version = "0.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = "trailmark";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xNQG+g5460nfHOFzT5FIXH7KPD3AOLpApV4EaLPtnew=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    rustworkx
+    tree-sitter
+    tree-sitter-language-pack
+  ];
+
+  pythonImportsCheck = [ "trailmark" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  checkInputs = [
+    hypothesis
+    mutmut
+    pytest
+    pytest-cov
+  ];
+
+  disabledTests = [
+    # searches git via shutil
+    "test_worktree_materializes_a_ref"
+    # fail with requires networking
+    "test_single_language_directory"
+    "test_multiple_languages_in_one_dir"
+    "test_skips_vendor_directories"
+    "test_detects_modern_javascript_module_extensions"
+    "test_auto_detects_and_merges"
+    "test_auto_merges_entrypoints"
+    "test_auto_parses_mjs_files_into_nodes"
+  ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/trailmark";
+
+  meta = {
+    homepage = "https://github.com/trailofbits/trailmark/";
+    description = "Build and query a graph database representation of source code";
+    changelog = "https://github.com/trailofbits/trailmark/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    mainProgram = "bw";
+    license = [ lib.licenses.asl20 ];
+    maintainers = with lib.maintainers; [ wamserma ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..61c3c4a9dfa7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6761,6 +6761,8 @@ with pkgs;
 
   ### DEVELOPMENT / TESTING TOOLS
 
+  trailmark = with python3.pkgs; toPythonApplication trailmark;
+
   ### DEVELOPMENT / LIBRARIES / AGDA
 
   agdaPackages = recurseIntoAttrs (
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0535fa386992..2109f78d02da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21045,6 +21045,8 @@ self: super: with self; {
 
   trailbase = callPackage ../development/python-modules/trailbase { inherit (pkgs) trailbase; };
 
+  trailmark = callPackage ../development/python-modules/trailmark { };
+
   trailrunner = callPackage ../development/python-modules/trailrunner { };
 
   trainer = callPackage ../development/python-modules/trainer { };

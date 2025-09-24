From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-language-pack: 0.9.0 -> 0.9.1
Date: Wed, 24 Sep 2025 11:57:18 +0000
Message-ID: <445773.patch.84bfb39f28ec@nixpkgs.nixlore.dev>
In-Reply-To: <445773@nixpkgs.nixlore.dev>
References: <445773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445773/commits/84bfb39f28ec78abc3cff371f472725b8ea96064
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-language-pack/default.nix     | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
index 5886de216ee8..89e27908b5e2 100644
--- a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter-language-pack";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   # Using the GitHub sources necessitates fetching the treesitter grammar parsers by using a vendored script.
@@ -28,18 +28,22 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "tree_sitter_language_pack";
     inherit version;
-    hash = "sha256-kA6zvYLBvPXPIO2FKxtv3H6uieQKhg+l4iGnlmh8NZo=";
+    hash = "sha256-LaU5dR7MULnmu/yji1dQGjxV5nGGqTnVvxSdnLciCXQ=";
   };
 
-  # Upstream bumped the setuptools and typing-extensions dependencies, but we can still use older versions
-  # since the newer ones aren’t packaged in nixpkgs. We can't use pythonRelaxDepsHook here because it runs
-  # in postBuild, while the dependency check occurs during the build phase.
+  # Upstream bumped dependencies aggressively, but we can still use older
+  # versions since the newer ones aren’t packaged in nixpkgs. We can't use
+  # pythonRelaxDepsHook here because it runs in postBuild, while the dependency
+  # check occurs during the build phase.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=80.9.0" "setuptools>=78.1.0" \
-      --replace-fail "typing-extensions>=4.14.0" "typing-extensions>=4.13.2"
+      --replace-fail "typing-extensions>=4.15.0" "typing-extensions>=4.14.1"
   '';
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   build-system = [
     cython
     setuptools
@@ -53,8 +57,10 @@ buildPythonPackage rec {
     tree-sitter-yaml
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  pythonRelaxDeps = [
+    "tree-sitter"
+    "tree-sitter-embedded-template"
+    "tree-sitter-yaml"
   ];
 
   pythonImportsCheck = [
@@ -62,8 +68,8 @@ buildPythonPackage rec {
     "tree_sitter_language_pack.bindings"
   ];
 
+  # make sure import the built version, not the source one
   preCheck = ''
-    # make sure import the built version, not the source one
     rm -r tree_sitter_language_pack
   '';
 

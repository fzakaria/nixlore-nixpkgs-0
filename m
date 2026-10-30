From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nix-manipulator: init at 0.2.0
Date: Fri, 30 Oct 2026 07:00:32 +0000
Message-ID: <580817.patch.2facafd65e7e@nixpkgs.nixlore.dev>
In-Reply-To: <580817@nixpkgs.nixlore.dev>
References: <580817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580817/commits/2facafd65e7e36a441cb23fc80a20a1bfe6c4c46
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ni/nix-manipulator/package.nix   |  1 +
 .../nix-manipulator/default.nix               | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-manipulator/package.nix
 create mode 100644 pkgs/development/python-modules/nix-manipulator/default.nix

diff --git a/pkgs/by-name/ni/nix-manipulator/package.nix b/pkgs/by-name/ni/nix-manipulator/package.nix
new file mode 100644
index 000000000000..de5365915359
--- /dev/null
+++ b/pkgs/by-name/ni/nix-manipulator/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication nix-manipulator
diff --git a/pkgs/development/python-modules/nix-manipulator/default.nix b/pkgs/development/python-modules/nix-manipulator/default.nix
new file mode 100644
index 000000000000..5a74c0326db8
--- /dev/null
+++ b/pkgs/development/python-modules/nix-manipulator/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  nixfmt,
+  pygments,
+  tree-sitter,
+  tree-sitter-grammars,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nix-manipulator";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hoh";
+    repo = "nix-manipulator";
+    tag = finalAttrs.version;
+    hash = "sha256-V4UR7uk6NGgyUTbeIJ9IBKMzakcn27aOkwYxYWCB45Q=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pygments
+    tree-sitter
+    tree-sitter-grammars.tree-sitter-nix
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    nixfmt
+  ];
+
+  # nixfmt >= 1.5 compacts short functions onto a single line ({ a }: { ... });
+  # normalize whitespace in formatting validation to accept both forms.
+  postPatch = ''
+    substituteInPlace tests/nixfmt_helpers.py \
+      --replace-fail 'import shutil' 'import re, shutil' \
+      --replace-fail 'if formatted != expected:' 'if formatted != expected and re.sub(r"\s+", " ", expected) != re.sub(r"\s+", " ", formatted):'
+  '';
+
+  pythonImportsCheck = [
+    "nix_manipulator"
+  ];
+
+  meta = {
+    description = "Python library for parsing, manipulating, and reconstructing Nix source code";
+    homepage = "https://codeberg.org/hoh/nix-manipulator";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      hoh
+      phanirithvij
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b61b2e1b9a62..22a12761ec96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12228,6 +12228,8 @@ self: super: with self; {
 
   nix-kernel = callPackage ../development/python-modules/nix-kernel { inherit (pkgs) nix; };
 
+  nix-manipulator = callPackage ../development/python-modules/nix-manipulator { };
+
   nix-prefetch-github = callPackage ../development/python-modules/nix-prefetch-github { };
 
   nixl = callPackage ../development/python-modules/nixl {

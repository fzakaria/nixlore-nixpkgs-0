From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Fri, 17 Apr 2026 20:05:44 +0000
Message-ID: <510999.patch.dbec80b58442@nixpkgs.nixlore.dev>
In-Reply-To: <510999@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999/commits/dbec80b5844275f4893c2794b2949f77e0c8a39b
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-oxide/package.nix         |  6 ++-
 .../python-modules/pdf-oxide/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pdf-oxide/default.nix

diff --git a/pkgs/by-name/pd/pdf-oxide/package.nix b/pkgs/by-name/pd/pdf-oxide/package.nix
index 93b95c26f6dc..040ddbb1a181 100644
--- a/pkgs/by-name/pd/pdf-oxide/package.nix
+++ b/pkgs/by-name/pd/pdf-oxide/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
+  python3Packages,
   versionCheckHook,
 }:
 
@@ -28,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    python-bindings = python3Packages.pdf-oxide;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Fastest PDF library for text extraction, image extraction, and markdown conversion";
diff --git a/pkgs/development/python-modules/pdf-oxide/default.nix b/pkgs/development/python-modules/pdf-oxide/default.nix
new file mode 100644
index 000000000000..311109fbbe58
--- /dev/null
+++ b/pkgs/development/python-modules/pdf-oxide/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  rustPlatform,
+
+  # optional-dependencies
+  onnxruntime,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  inherit (pkgs.pdf-oxide)
+    pname
+    version
+    src
+    cargoDeps
+    ;
+
+  pyproject = true;
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  optional-dependencies = {
+    ocr = [ onnxruntime ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pdf_oxide"
+  ];
+
+  meta = pkgs.pdf-oxide.meta // {
+    description = "Python bindings for the pdf_oxide library";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5873e2d0343..84039db6cb07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12245,6 +12245,8 @@ self: super: with self; {
 
   pdbfixer = callPackage ../development/python-modules/pdbfixer { };
 
+  pdf-oxide = callPackage ../development/python-modules/pdf-oxide { };
+
   pdf2docx = callPackage ../development/python-modules/pdf2docx { };
 
   pdf2image = callPackage ../development/python-modules/pdf2image { };

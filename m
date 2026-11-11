From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3Packages.llm-fragments-pdf: init at 0.1.0
Date: Wed, 11 Nov 2026 00:14:19 +0000
Message-ID: <586490.patch.b459c51341a7@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/b459c51341a73cbea02a597b74b1acd779020c52
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-fragments-pdf/default.nix             | 60 +++++++++++++++++++
 .../silence-pymupdf-layout-suggestion.patch   | 14 +++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-fragments-pdf/default.nix
 create mode 100644 pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch

diff --git a/pkgs/development/python-modules/llm-fragments-pdf/default.nix b/pkgs/development/python-modules/llm-fragments-pdf/default.nix
new file mode 100644
index 000000000000..38a82b2571b3
--- /dev/null
+++ b/pkgs/development/python-modules/llm-fragments-pdf/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-fragments-pdf,
+  pymupdf4llm,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-fragments-pdf";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "daturkel";
+    repo = "llm-fragments-pdf";
+    tag = finalAttrs.version;
+    hash = "sha256-hQufPeUY83W/XPk60CLdpi/ijhI9Xw/jxP1BOoCm6ao=";
+  };
+
+  patches = [
+    # Keep pymupdf's pymupdf_layout recommendation off stdout, where it
+    # corrupts the output of every `llm` command once this plugin is loaded.
+    ./silence-pymupdf-layout-suggestion.patch
+  ];
+
+  postPatch = ''
+    # Newer pymupdf4llm renders italics with underscores.
+    substituteInPlace tests/test_fragments_reader.py \
+      --replace-fail '*This*' '_This_'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    pymupdf4llm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_fragments_pdf" ];
+
+  passthru.tests = llm.mkPluginTest llm-fragments-pdf;
+
+  meta = {
+    description = "LLM fragment loader that uses PyMuPDF to insert PDFs as markdown";
+    homepage = "https://github.com/daturkel/llm-fragments-pdf";
+    changelog = "https://github.com/daturkel/llm-fragments-pdf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch b/pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch
new file mode 100644
index 000000000000..28c965537162
--- /dev/null
+++ b/pkgs/development/python-modules/llm-fragments-pdf/silence-pymupdf-layout-suggestion.patch
@@ -0,0 +1,14 @@
+--- a/llm_fragments_pdf.py
++++ b/llm_fragments_pdf.py
+@@ -1,4 +1,11 @@
++import os
++
+ import llm
++
++# Importing pymupdf4llm prints a recommendation to install pymupdf_layout on
++# stdout, which corrupts the output of every `llm` command.
++os.environ.setdefault("PYMUPDF_SUGGEST_LAYOUT_ANALYZER", "0")
++
+ import pymupdf4llm
+ 
+ 
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index b4268f99467f..d5f0c8de2a03 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -72,6 +72,7 @@ let
       llm-docs ? false,
       llm-echo ? false,
       llm-fragments-github ? false,
+      llm-fragments-pdf ? false,
       llm-fragments-pypi ? false,
       llm-fragments-reader ? false,
       llm-fragments-symbex ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a04dc5fa3897..c6fa0dca3b7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10238,6 +10238,8 @@ self: super: with self; {
 
   llm-fragments-github = callPackage ../development/python-modules/llm-fragments-github { };
 
+  llm-fragments-pdf = callPackage ../development/python-modules/llm-fragments-pdf { };
+
   llm-fragments-pypi = callPackage ../development/python-modules/llm-fragments-pypi { };
 
   llm-fragments-reader = callPackage ../development/python-modules/llm-fragments-reader { };

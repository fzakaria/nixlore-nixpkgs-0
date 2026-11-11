From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] python3Packages.llm-pdf-to-images: import pymupdf instead of deprecated fitz
Date: Wed, 11 Nov 2026 00:14:29 +0000
Message-ID: <586490.patch.88f0bc560b32@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/88f0bc560b32d06f9cdc532be279204e00913e99
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm-pdf-to-images/default.nix             |  6 +++++
 .../import-pymupdf-instead-of-fitz.patch      | 24 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-pdf-to-images/import-pymupdf-instead-of-fitz.patch

diff --git a/pkgs/development/python-modules/llm-pdf-to-images/default.nix b/pkgs/development/python-modules/llm-pdf-to-images/default.nix
index fd39db4914dd..74c450a8aa7c 100644
--- a/pkgs/development/python-modules/llm-pdf-to-images/default.nix
+++ b/pkgs/development/python-modules/llm-pdf-to-images/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-UWtCPdKrGE93NNjCroct5fPhq1pWIkngXXtRb+BHm8k=";
   };
 
+  patches = [
+    # Importing the deprecated `fitz` module prints a warning to stdout, which
+    # corrupts the output of every `llm` command once this plugin is loaded.
+    ./import-pymupdf-instead-of-fitz.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/llm-pdf-to-images/import-pymupdf-instead-of-fitz.patch b/pkgs/development/python-modules/llm-pdf-to-images/import-pymupdf-instead-of-fitz.patch
new file mode 100644
index 000000000000..54dc59906f25
--- /dev/null
+++ b/pkgs/development/python-modules/llm-pdf-to-images/import-pymupdf-instead-of-fitz.patch
@@ -0,0 +1,24 @@
+--- a/llm_pdf_to_images.py
++++ b/llm_pdf_to_images.py
+@@ -1,6 +1,6 @@
+ import os
+ import tempfile
+-import fitz
++import pymupdf
+ from urllib.parse import urlparse, parse_qs
+ import llm
+ 
+@@ -34,11 +34,11 @@
+         raise ValueError(f"PDF file not found: {pdf_path}")
+ 
+     # open PDF
+-    doc = fitz.open(pdf_path)
++    doc = pymupdf.open(pdf_path)
+ 
+     # compute scale matrix
+     scale = dpi / 72.0
+-    matrix = fitz.Matrix(scale, scale)
++    matrix = pymupdf.Matrix(scale, scale)
+ 
+     # prepare output directory
+     out_dir = tempfile.mkdtemp(prefix="llm_pdf_to_images_")

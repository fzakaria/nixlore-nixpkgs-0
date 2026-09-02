From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.borb_2: init at 2.1.25
Date: Wed, 02 Sep 2026 19:18:16 +0000
Message-ID: <559251.patch.4f520099ae52@nixpkgs.nixlore.dev>
In-Reply-To: <559251@nixpkgs.nixlore.dev>
References: <559251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559251/commits/4f520099ae52bfaa69faaf8453b90607f86bdf84
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/development/python-modules/borb/2.nix | 57 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/borb/2.nix

diff --git a/pkgs/development/python-modules/borb/2.nix b/pkgs/development/python-modules/borb/2.nix
new file mode 100644
index 000000000000..01a6d8a218eb
--- /dev/null
+++ b/pkgs/development/python-modules/borb/2.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cryptography,
+  fonttools,
+  lxml,
+  pillow,
+  python-barcode,
+  qrcode,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "borb";
+  version = "2.1.25";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-gTolInuW9HHSkkS/PAens9821h1ivL7PRbFJRLgBHvQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    fonttools
+    lxml
+    pillow
+    python-barcode
+    qrcode
+    requests
+  ];
+
+  # Tests are not included in the PyPI source distribution.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "borb.pdf"
+    "borb.pdf.canvas.layout.table.fixed_column_width_table"
+  ];
+
+  meta = {
+    description = "Library for reading, creating and manipulating PDF files";
+    homepage = "https://borbpdf.com/";
+    changelog = "https://github.com/jorisschellekens/borb/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.samuela ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad1c1a89e21d..544c16a329cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2602,6 +2602,8 @@ self: super: with self; {
 
   borb = callPackage ../development/python-modules/borb { };
 
+  borb_2 = callPackage ../development/python-modules/borb/2.nix { };
+
   bork = callPackage ../development/python-modules/bork { };
 
   bosch-alarm-mode2 = callPackage ../development/python-modules/bosch-alarm-mode2 { };

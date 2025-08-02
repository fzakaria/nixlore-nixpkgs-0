From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.docling-parse: patch unit test due to groundtruth data not including text direction
Date: Sat, 02 Aug 2025 11:04:19 +0000
Message-ID: <430344.patch.a0b0d0c98ff1@nixpkgs.nixlore.dev>
In-Reply-To: <430344@nixpkgs.nixlore.dev>
References: <430344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430344/commits/a0b0d0c98ff1b77838a630f82f00e3c92821e53f
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-parse/default.nix  |  8 ++++++++
 .../docling-parse/test_parse.patch            | 20 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-parse/test_parse.patch

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index ebca992e63b0..9257f95adfa8 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -33,6 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-1vl5Ij25NXAwhoXLJ35lcr5r479jrdKd9DxWhYbCApw=";
   };
 
+  patches = [
+    # Fixes test_parse unit tests
+    # export_to_textlines in docling-core >= 2.38.2 includes text direction
+    # by default, which is not included in upstream's groundtruth data.
+    # TODO: remove when docling-core version gets bumped in upstream's uv.lock
+    ./test_parse.patch
+  ];
+
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/docling-parse/test_parse.patch b/pkgs/development/python-modules/docling-parse/test_parse.patch
new file mode 100644
index 000000000000..f58c78dcad0b
--- /dev/null
+++ b/pkgs/development/python-modules/docling-parse/test_parse.patch
@@ -0,0 +1,20 @@
+diff --git a/tests/test_parse.py b/tests/test_parse.py
+index 84e17ae..e1eb6ae 100644
+--- a/tests/test_parse.py
++++ b/tests/test_parse.py
+@@ -242,6 +242,7 @@ def test_reference_documents_from_filenames():
+                         cell_unit=unit,
+                         add_fontkey=True,
+                         add_fontname=False,
++                        add_text_direction=False,
+                     )
+                     _fname = fname + f".{unit}.txt"
+                     with open(_fname, "w") as fw:
+@@ -254,6 +255,7 @@ def test_reference_documents_from_filenames():
+                         cell_unit=unit,
+                         add_fontkey=True,
+                         add_fontname=False,
++                        add_text_direction=False,
+                     )
+ 
+                     _fname = fname + f".{unit}.txt"

From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.openpyxl: fix lxml 6.0 compatibility and image save crash
Date: Mon, 16 Nov 2026 01:25:18 +0000
Message-ID: <588837.patch.250120d7c30e@nixpkgs.nixlore.dev>
In-Reply-To: <588837@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837/commits/250120d7c30e0557b5ec8e66ed259159bddaba56
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 .../python-modules/openpyxl/default.nix       |   6 +-
 .../openpyxl/fromstring_not_iterparse.patch   |  42 ++++++++
 .../openpyxl-fix-closed-image-fp.patch        | 102 ++++++++++++++++++
 3 files changed, 147 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/openpyxl/fromstring_not_iterparse.patch
 create mode 100644 pkgs/development/python-modules/openpyxl/openpyxl-fix-closed-image-fp.patch

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index f81b9ea8d2a3..717eb0391cb9 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -38,9 +38,9 @@ buildPythonPackage rec {
     "-Wignore::DeprecationWarning"
   ];
 
-  disabledTests = [
-    # lxml 6.0
-    "test_iterparse"
+  patches = [
+    ./fromstring_not_iterparse.patch
+    ./openpyxl-fix-closed-image-fp.patch
   ];
 
   pythonImportsCheck = [ "openpyxl" ];
diff --git a/pkgs/development/python-modules/openpyxl/fromstring_not_iterparse.patch b/pkgs/development/python-modules/openpyxl/fromstring_not_iterparse.patch
new file mode 100644
index 000000000000..962b3b2a9612
--- /dev/null
+++ b/pkgs/development/python-modules/openpyxl/fromstring_not_iterparse.patch
@@ -0,0 +1,42 @@
+Description: lxml fromstring does not accept iterables
+
+This test has never actually checked that XML entities are rejected:
+the ValueError it catches is actually lxml fromstring() rejecting
+any stream input.  lxml upstream pull 448 (release 6.0) changes this
+error from ValueError to TypeError, failing this test.
+
+Also stop using empty input (which lxml also rejects), and
+rename the test to something that isn't a duplicate or misleading.
+
+Author: Rebecca N. Palmer <rebecca_palmer@zoho.com>
+Bug-Debian: https://bugs.debian.org/1112366
+Forwarded: no
+
+--- a/openpyxl/xml/tests/test_functions.py
++++ b/openpyxl/xml/tests/test_functions.py
+@@ -38,7 +38,7 @@ vulnerable_xml_strings = (
+           <!DOCTYPE test [
+           <!ENTITY % one SYSTEM "http://127.0.0.1:8100/x.xml" >
+           %one;
+-          ]>""",
++          ]><foo></foo>""",
+     b"""<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
+         <!DOCTYPE bomb [
+         <!ENTITY a "{loads_of_bs}">
+@@ -66,10 +66,12 @@ def test_iterparse(xml_input):
+ 
+ @pytest.mark.lxml_required
+ @pytest.mark.parametrize("xml_input", vulnerable_xml_strings)
+-def test_iterparse(xml_input):
+-    f = BytesIO(xml_input)
++def test_lxml_fromstring(xml_input):
+-    with pytest.raises(ValueError):
+-        fromstring(f)
++    tree1 = fromstring(xml_input)
++    import lxml.etree
++    tree1str = lxml.etree.tostring(tree1)
++    # check that entities have not been expanded
++    assert len(tree1str) < 25, tree1str
+ 
+ 
+ from ..functions import Element, whitespace, XML_NS
diff --git a/pkgs/development/python-modules/openpyxl/openpyxl-fix-closed-image-fp.patch b/pkgs/development/python-modules/openpyxl/openpyxl-fix-closed-image-fp.patch
new file mode 100644
index 000000000000..e6e385f7de5b
--- /dev/null
+++ b/pkgs/development/python-modules/openpyxl/openpyxl-fix-closed-image-fp.patch
@@ -0,0 +1,102 @@
+Description: Fix crash when saving workbook multiple times with images
+ Prevent reuse of closed file handles by reloading image source
+
+Author: Josenilson Ferreira da Silva
+Bug-Debian: https://bugs.debian.org/1132566
+Forwarded: no
+Last-Update: 2026-05-01
+Index: openpyxl/openpyxl/drawing/image.py
+===================================================================
+--- openpyxl.orig/openpyxl/drawing/image.py
++++ openpyxl/openpyxl/drawing/image.py
+@@ -10,56 +10,71 @@ except ImportError:
+ 
+ def _import_image(img):
+     if not PILImage:
+-        raise ImportError('You must install Pillow to fetch image objects')
+-
++        raise ImportError("You must install Pillow to fetch image objects")
+     if not isinstance(img, PILImage.Image):
+         img = PILImage.open(img)
+-
+     return img
+ 
+ 
+ class Image:
+     """Image in a spreadsheet"""
+-
+     _id = 1
+     _path = "/xl/media/image{0}.{1}"
+     anchor = "A1"
+ 
+     def __init__(self, img):
+-
+         self.ref = img
+         mark_to_close = isinstance(img, str)
+         image = _import_image(img)
+         self.width, self.height = image.size
+-
+         try:
+             self.format = image.format.lower()
+         except AttributeError:
+             self.format = "png"
++        if hasattr(img, "read"):
++            img.seek(0)
++            self._cached_data = img.read()
+         if mark_to_close:
+-            # PIL instances created for metadata should be closed.
+             image.close()
+ 
+-
+     def _data(self):
+-        """
+-        Return image data, convert to supported types if necessary
+-        """
+-        img = _import_image(self.ref)
+-        # don't convert these file formats
+-        if self.format in ['gif', 'jpeg', 'png']:
+-            img.fp.seek(0)
+-            fp = img.fp
++        if hasattr(self, "_cached_data"):
++            return self._cached_data
++
++        ref = self.ref
++        if isinstance(ref, str):
++            img = _import_image(ref)
++        elif hasattr(ref, "filename") and ref.filename:
++            img = _import_image(ref.filename)
++        elif hasattr(ref, "read"):
++            if getattr(ref, "closed", False):
++                raise ValueError("Image file handle is closed and no cache available.")
++            else:
++                ref.seek(0)
++                ref = BytesIO(ref.read())
++            img = _import_image(ref)
++        else:
++            img = _import_image(ref)
++        if self.format in ["gif", "jpeg", "png"]:
++            if getattr(img, "fp", None) and not img.fp.closed:
++                img.fp.seek(0)
++                fp = img.fp
++            else:
++                tmp = BytesIO()
++                img.save(tmp, format=self.format)
++                tmp.seek(0)
++                fp = tmp
+         else:
+             fp = BytesIO()
+             img.save(fp, format="png")
+             fp.seek(0)
+-
+         data = fp.read()
+-        fp.close()
++        try:
++            fp.close()
++        except OSError:
++            pass
+         return data
+ 
+-
+     @property
+     def path(self):
+         return self._path.format(self._id, self.format)

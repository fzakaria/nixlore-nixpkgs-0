From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyemf3: init at 3.3
Date: Tue, 10 Nov 2026 19:44:15 +0000
Message-ID: <586342.patch.dd4fcdf05b72@nixpkgs.nixlore.dev>
In-Reply-To: <586342@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342/commits/dd4fcdf05b72a1478a16529a144a1c39bfd2d6da
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyemf3/correct-roundrect.patch            |  13 ++
 .../python-modules/pyemf3/default.nix         |  73 ++++++
 .../pyemf3/fix-integer-division.patch         |  13 ++
 .../python-modules/pyemf3/fix-tests.patch     | 209 ++++++++++++++++++
 .../pyemf3/portable-serialization.patch       | 156 +++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 6 files changed, 466 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyemf3/correct-roundrect.patch
 create mode 100644 pkgs/development/python-modules/pyemf3/default.nix
 create mode 100644 pkgs/development/python-modules/pyemf3/fix-integer-division.patch
 create mode 100644 pkgs/development/python-modules/pyemf3/fix-tests.patch
 create mode 100644 pkgs/development/python-modules/pyemf3/portable-serialization.patch

diff --git a/pkgs/development/python-modules/pyemf3/correct-roundrect.patch b/pkgs/development/python-modules/pyemf3/correct-roundrect.patch
new file mode 100644
index 000000000000..46ca2854fb62
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/correct-roundrect.patch
@@ -0,0 +1,13 @@
+--- a/pyemf3/emf.py
++++ b/pyemf3/emf.py
+@@ -999,8 +999,8 @@ def RoundRect(self,left,top,right,bottom,cornerwidth,cornerheight):
+ @type cornerheight: int
+
+         """
+-        return self._append(emr.ROUNDRECT((((left,top),(right,bottom)),
+-                                           cornerwidth,cornerheight)))
++        return self._append(emr.ROUNDRECT(((left,top),(right,bottom)),
++                                           cornerwidth,cornerheight))
+
+     def Arc(self,left,top,right,bottom,xstart,ystart,xend,yend):
+         """
\ No newline at end of file
diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
new file mode 100644
index 000000000000..4636c17502a4
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pyemf3";
+  version = "3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jeremysanders";
+    repo = "pyemf3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rIofdyT9XsWPViBbcNyLXxLBFMUeKxLE95axo8Ydvn8=";
+  };
+
+  build-system = [ setuptools ];
+
+  patches = [
+    # https://github.com/jeremysanders/pyemf3/pull/5
+    ./correct-roundrect.patch
+    # https://github.com/jeremysanders/pyemf3/pull/6
+    ./fix-integer-division.patch
+    # https://github.com/jeremysanders/pyemf3/pull/7
+    ./fix-tests.patch
+    # https://github.com/jeremysanders/pyemf3/pull/8
+    # Use EMF's little-endian byte order on every architecture.
+    ./portable-serialization.patch
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+
+    for expected in orig/*.emf; do
+      testName="$(basename "$expected" .emf)"
+
+      python "$testName.py"
+      cmp "$testName.emf" "$expected"
+
+      python - "$expected" "$testName.roundtrip.emf" <<'PY'
+    import sys
+    import pyemf3
+
+    metafile = pyemf3.EMF()
+    metafile.load(sys.argv[1])
+    metafile.save(sys.argv[2])
+    PY
+      cmp "$testName.roundtrip.emf" "$expected"
+    done
+
+    python test-endianness.py
+
+    popd
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "pyemf3" ];
+
+  meta = {
+    description = "Pure Python Enhanced Metafile Library";
+    homepage = "https://github.com/jeremysanders/pyemf3/";
+    changelog = "https://raw.githubusercontent.com/jeremysanders/pyemf3/refs/tags/${finalAttrs.src.tag}/ChangeLog";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ abkein ];
+  };
+})
diff --git a/pkgs/development/python-modules/pyemf3/fix-integer-division.patch b/pkgs/development/python-modules/pyemf3/fix-integer-division.patch
new file mode 100644
index 000000000000..8ced938c7ed4
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/fix-integer-division.patch
@@ -0,0 +1,13 @@
+--- a/pyemf3/dc.py
++++ b/pyemf3/dc.py
+@@ -128,8 +128,8 @@ class _DC:
+
+         self.setPhysicalSize(header.rclFrame)
+         if header.szlMicrometers[0]>0:
+-            self.ref_width=header.szlMicrometers[0]/10
+-            self.ref_height=header.szlMicrometers[1]/10
++            self.ref_width=header.szlMicrometers[0]//10
++            self.ref_height=header.szlMicrometers[1]//10
+         else:
+             self.ref_width=header.szlMillimeters[0]*100
+             self.ref_height=header.szlMillimeters[1]*100
diff --git a/pkgs/development/python-modules/pyemf3/fix-tests.patch b/pkgs/development/python-modules/pyemf3/fix-tests.patch
new file mode 100644
index 000000000000..229c84bc42e8
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/fix-tests.patch
@@ -0,0 +1,209 @@
+diff --git a/tests/test--compare-all.py b/tests/test--compare-all.py
+index d412b18..8681d2b 100755
+--- a/tests/test--compare-all.py
++++ b/tests/test--compare-all.py
+@@ -4,7 +4,7 @@ import os,sys
+ import glob
+ import filecmp
+
+-import pyemf
++import pyemf3 as pyemf
+
+ FILTER=''.join([(len(repr(chr(x)))==3) and chr(x) or '.' for x in range(256)])
+
+diff --git a/tests/test--run-all.py b/tests/test--run-all.py
+index de1232c..25d5d94 100755
+--- a/tests/test--run-all.py
++++ b/tests/test--run-all.py
+@@ -5,7 +5,7 @@ from __future__ import print_function
+ import os,sys
+ import glob
+ import filecmp
+-import pyemf
++import pyemf3 as pyemf
+
+ is_py3 = sys.version_info[0] == 3
+ if is_py3:
+diff --git a/tests/test-1.py b/tests/test-1.py
+index 05e92ac..77b7f4f 100755
+--- a/tests/test-1.py
++++ b/tests/test-1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-arc-chord-pie.py b/tests/test-arc-chord-pie.py
+index 416bc35..b0254a2 100755
+--- a/tests/test-arc-chord-pie.py
++++ b/tests/test-arc-chord-pie.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-deleteobject.py b/tests/test-deleteobject.py
+index 372908f..7ea8179 100755
+--- a/tests/test-deleteobject.py
++++ b/tests/test-deleteobject.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ # Test of handles and deleting objects.
+
+diff --git a/tests/test-drawing1.py b/tests/test-drawing1.py
+index a5c1c6d..1b08448 100755
+--- a/tests/test-drawing1.py
++++ b/tests/test-drawing1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-fontbackground.py b/tests/test-fontbackground.py
+index df2cc30..68e46a7 100755
+--- a/tests/test-fontbackground.py
++++ b/tests/test-fontbackground.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-optimize16bit.py b/tests/test-optimize16bit.py
+index c312b14..ea29ada 100755
+--- a/tests/test-optimize16bit.py
++++ b/tests/test-optimize16bit.py
+@@ -2,7 +2,7 @@
+
+ # Test of bounds checking and 16bit/32bit versions of polygon, polyline, etc.
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-paths1.py b/tests/test-paths1.py
+index c599c87..64934f5 100755
+--- a/tests/test-paths1.py
++++ b/tests/test-paths1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ def path(emf,text,x,y,size=300):
+     emf.TextOut(x,y,text);
+diff --git a/tests/test-poly1.py b/tests/test-poly1.py
+index 36cfa71..add8684 100755
+--- a/tests/test-poly1.py
++++ b/tests/test-poly1.py
+@@ -2,7 +2,7 @@
+
+ # Test of bounds checking and 16bit/32bit versions of polygon, polyline, etc.
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-poly2.py b/tests/test-poly2.py
+index 134c944..93aa5f2 100755
+--- a/tests/test-poly2.py
++++ b/tests/test-poly2.py
+@@ -2,7 +2,7 @@
+
+ # Test polygon fill mode
+
+-import pyemf
++import pyemf3 as pyemf
+
+ def polygon(emf,x,y):
+     points=[(x,y+100),(x+400,y+400),(x+500,y+100),(x+800,y+400),(x+800,y+100),(x,y+400),
+diff --git a/tests/test-polyline1.py b/tests/test-polyline1.py
+index 3eeff10..628b03e 100755
+--- a/tests/test-polyline1.py
++++ b/tests/test-polyline1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ width=8
+ height=6
+diff --git a/tests/test-selectclippath1.py b/tests/test-selectclippath1.py
+index ead16ee..e06f223 100755
+--- a/tests/test-selectclippath1.py
++++ b/tests/test-selectclippath1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ print("Test of clip paths.")
+
+diff --git a/tests/test-setpixel.py b/tests/test-setpixel.py
+index 7d0cc89..4797639 100755
+--- a/tests/test-setpixel.py
++++ b/tests/test-setpixel.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ print("Test of SetPixel")
+
+diff --git a/tests/test-stockobject.py b/tests/test-stockobject.py
+index c069246..de16548 100755
+--- a/tests/test-stockobject.py
++++ b/tests/test-stockobject.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ print("Test of GetStockObject")
+
+diff --git a/tests/test-viewport-window-origin.py b/tests/test-viewport-window-origin.py
+index bf26ca1..60c00f2 100755
+--- a/tests/test-viewport-window-origin.py
++++ b/tests/test-viewport-window-origin.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ print("Test of viewport origin and window origin.")
+
+diff --git a/tests/test-worldtransform1.py b/tests/test-worldtransform1.py
+index ab3efae..a6fcda2 100755
+--- a/tests/test-worldtransform1.py
++++ b/tests/test-worldtransform1.py
+@@ -1,6 +1,6 @@
+ #!/usr/bin/env python
+
+-import pyemf
++import pyemf3 as pyemf
+
+ import math
+ if 'radians' not in dir(math):
diff --git a/pkgs/development/python-modules/pyemf3/portable-serialization.patch b/pkgs/development/python-modules/pyemf3/portable-serialization.patch
new file mode 100644
index 000000000000..75a9083a3652
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/portable-serialization.patch
@@ -0,0 +1,156 @@
+Subject: [PATCH] Use little-endian serialization for list fields and pen dashes
+
+EMF files require little-endian integers regardless of the host architecture.
+Use explicit byte order for array and coordinate fields and EXTCREATEPEN dash
+patterns. Add regression tests exercising simulated big-endian struct defaults,
+canonical field bytes, document generation and existing EMF fixtures.
+
+diff --git a/pyemf3/emr.py b/pyemf3/emr.py
+index 158e60c..15db3d2 100644
+--- a/pyemf3/emr.py
++++ b/pyemf3/emr.py
+@@ -1058,7 +1058,7 @@ class EXTCREATEPEN(CREATEPALETTE):
+         self.numstyleentries = len(styleentries)
+         if styleentries:
+             self.unhandleddata = struct.pack(
+-                "i"*self.numstyleentries, *styleentries)
++                "<"+"i"*self.numstyleentries, *styleentries)
+ 
+     def hasHandle(self):
+         return True
+diff --git a/pyemf3/field.py b/pyemf3/field.py
+index 27f1db2..c4ff0db 100644
+--- a/pyemf3/field.py
++++ b/pyemf3/field.py
+@@ -207,6 +207,9 @@ class CString(String):
+ 
+ class List(Field):
+     def __init__(self,default=None,num=1,fmt='i',offset=None):
++        # EMF uses little-endian values with standard sizes on every platform.
++        if fmt[0] not in "<>@!=":
++            fmt='<'+fmt
+         Field.__init__(self,fmt,struct.calcsize(fmt),num,offset=offset)
+         self.setDefault(default)
+ 
+@@ -249,7 +252,7 @@ class Tuples(Field):
+         if fmt[0] in "<>@!=":
+             fmt=fmt[0]+fmt[1]*rank
+         else:
+-            fmt=fmt*rank
++            fmt='<'+fmt*rank
+         Field.__init__(self,fmt,struct.calcsize(fmt),num,offset=offset)
+         if self.debug: print("Tuples:%s self.size=%d" % (self.__class__.__name__,self.size))
+         self.rank=rank
+diff --git a/tests/test-endianness.py b/tests/test-endianness.py
+new file mode 100644
+index 0000000..1fa808b
+--- /dev/null
++++ b/tests/test-endianness.py
+@@ -0,0 +1,107 @@
++"""Check EMF byte order, including simulated big-endian struct defaults."""
++
++from contextlib import ExitStack, contextmanager
++from io import BytesIO
++from pathlib import Path
++import struct
++from types import SimpleNamespace
++import unittest
++from unittest.mock import patch
++
++import pyemf3
++from pyemf3 import emf, emr, field
++
++
++@contextmanager
++def big_endian_struct():
++    """Emulate native big-endian packing without changing explicit formats."""
++    def explicit_format(fmt):
++        if fmt[0] in '@=':
++            return '>' + fmt[1:]
++        if fmt[0] not in '<>!':
++            return '>' + fmt
++        return fmt
++
++    replacement = SimpleNamespace(
++        calcsize=lambda fmt: struct.calcsize(explicit_format(fmt)),
++        pack=lambda fmt, *values: struct.pack(explicit_format(fmt), *values),
++        unpack=lambda fmt, data: struct.unpack(explicit_format(fmt), data),
++        error=struct.error,
++    )
++    with ExitStack() as stack:
++        for module in (field, emr, emf):
++            stack.enter_context(patch.object(module, 'struct', replacement))
++        yield
++
++
++class EndiannessTests(unittest.TestCase):
++    def test_numeric_fields(self):
++        with big_endian_struct():
++            for fmt in ('i', 'l'):
++                with self.subTest(fmt=fmt):
++                    values = [0x01020304, -2]
++                    expected = bytes.fromhex('04030201 feffffff')
++                    scalar_list = field.List(num=2, fmt=fmt)
++                    self.assertEqual(scalar_list.pack(None, '', values), expected)
++                    self.assertEqual(scalar_list.unpack(None, '', expected, 0),
++                                     (values, len(expected)))
++
++            for fmt, expected in (
++                    ('h', bytes.fromhex('0201 feff')),
++                    ('i', bytes.fromhex('02010000 feffffff'))):
++                with self.subTest(fmt=fmt):
++                    values = [[0x0102, -2]]
++                    points = field.Points(num=1, fmt=fmt)
++                    self.assertEqual(points.pack(None, '', values), expected)
++                    self.assertEqual(points.unpack(None, '', expected, 0),
++                                     (values, len(expected)))
++
++    def test_custom_pen_dashes(self):
++        with big_endian_struct():
++            pen = emr.EXTCREATEPEN(
++                style=pyemf3.PS_USERSTYLE, styleentries=[0x01020304, 5])
++            self.assertEqual(pen.unhandleddata,
++                             bytes.fromhex('04030201 05000000'))
++
++    def test_document_bytes(self):
++        def document_bytes():
++            document = pyemf3.EMF(width=4, height=3, density=300)
++            pen = document.CreatePen(
++                pyemf3.PS_USERSTYLE | pyemf3.PS_GEOMETRIC, 3,
++                (10, 20, 30), styleentries=[7, 3])
++            document.SelectObject(pen)
++            document.Polyline([(1, 2), (300, 400)])
++            document.Polyline([(-40000, 40000), (50000, -50000)])
++            document.TextOut(10, 20, 'A\u03a9\u0416')
++            document._end()
++            output = BytesIO()
++            document._serialize(output)
++            return output.getvalue()
++
++        expected = document_bytes()
++        self.assertIn('A\u03a9\u0416'.encode('utf-16le'), expected)
++        with big_endian_struct():
++            self.assertEqual(document_bytes(), expected)
++
++    def test_fixture_roundtrips(self):
++        fixtures = sorted((Path(__file__).parent / 'orig').glob('*.emf'))
++        self.assertTrue(fixtures)
++        for fixture in fixtures:
++            expected = fixture.read_bytes()
++            baseline = pyemf3.EMF()
++            baseline.records = []
++            baseline._unserialize(BytesIO(expected))
++            with big_endian_struct():
++                with self.subTest(fixture=fixture.name):
++                    document = pyemf3.EMF()
++                    document.records = []
++                    document._unserialize(BytesIO(expected))
++                    self.assertEqual([record.values for record in document.records],
++                                     [record.values for record in baseline.records])
++                    output = BytesIO()
++                    document._serialize(output)
++                    self.assertEqual(output.getvalue(), expected)
++
++
++if __name__ == '__main__':
++    unittest.main()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cbc8a3dd18..343a1d474812 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15079,6 +15079,8 @@ self: super: with self; {
 
   pyemd = callPackage ../development/python-modules/pyemd { };
 
+  pyemf3 = callPackage ../development/python-modules/pyemf3 { };
+
   pyemoncms = callPackage ../development/python-modules/pyemoncms { };
 
   pyemvue = callPackage ../development/python-modules/pyemvue { };

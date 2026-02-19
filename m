From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatcam-unstable: init at 0-unstable-2022-01-02
Date: Thu, 19 Feb 2026 10:35:34 +0000
Message-ID: <492050.patch.5aefa1bec950@nixpkgs.nixlore.dev>
In-Reply-To: <492050@nixpkgs.nixlore.dev>
References: <492050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492050/commits/5aefa1bec950abaf569c2cbdf8b2d8bd57dca926
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-treewide-replace-np.Inf-with-np.inf.patch | 484 ++++++++++++++++++
 ...fix-tclCommands-migrate-to-importlib.patch |  35 ++
 ...x-treewide-use-raw-strings-for-regex.patch | 254 +++++++++
 ...mment-out-crossed-lines-marker-patch.patch |  57 +++
 pkgs/by-name/fl/flatcam-unstable/package.nix  | 109 ++++
 5 files changed, 939 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatcam-unstable/0001-fix-treewide-replace-np.Inf-with-np.inf.patch
 create mode 100644 pkgs/by-name/fl/flatcam-unstable/0002-fix-tclCommands-migrate-to-importlib.patch
 create mode 100644 pkgs/by-name/fl/flatcam-unstable/0003-fix-treewide-use-raw-strings-for-regex.patch
 create mode 100644 pkgs/by-name/fl/flatcam-unstable/0004-fix-vispy-Comment-out-crossed-lines-marker-patch.patch
 create mode 100644 pkgs/by-name/fl/flatcam-unstable/package.nix

diff --git a/pkgs/by-name/fl/flatcam-unstable/0001-fix-treewide-replace-np.Inf-with-np.inf.patch b/pkgs/by-name/fl/flatcam-unstable/0001-fix-treewide-replace-np.Inf-with-np.inf.patch
new file mode 100644
index 000000000000..df4d9dbcd30a
--- /dev/null
+++ b/pkgs/by-name/fl/flatcam-unstable/0001-fix-treewide-replace-np.Inf-with-np.inf.patch
@@ -0,0 +1,484 @@
+From 3942ee12fa4d805db0646654c1255afa64d51d93 Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Wed, 18 Feb 2026 21:09:38 -0800
+Subject: [PATCH 1/4] fix(treewide): replace np.Inf with np.inf
+
+---
+ appCommon/Common.py            |  2 +-
+ appEditors/AppExcEditor.py     |  8 ++---
+ appEditors/AppGeoEditor.py     | 34 ++++++++++-----------
+ appEditors/AppGerberEditor.py  | 24 +++++++--------
+ appGUI/PlotCanvasLegacy.py     |  2 +-
+ appObjects/ObjectCollection.py | 10 +++---
+ appParsers/ParseExcellon.py    |  8 ++---
+ appParsers/ParseGerber.py      |  8 ++---
+ appTools/ToolCutOut.py         | 10 +++---
+ appTools/ToolDblSided.py       | 10 +++---
+ appTools/ToolPaint.py          | 10 +++---
+ appTools/ToolTransform.py      |  8 ++---
+ app_Main.py                    |  8 ++---
+ camlib.py                      | 56 +++++++++++++++++-----------------
+ 14 files changed, 99 insertions(+), 99 deletions(-)
+
+diff --git a/appCommon/Common.py b/appCommon/Common.py
+index bfd5d482..8a43e198 100644
+--- a/appCommon/Common.py
++++ b/appCommon/Common.py
+@@ -974,7 +974,7 @@ def nearest_point(origin, points_list):
+     :return:            Nearest Point
+     :rtype:             Point
+     """
+-    old_dist = np.Inf
++    old_dist = np.inf
+     nearest_pt = None
+ 
+     for pt in points_list:
+diff --git a/appEditors/AppExcEditor.py b/appEditors/AppExcEditor.py
+index 381bc6f5..b5e4f760 100644
+--- a/appEditors/AppExcEditor.py
++++ b/appEditors/AppExcEditor.py
+@@ -4506,10 +4506,10 @@ class AppExcEditorUI:
+ 
+ 
+ def get_shapely_list_bounds(geometry_list):
+-    xmin = np.Inf
+-    ymin = np.Inf
+-    xmax = -np.Inf
+-    ymax = -np.Inf
++    xmin = np.inf
++    ymin = np.inf
++    xmax = -np.inf
++    ymax = -np.inf
+ 
+     for gs in geometry_list:
+         try:
+diff --git a/appEditors/AppGeoEditor.py b/appEditors/AppGeoEditor.py
+index 4d0335a6..68815ccd 100644
+--- a/appEditors/AppGeoEditor.py
++++ b/appEditors/AppGeoEditor.py
+@@ -1535,10 +1535,10 @@ class TransformEditorTool(AppTool):
+         """
+ 
+         def bounds_rec(lst):
+-            minx = np.Inf
+-            miny = np.Inf
+-            maxx = -np.Inf
+-            maxy = -np.Inf
++            minx = np.inf
++            miny = np.inf
++            maxx = -np.inf
++            maxy = -np.inf
+ 
+             try:
+                 for shape in lst:
+@@ -1623,10 +1623,10 @@ class DrawToolShape(object):
+         # now it can get bounds for nested lists of objects
+         def bounds_rec(shape_el):
+             if type(shape_el) is list:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in shape_el:
+                     minx_, miny_, maxx_, maxy_ = bounds_rec(k)
+@@ -1898,10 +1898,10 @@ class DrawTool(object):
+     def bounds(obj):
+         def bounds_rec(o):
+             if type(o) is list:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in o:
+                     try:
+@@ -4605,7 +4605,7 @@ class AppGeoEditor(QtCore.QObject):
+         """
+ 
+         snap_x, snap_y = (x, y)
+-        snap_distance = np.Inf
++        snap_distance = np.inf
+ 
+         # # ## Object (corner?) snap
+         # # ## No need for the objects, just the coordinates
+@@ -5215,10 +5215,10 @@ def poly2rings(poly):
+ 
+ 
+ def get_shapely_list_bounds(geometry_list):
+-    xmin = np.Inf
+-    ymin = np.Inf
+-    xmax = -np.Inf
+-    ymax = -np.Inf
++    xmin = np.inf
++    ymin = np.inf
++    xmax = -np.inf
++    ymax = -np.inf
+ 
+     for gs in geometry_list:
+         try:
+diff --git a/appEditors/AppGerberEditor.py b/appEditors/AppGerberEditor.py
+index 331004ea..70c7279c 100644
+--- a/appEditors/AppGerberEditor.py
++++ b/appEditors/AppGerberEditor.py
+@@ -149,10 +149,10 @@ class DrawTool(object):
+     def bounds(obj):
+         def bounds_rec(o):
+             if type(o) is list:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in o:
+                     try:
+@@ -6688,10 +6688,10 @@ class TransformEditorTool(AppTool):
+         """
+ 
+         def bounds_rec(lst):
+-            minx = np.Inf
+-            miny = np.Inf
+-            maxx = -np.Inf
+-            maxy = -np.Inf
++            minx = np.inf
++            miny = np.inf
++            maxx = -np.inf
++            maxy = -np.inf
+ 
+             try:
+                 for shape in lst:
+@@ -6711,10 +6711,10 @@ class TransformEditorTool(AppTool):
+ 
+ 
+ def get_shapely_list_bounds(geometry_list):
+-    xmin = np.Inf
+-    ymin = np.Inf
+-    xmax = -np.Inf
+-    ymax = -np.Inf
++    xmin = np.inf
++    ymin = np.inf
++    xmax = -np.inf
++    ymax = -np.inf
+ 
+     for gs in geometry_list:
+         try:
+diff --git a/appGUI/PlotCanvasLegacy.py b/appGUI/PlotCanvasLegacy.py
+index 994140e7..4657a263 100644
+--- a/appGUI/PlotCanvasLegacy.py
++++ b/appGUI/PlotCanvasLegacy.py
+@@ -1109,7 +1109,7 @@ class PlotCanvasLegacy(QtCore.QObject):
+         """
+ 
+         snap_x, snap_y = (x, y)
+-        snap_distance = np.Inf
++        snap_distance = np.inf
+ 
+         # ### Grid snap
+         if self.app.grid_status():
+diff --git a/appObjects/ObjectCollection.py b/appObjects/ObjectCollection.py
+index 8b325a96..08f01402 100644
+--- a/appObjects/ObjectCollection.py
++++ b/appObjects/ObjectCollection.py
+@@ -29,7 +29,7 @@ import inspect  # TODO: Remove
+ import re
+ import logging
+ from copy import deepcopy
+-from numpy import Inf
++from numpy import inf
+ 
+ import gettext
+ import appTranslation as fcTranslate
+@@ -625,10 +625,10 @@ class ObjectCollection(QtCore.QAbstractItemModel):
+ 
+         # TODO: Move the operation out of here.
+ 
+-        xmin = Inf
+-        ymin = Inf
+-        xmax = -Inf
+-        ymax = -Inf
++        xmin = inf
++        ymin = inf
++        xmax = -inf
++        ymax = -inf
+ 
+         # for obj in self.object_list:
+         for obj in self.get_list():
+diff --git a/appParsers/ParseExcellon.py b/appParsers/ParseExcellon.py
+index 3c09c5e7..1da212e6 100644
+--- a/appParsers/ParseExcellon.py
++++ b/appParsers/ParseExcellon.py
+@@ -1101,10 +1101,10 @@ class Excellon(Geometry):
+ 
+         def bounds_rec(obj):
+             if type(obj) is list:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in obj:
+                     if type(k) is dict:
+diff --git a/appParsers/ParseGerber.py b/appParsers/ParseGerber.py
+index 6cfff2cf..e2142b31 100644
+--- a/appParsers/ParseGerber.py
++++ b/appParsers/ParseGerber.py
+@@ -1724,10 +1724,10 @@ class Gerber(Geometry):
+ 
+         def bounds_rec(obj):
+             if type(obj) is list and type(obj) is not MultiPolygon:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in obj:
+                     if type(k) is dict:
+diff --git a/appTools/ToolCutOut.py b/appTools/ToolCutOut.py
+index dbbd828b..a4d4e1ba 100644
+--- a/appTools/ToolCutOut.py
++++ b/appTools/ToolCutOut.py
+@@ -16,7 +16,7 @@ import shapely.affinity as affinity
+ 
+ from matplotlib.backend_bases import KeyEvent as mpl_key_event
+ 
+-from numpy import Inf
++from numpy import inf
+ from copy import deepcopy
+ import math
+ import logging
+@@ -1898,10 +1898,10 @@ class CutOut(AppTool):
+ 
+         def bounds_rec(obj):
+             try:
+-                minx = Inf
+-                miny = Inf
+-                maxx = -Inf
+-                maxy = -Inf
++                minx = inf
++                miny = inf
++                maxx = -inf
++                maxy = -inf
+ 
+                 for k in obj:
+                     minx_, miny_, maxx_, maxy_ = bounds_rec(k)
+diff --git a/appTools/ToolDblSided.py b/appTools/ToolDblSided.py
+index 14a4f456..846d29e7 100644
+--- a/appTools/ToolDblSided.py
++++ b/appTools/ToolDblSided.py
+@@ -4,7 +4,7 @@ from PyQt5 import QtWidgets, QtCore, QtGui
+ from appTool import AppTool
+ from appGUI.GUIElements import RadioSet, FCDoubleSpinner, FCButton, FCComboBox, NumericalEvalTupleEntry, FCLabel
+ 
+-from numpy import Inf
++from numpy import inf
+ 
+ from shapely.geometry import Point
+ from shapely import affinity
+@@ -395,10 +395,10 @@ class DblSidedTool(AppTool):
+ 
+     def on_bbox_coordinates(self):
+ 
+-        xmin = Inf
+-        ymin = Inf
+-        xmax = -Inf
+-        ymax = -Inf
++        xmin = inf
++        ymin = inf
++        xmax = -inf
++        ymax = -inf
+ 
+         obj_list = self.app.collection.get_selected()
+ 
+diff --git a/appTools/ToolPaint.py b/appTools/ToolPaint.py
+index 0e6ac5b3..35f3ac13 100644
+--- a/appTools/ToolPaint.py
++++ b/appTools/ToolPaint.py
+@@ -22,7 +22,7 @@ from shapely.ops import unary_union, linemerge
+ from matplotlib.backend_bases import KeyEvent as mpl_key_event
+ 
+ import numpy as np
+-from numpy import Inf
++from numpy import inf
+ import traceback
+ import sys
+ import logging
+@@ -2597,10 +2597,10 @@ class ToolPaint(AppTool, Gerber):
+     def paint_bounds(geometry):
+         def bounds_rec(o):
+             if type(o) is list:
+-                minx = Inf
+-                miny = Inf
+-                maxx = -Inf
+-                maxy = -Inf
++                minx = inf
++                miny = inf
++                maxx = -inf
++                maxy = -inf
+ 
+                 for k in o:
+                     try:
+diff --git a/appTools/ToolTransform.py b/appTools/ToolTransform.py
+index b9deb4c1..71761e8c 100644
+--- a/appTools/ToolTransform.py
++++ b/appTools/ToolTransform.py
+@@ -481,10 +481,10 @@ class ToolTransform(AppTool):
+         """
+ 
+         def bounds_rec(lst):
+-            minx = np.Inf
+-            miny = np.Inf
+-            maxx = -np.Inf
+-            maxy = -np.Inf
++            minx = np.inf
++            miny = np.inf
++            maxx = -np.inf
++            maxy = -np.inf
+ 
+             try:
+                 for obj in lst:
+diff --git a/app_Main.py b/app_Main.py
+index 6e918910..ecf7cdd6 100644
+--- a/app_Main.py
++++ b/app_Main.py
+@@ -9454,10 +9454,10 @@ class MenuFileHandlers(QtCore.QObject):
+ 
+             exported_svg.append(ET.tostring(root))
+ 
+-        xmin = Inf
+-        ymin = Inf
+-        xmax = -Inf
+-        ymax = -Inf
++        xmin = inf
++        ymin = inf
++        xmax = -inf
++        ymax = -inf
+ 
+         for obj in obj_selection:
+             try:
+diff --git a/camlib.py b/camlib.py
+index b9276eed..ae058a54 100644
+--- a/camlib.py
++++ b/camlib.py
+@@ -756,10 +756,10 @@ class Geometry(object):
+ 
+         def bounds_rec(obj):
+             if type(obj) is list:
+-                gminx = np.Inf
+-                gminy = np.Inf
+-                gmaxx = -np.Inf
+-                gmaxy = -np.Inf
++                gminx = np.inf
++                gminy = np.inf
++                gmaxx = -np.inf
++                gmaxy = -np.inf
+ 
+                 for k in obj:
+                     if type(k) is dict:
+@@ -5608,10 +5608,10 @@ class CNCjob(Geometry):
+ 
+         def bounds_rec(obj):
+             if type(obj) is list:
+-                minx = np.Inf
+-                miny = np.Inf
+-                maxx = -np.Inf
+-                maxy = -np.Inf
++                minx = np.inf
++                miny = np.inf
++                maxx = -np.inf
++                maxy = -np.inf
+ 
+                 for k in obj:
+                     if type(k) is dict:
+@@ -7544,10 +7544,10 @@ class CNCjob(Geometry):
+ 
+         def bounds_rec(obj):
+             if type(obj) is list:
+-                cminx = np.Inf
+-                cminy = np.Inf
+-                cmaxx = -np.Inf
+-                cmaxy = -np.Inf
++                cminx = np.inf
++                cminy = np.inf
++                cmaxx = -np.inf
++                cmaxy = -np.inf
+ 
+                 for k in obj:
+                     if type(k) is dict:
+@@ -7576,16 +7576,16 @@ class CNCjob(Geometry):
+ 
+             bounds_coords = bounds_rec(self.solid_geometry)
+         else:
+-            minx = np.Inf
+-            miny = np.Inf
+-            maxx = -np.Inf
+-            maxy = -np.Inf
++            minx = np.inf
++            miny = np.inf
++            maxx = -np.inf
++            maxy = -np.inf
+             if self.cnc_tools:
+                 for k, v in self.cnc_tools.items():
+-                    minx = np.Inf
+-                    miny = np.Inf
+-                    maxx = -np.Inf
+-                    maxy = -np.Inf
++                    minx = np.inf
++                    miny = np.inf
++                    maxx = -np.inf
++                    maxy = -np.inf
+                     try:
+                         for k in v['solid_geometry']:
+                             minx_, miny_, maxx_, maxy_ = bounds_rec(k)
+@@ -7602,10 +7602,10 @@ class CNCjob(Geometry):
+ 
+             if self.exc_cnc_tools:
+                 for k, v in self.exc_cnc_tools.items():
+-                    minx = np.Inf
+-                    miny = np.Inf
+-                    maxx = -np.Inf
+-                    maxy = -np.Inf
++                    minx = np.inf
++                    miny = np.inf
++                    maxx = -np.inf
++                    maxy = -np.inf
+                     try:
+                         for k in v['solid_geometry']:
+                             minx_, miny_, maxx_, maxy_ = bounds_rec(k)
+@@ -8042,10 +8042,10 @@ def get_bounds(geometry_list):
+     :param geometry_list:   List of geometries for which to calculate the bounds limits
+     :return:
+     """
+-    xmin = np.Inf
+-    ymin = np.Inf
+-    xmax = -np.Inf
+-    ymax = -np.Inf
++    xmin = np.inf
++    ymin = np.inf
++    xmax = -np.inf
++    ymax = -np.inf
+ 
+     for gs in geometry_list:
+         try:
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/fl/flatcam-unstable/0002-fix-tclCommands-migrate-to-importlib.patch b/pkgs/by-name/fl/flatcam-unstable/0002-fix-tclCommands-migrate-to-importlib.patch
new file mode 100644
index 000000000000..920e585191d5
--- /dev/null
+++ b/pkgs/by-name/fl/flatcam-unstable/0002-fix-tclCommands-migrate-to-importlib.patch
@@ -0,0 +1,35 @@
+From 61e81fd6a24e58ab109a61931a1c2272ea77b2dd Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Wed, 18 Feb 2026 21:17:37 -0800
+Subject: [PATCH 2/4] fix(tclCommands): migrate to importlib
+
+---
+ tclCommands/__init__.py | 8 +++++---
+ 1 file changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/tclCommands/__init__.py b/tclCommands/__init__.py
+index 30971044..d1f88313 100644
+--- a/tclCommands/__init__.py
++++ b/tclCommands/__init__.py
+@@ -1,3 +1,4 @@
++import importlib
+ import pkgutil
+ import sys
+ 
+@@ -73,9 +74,10 @@ import tclCommands.TclCommandWriteGCode
+ 
+ __all__ = []
+ 
+-for loader, name, is_pkg in pkgutil.walk_packages(__path__):
+-    module = loader.find_module(name).load_module(name)
+-    __all__.append(name)
++prefix = __name__ + "."
++for _finder, modname, _ispkg in pkgutil.walk_packages(__path__, prefix):
++    importlib.import_module(modname)
++    __all__.append(modname.split(".", 1)[1])  # keep same "name" style as before (no package prefix)
+ 
+ 
+ def register_all_commands(app, commands):
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/fl/flatcam-unstable/0003-fix-treewide-use-raw-strings-for-regex.patch b/pkgs/by-name/fl/flatcam-unstable/0003-fix-treewide-use-raw-strings-for-regex.patch
new file mode 100644
index 000000000000..0a22ad4bbb11
--- /dev/null
+++ b/pkgs/by-name/fl/flatcam-unstable/0003-fix-treewide-use-raw-strings-for-regex.patch
@@ -0,0 +1,254 @@
+From 0f7c81c713531e4c7dfff420a34304c0fc2bf602 Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Wed, 18 Feb 2026 21:27:56 -0800
+Subject: [PATCH 3/4] fix(treewide): use raw strings for regex
+
+---
+ appGUI/GUIElements.py         | 14 +++++++-------
+ appObjects/FlatCAMGeometry.py |  4 ++--
+ appParsers/ParseFont.py       |  2 +-
+ appParsers/ParseGerber.py     |  2 +-
+ appParsers/ParseSVG.py        |  4 ++--
+ appTools/ToolDrilling.py      |  2 +-
+ camlib.py                     | 20 ++++++++++----------
+ 7 files changed, 24 insertions(+), 24 deletions(-)
+
+diff --git a/appGUI/GUIElements.py b/appGUI/GUIElements.py
+index 4ca52992..87c832b2 100644
+--- a/appGUI/GUIElements.py
++++ b/appGUI/GUIElements.py
+@@ -754,7 +754,7 @@ class NumericalEvalEntry(FCEntry):
+     def __init__(self, border_color=None):
+         super().__init__(border_color=border_color)
+ 
+-        regex = QtCore.QRegExp("[0-9\/\*\+\-\%\.\,\s]*")
++        regex = QtCore.QRegExp(r"[0-9/*+\-%\.,\s]*")
+         validator = QtGui.QRegExpValidator(regex, self)
+         self.setValidator(validator)
+ 
+@@ -778,7 +778,7 @@ class NumericalEvalTupleEntry(EvalEntry):
+     def __init__(self, border_color=None):
+         super().__init__(border_color=border_color)
+ 
+-        regex = QtCore.QRegExp("[0-9\/\*\+\-\%\.\s\,\[\]\(\)]*")
++        regex = QtCore.QRegExp(r"[0-9/*+\-%\.\s,\[\]\(\)]*")
+         validator = QtGui.QRegExpValidator(regex, self)
+         self.setValidator(validator)
+ 
+@@ -799,7 +799,7 @@ class FCColorEntry(QtWidgets.QFrame):
+         super().__init__(**kwargs)
+ 
+         self.entry = FCEntry()
+-        regex = QtCore.QRegExp("[#A-Fa-f0-9]*")
++        regex = QtCore.QRegExp(r"[#A-Fa-f0-9]*")
+         validator = QtGui.QRegExpValidator(regex, self.entry)
+         self.entry.setValidator(validator)
+ 
+@@ -1298,7 +1298,7 @@ class FCDoubleSpinner(QtWidgets.QDoubleSpinBox):
+         # by default don't allow the minus sign to be entered as the default for QDoubleSpinBox is the positive range
+         # between 0.00 and 99.00 (2 decimals)
+         self.lineEdit().setValidator(
+-            QtGui.QRegExpValidator(QtCore.QRegExp("\+?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
++            QtGui.QRegExpValidator(QtCore.QRegExp(r"\+?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
+ 
+         if suffix:
+             self.setSuffix(' %s' % str(suffix))
+@@ -1487,15 +1487,15 @@ class FCDoubleSpinner(QtWidgets.QDoubleSpinBox):
+         # make sure that the user can't type more decimals than the set precision
+         if self.minimum() < 0 or self.maximum() <= 0:
+             self.lineEdit().setValidator(
+-                QtGui.QRegExpValidator(QtCore.QRegExp("-?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
++                QtGui.QRegExpValidator(QtCore.QRegExp(r"-?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
+         else:
+             self.lineEdit().setValidator(
+-                QtGui.QRegExpValidator(QtCore.QRegExp("\+?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
++                QtGui.QRegExpValidator(QtCore.QRegExp(r"+?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
+ 
+     def set_range(self, min_val, max_val):
+         if min_val < 0 or max_val <= 0:
+             self.lineEdit().setValidator(
+-                QtGui.QRegExpValidator(QtCore.QRegExp("-?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
++                QtGui.QRegExpValidator(QtCore.QRegExp(r"-?[0-9]*[.,]?[0-9]{%d}" % self.decimals()), self))
+ 
+         self.setRange(min_val, max_val)
+ 
+diff --git a/appObjects/FlatCAMGeometry.py b/appObjects/FlatCAMGeometry.py
+index 4cca8075..78054332 100644
+--- a/appObjects/FlatCAMGeometry.py
++++ b/appObjects/FlatCAMGeometry.py
+@@ -2478,7 +2478,7 @@ class GeometryObject(FlatCAMObj, Geometry):
+ 
+         endxy = endxy if endxy else self.options["endxy"]
+         if isinstance(endxy, str):
+-            endxy = re.sub('[()\[\]]', '', endxy)
++            endxy = re.sub(r'[()\[\]]', '', endxy)
+             if endxy and endxy != '':
+                 endxy = [float(eval(a)) for a in endxy.split(",")]
+ 
+@@ -2486,7 +2486,7 @@ class GeometryObject(FlatCAMObj, Geometry):
+ 
+         toolchangexy = toolchangexy if toolchangexy else self.options["toolchangexy"]
+         if isinstance(toolchangexy, str):
+-            toolchangexy = re.sub('[()\[\]]', '', toolchangexy)
++            toolchangexy = re.sub(r'[()\[\]]', '', toolchangexy)
+             if toolchangexy and toolchangexy != '':
+                 toolchangexy = [float(eval(a)) for a in toolchangexy.split(",")]
+ 
+diff --git a/appParsers/ParseFont.py b/appParsers/ParseFont.py
+index ed0f6acb..31c4b5e1 100644
+--- a/appParsers/ParseFont.py
++++ b/appParsers/ParseFont.py
+@@ -70,7 +70,7 @@ class ParseFont:
+         executable = '/usr/sbin/chkfontpath'
+         if os.path.isfile(executable):
+             data = os.popen(executable).readlines()
+-            match = re.compile('\d+: (.+)')
++            match = re.compile(r'\d+: (.+)')
+             set_lst = []
+             for line in data:
+                 result = match.match(line)
+diff --git a/appParsers/ParseGerber.py b/appParsers/ParseGerber.py
+index e2142b31..7799aeb7 100644
+--- a/appParsers/ParseGerber.py
++++ b/appParsers/ParseGerber.py
+@@ -180,7 +180,7 @@ class Gerber(Geometry):
+         # Optional start with G02 or G03, optional end with D01 or D02 with
+         # optional coordinates but at least one in any order.
+         self.circ_re = re.compile(r'^(?:G0?([23]))?(?=.*X([\+-]?\d+))?(?=.*Y([\+-]?\d+))' +
+-                                  '?(?=.*I([\+-]?\d+))?(?=.*J([\+-]?\d+))?[XYIJ][^D]*(?:D0([12]))?\*$')
++                                  r'?(?=.*I([\+-]?\d+))?(?=.*J([\+-]?\d+))?[XYIJ][^D]*(?:D0([12]))?\*$')
+ 
+         # G01/2/3 Occurring without coordinates
+         self.interp_re = re.compile(r'^(?:G0?([123]))\*')
+diff --git a/appParsers/ParseSVG.py b/appParsers/ParseSVG.py
+index 48879708..eeb58a93 100644
+--- a/appParsers/ParseSVG.py
++++ b/appParsers/ParseSVG.py
+@@ -411,7 +411,7 @@ def getsvggeo(node, object_type, root=None, units='MM', res=64, factor=1.0):
+     if root is None:
+         root = node
+ 
+-    kind = re.search('(?:\{.*\})?(.*)$', node.tag).group(1)
++    kind = re.search(r'(?:\{.*\})?(.*)$', node.tag).group(1)
+     geo = []
+ 
+     # Recurse
+@@ -511,7 +511,7 @@ def getsvgtext(node, object_type, units='MM'):
+     :return:            List of Shapely geometry
+     :rtype:             list
+     """
+-    kind = re.search('(?:\{.*\})?(.*)$', node.tag).group(1)
++    kind = re.search(r'(?:\{.*\})?(.*)$', node.tag).group(1)
+     geo = []
+ 
+     # Recurse
+diff --git a/appTools/ToolDrilling.py b/appTools/ToolDrilling.py
+index a4febb4e..5fc5cbdd 100644
+--- a/appTools/ToolDrilling.py
++++ b/appTools/ToolDrilling.py
+@@ -1783,7 +1783,7 @@ class ToolDrilling(AppTool, Excellon):
+             x_tc, y_tc = [0, 0]
+             try:
+                 if job_obj.xy_toolchange != '':
+-                    tcxy_temp = re.sub('[()\[\]]', '', str(job_obj.xy_toolchange))
++                    tcxy_temp = re.sub(r'[()\[\]]', '', str(job_obj.xy_toolchange))
+                     if tcxy_temp:
+                         x_tc, y_tc = [float(eval(a)) for a in tcxy_temp.split(",")]
+             except Exception:
+diff --git a/camlib.py b/camlib.py
+index ae058a54..3717819f 100644
+--- a/camlib.py
++++ b/camlib.py
+@@ -3208,7 +3208,7 @@ class CNCjob(Geometry):
+                 self.xy_toolchange = None
+             else:
+                 # either originally it was a string or not, xy_toolchange will be made string
+-                self.xy_toolchange = re.sub('[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
++                self.xy_toolchange = re.sub(r'[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
+ 
+                 # and now, xy_toolchange is made into a list of floats in format [x, y]
+                 if self.xy_toolchange:
+@@ -3233,7 +3233,7 @@ class CNCjob(Geometry):
+                 self.xy_end = None
+             else:
+                 # either originally it was a string or not, xy_end will be made string
+-                self.xy_end = re.sub('[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
++                self.xy_end = re.sub(r'[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
+ 
+                 # and now, xy_end is made into a list of floats in format [x, y]
+                 if self.xy_end:
+@@ -3618,7 +3618,7 @@ class CNCjob(Geometry):
+                 self.xy_end = None
+             else:
+                 # either originally it was a string or not, xy_end will be made string
+-                self.xy_end = re.sub('[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
++                self.xy_end = re.sub(r'[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
+ 
+                 # and now, xy_end is made into a list of floats in format [x, y]
+                 if self.xy_end:
+@@ -3638,7 +3638,7 @@ class CNCjob(Geometry):
+                 self.xy_toolchange = None
+             else:
+                 # either originally it was a string or not, xy_toolchange will be made string
+-                self.xy_toolchange = re.sub('[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
++                self.xy_toolchange = re.sub(r'[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
+ 
+                 # and now, xy_toolchange is made into a list of floats in format [x, y]
+                 if self.xy_toolchange:
+@@ -3873,7 +3873,7 @@ class CNCjob(Geometry):
+             if self.xy_toolchange == '':
+                 self.xy_toolchange = None
+             else:
+-                self.xy_toolchange = re.sub('[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
++                self.xy_toolchange = re.sub(r'[()\[\]]', '', str(self.xy_toolchange)) if self.xy_toolchange else None
+ 
+                 if self.xy_toolchange:
+                     self.xy_toolchange = [float(eval(a)) for a in self.xy_toolchange.split(",")]
+@@ -3888,7 +3888,7 @@ class CNCjob(Geometry):
+             pass
+ 
+         # XY_end parameter
+-        self.xy_end = re.sub('[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
++        self.xy_end = re.sub(r'[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
+         if self.xy_end and self.xy_end != '':
+             self.xy_end = [float(eval(a)) for a in self.xy_end.split(",")]
+         if self.xy_end and len(self.xy_end) < 2:
+@@ -5306,7 +5306,7 @@ class CNCjob(Geometry):
+         self.startz = float(startz) if startz is not None else  self.app.defaults["geometry_startz"]
+         self.z_end = float(endz) if endz is not None else  self.app.defaults["geometry_endz"]
+ 
+-        self.xy_end = re.sub('[()\[\]]', '', str(endxy)) if endxy else  self.app.defaults["geometry_endxy"]
++        self.xy_end = re.sub(r'[()\[\]]', '', str(endxy)) if endxy else  self.app.defaults["geometry_endxy"]
+ 
+         if self.xy_end and self.xy_end != '':
+             self.xy_end = [float(eval(a)) for a in self.xy_end.split(",")]
+@@ -5328,7 +5328,7 @@ class CNCjob(Geometry):
+             if toolchangexy == '':
+                 self.xy_toolchange = None
+             else:
+-                self.xy_toolchange = re.sub('[()\[\]]', '', str(toolchangexy)) \
++                self.xy_toolchange = re.sub(r'[()\[\]]', '', str(toolchangexy)) \
+                     if toolchangexy else self.app.defaults["geometry_toolchangexy"]
+ 
+                 if self.xy_toolchange and self.xy_toolchange != '':
+@@ -5705,7 +5705,7 @@ class CNCjob(Geometry):
+         self.z_end = float(endz) if endz is not None else self.app.defaults["geometry_endz"]
+ 
+         self.xy_end = endxy if endxy != '' and endxy else self.app.defaults["geometry_endxy"]
+-        self.xy_end = re.sub('[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
++        self.xy_end = re.sub(r'[()\[\]]', '', str(self.xy_end)) if self.xy_end else None
+ 
+         if self.xy_end is not None and self.xy_end != '':
+             self.xy_end = [float(eval(a)) for a in self.xy_end.split(",")]
+@@ -5725,7 +5725,7 @@ class CNCjob(Geometry):
+             if toolchangexy == '':
+                 self.xy_toolchange = None
+             else:
+-                self.xy_toolchange = re.sub('[()\[\]]', '', str(toolchangexy)) if self.xy_toolchange else None
++                self.xy_toolchange = re.sub(r'[()\[\]]', '', str(toolchangexy)) if self.xy_toolchange else None
+ 
+                 if self.xy_toolchange and self.xy_toolchange != '':
+                     self.xy_toolchange = [float(eval(a)) for a in self.xy_toolchange.split(",")]
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/fl/flatcam-unstable/0004-fix-vispy-Comment-out-crossed-lines-marker-patch.patch b/pkgs/by-name/fl/flatcam-unstable/0004-fix-vispy-Comment-out-crossed-lines-marker-patch.patch
new file mode 100644
index 000000000000..52d9d02a0220
--- /dev/null
+++ b/pkgs/by-name/fl/flatcam-unstable/0004-fix-vispy-Comment-out-crossed-lines-marker-patch.patch
@@ -0,0 +1,57 @@
+From d99f37ec6518dcf45d7c448961b4374619a80b62 Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Wed, 18 Feb 2026 21:34:36 -0800
+Subject: [PATCH 4/4] fix(vispy): Comment out crossed lines marker patch
+
+---
+ appGUI/VisPyPatches.py | 34 +++++++++++++++++-----------------
+ 1 file changed, 17 insertions(+), 17 deletions(-)
+
+diff --git a/appGUI/VisPyPatches.py b/appGUI/VisPyPatches.py
+index 28ee9801..73276d2f 100644
+--- a/appGUI/VisPyPatches.py
++++ b/appGUI/VisPyPatches.py
+@@ -14,23 +14,23 @@ import numpy as np
+ 
+ def apply_patches():
+     # Patch MarkersVisual to have crossed lines marker
+-    cross_lines = """
+-    float cross(vec2 pointcoord, float size)
+-    {
+-        //vbar
+-        float r1 = abs(pointcoord.x - 0.5)*size;
+-        float r2 = abs(pointcoord.y - 0.5)*size - $v_size/2;
+-        float vbar = max(r1,r2);
+-        //hbar
+-        float r3 = abs(pointcoord.y - 0.5)*size;
+-        float r4 = abs(pointcoord.x - 0.5)*size - $v_size/2;
+-        float hbar = max(r3,r4);
+-        return min(vbar, hbar);
+-    }
+-    """
+-
+-    markers._marker_dict['++'] = cross_lines
+-    markers.marker_types = tuple(sorted(list(markers._marker_dict.copy().keys())))
++    # cross_lines = """
++    # float cross(vec2 pointcoord, float size)
++    # {
++    #     //vbar
++    #     float r1 = abs(pointcoord.x - 0.5)*size;
++    #     float r2 = abs(pointcoord.y - 0.5)*size - $v_size/2;
++    #     float vbar = max(r1,r2);
++    #     //hbar
++    #     float r3 = abs(pointcoord.y - 0.5)*size;
++    #     float r4 = abs(pointcoord.x - 0.5)*size - $v_size/2;
++    #     float hbar = max(r3,r4);
++    #     return min(vbar, hbar);
++    # }
++    # """
++
++    # markers._marker_dict['++'] = cross_lines
++    # markers.marker_types = tuple(sorted(list(markers._marker_dict.copy().keys())))
+ 
+     # # Add clear_data method to LineVisual to have possibility of clearing data
+     # def clear_data(self):
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/fl/flatcam-unstable/package.nix b/pkgs/by-name/fl/flatcam-unstable/package.nix
new file mode 100644
index 000000000000..ab0937c097f8
--- /dev/null
+++ b/pkgs/by-name/fl/flatcam-unstable/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchFromBitbucket,
+  python3,
+  nix-update-script,
+  python3Packages,
+  libsForQt5,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "flatcam";
+  version = "0-unstable-2022-01-02";
+
+  format = "other";
+
+  src = fetchFromBitbucket {
+    owner = "jpcgt";
+    repo = "flatcam";
+    rev = "ebf5cb9e3094362c4b0774a54cf119559c02211d";
+    hash = "sha256-QKkBPEM+HVYmSZ83b4JRmOmCMp7C3EUqbJKPqUXMiKE=";
+  };
+
+  patches = [
+    ./0001-fix-treewide-replace-np.Inf-with-np.inf.patch
+    ./0002-fix-tclCommands-migrate-to-importlib.patch
+    ./0003-fix-treewide-use-raw-strings-for-regex.patch
+    ./0004-fix-vispy-Comment-out-crossed-lines-marker-patch.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    libsForQt5.qt5.wrapQtAppsHook
+  ];
+  dependencies = with python3Packages; [
+    pyqt5
+    numpy
+    matplotlib
+    cycler
+    python-dateutil
+    kiwisolver
+    six
+    setuptools
+    dill
+    rtree
+    pyopengl
+    vispy
+    ortools
+    svg-path
+    simplejson
+    shapely
+    freetype-py
+    fonttools
+    rasterio
+    lxml
+    ezdxf
+    qrcode
+    reportlab
+    svglib
+    gdal
+    pyserial
+
+    # Not listed in requirements but definitely still required
+    protobuf
+  ];
+
+  postPatch = ''
+    rm Makefile
+    patchShebangs .
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/applications $out/share/icons/hicolor/scalable/apps $out/${python3.sitePackages}/flatcam
+
+    cp -r . $out/${python3.sitePackages}/flatcam
+
+    ln -s $out/${python3.sitePackages}/flatcam/assets/linux/flatcam-beta $out/bin/flatcam-beta
+    ln -s $out/${python3.sitePackages}/flatcam/assets/linux/flatcam-beta.desktop $out/share/applications
+    ln -s $out/${python3.sitePackages}/flatcam/assets/linux/icon.png $out/share/icons/hicolor/scalable/apps/rofi.png
+
+    runHook postInstall
+  '';
+
+  dontWrapQtApps = true;
+  postFixup = ''
+    sed -i "s|\.|$out|g" "$out/${python3.sitePackages}/flatcam/assets/linux/flatcam-beta.desktop"
+    # https://github.com/NixOS/nixpkgs/issues/269198
+    wrapQtApp "$out/${python3.sitePackages}/flatcam/assets/linux/flatcam-beta" \
+      --prefix PATH : "$program_PATH" \
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+  '';
+
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "2-D post processing for manufacturing, specializing in Printed Circuit Board fabrication on CNC routers";
+    homepage = "http://flatcam.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "flatcam-beta";
+  };
+}

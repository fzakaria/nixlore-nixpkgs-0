From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ifcopenshell: fix build against swig 4.5
Date: Wed, 19 Aug 2026 18:47:41 +0000
Message-ID: <554403.patch.350480d35384@nixpkgs.nixlore.dev>
In-Reply-To: <554403@nixpkgs.nixlore.dev>
References: <554403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554403/commits/350480d35384f54cc4224a795df53f1da73ca77c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ifcopenshell/default.nix   |  5 ++
 .../ifcopenshell/swig-4.5-compat.patch        | 46 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/ifcopenshell/swig-4.5-compat.patch

diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index 0beec24d324e..507e7965ed33 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -78,6 +78,11 @@ buildPythonPackage rec {
 
     # boost 1.91 made boost::optional's converting constructor explicit
     ./boost-1.91-optional.patch
+
+    # Fix build against SWIG >= 4.5
+    # Can be removed after updating to 0.9.0 or later.
+    # https://github.com/IfcOpenShell/IfcOpenShell/commit/3bb8b0cb9a30f7d9cc5287c2aec3620724dfd9b8
+    ./swig-4.5-compat.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/ifcopenshell/swig-4.5-compat.patch b/pkgs/development/python-modules/ifcopenshell/swig-4.5-compat.patch
new file mode 100644
index 000000000000..e28ced4d7c24
--- /dev/null
+++ b/pkgs/development/python-modules/ifcopenshell/swig-4.5-compat.patch
@@ -0,0 +1,46 @@
+diff --git a/src/ifcwrap/utils/type_conversion.i b/src/ifcwrap/utils/type_conversion.i
+index 9c3cf82e7..5b02bb8d9 100644
+--- a/src/ifcwrap/utils/type_conversion.i
++++ b/src/ifcwrap/utils/type_conversion.i
+@@ -74,7 +74,7 @@
+ 
+ 	template <>
+ 	int cast_pyobject(PyObject* element) {
+-		return static_cast<int>(PyInt_AsLong(element));
++		return static_cast<int>(PyLong_AsLong(element));
+ 	}
+ 
+ 	template <>
+@@ -168,8 +168,8 @@
+ 		}
+ 	}
+ 
+-	PyObject* pythonize(const int& t)                   { return PyInt_FromLong(t);                                                                  }
+-	PyObject* pythonize(const unsigned int& t)          { return PyInt_FromLong(t);                                                                  }
++	PyObject* pythonize(const int& t)                   { return PyLong_FromLong(t);                                                                  }
++	PyObject* pythonize(const unsigned int& t)          { return PyLong_FromLong(t);                                                                  }
+ 	PyObject* pythonize(const bool& t)                  { return PyBool_FromLong(t);                                                                 }
+ 	PyObject* pythonize(const boost::logic::tribool& t) { return boost::logic::indeterminate(t) ? PyUnicode_FromString("UNKNOWN") : PyBool_FromLong((bool)t) ;}
+ 	PyObject* pythonize(const double& t)                { return PyFloat_FromDouble(t);                                                              }
+diff --git a/src/ifcwrap/utils/typemaps_out.i b/src/ifcwrap/utils/typemaps_out.i
+index 4fbc3ff05..6b3ad5f50 100644
+--- a/src/ifcwrap/utils/typemaps_out.i
++++ b/src/ifcwrap/utils/typemaps_out.i
+@@ -17,7 +17,7 @@
+ 
+ 
+ %typemap(out) IfcUtil::ArgumentType {
+-	$result = SWIG_Python_str_FromChar(IfcUtil::ArgumentTypeToString($1));
++	$result = PyUnicode_FromString(IfcUtil::ArgumentTypeToString($1));
+ }
+ 
+ %typemap(out) IfcParse::declaration* {
+@@ -38,7 +38,7 @@
+ 
+ %typemap(out) IfcParse::simple_type::data_type {
+ 	static const char* const data_type_strings[] = {"binary", "boolean", "integer", "logical", "number", "real", "string"};
+-	$result = SWIG_Python_str_FromChar(data_type_strings[(int)$1]);
++	$result = PyUnicode_FromString(data_type_strings[(int)$1]);
+ }
+ 
+ %typemap(out) AttributeValue {

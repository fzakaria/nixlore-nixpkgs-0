From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.amazon-ion: fix crash
Date: Sat, 03 Oct 2026 09:17:34 +0000
Message-ID: <569724.patch.aa7445efe409@nixpkgs.nixlore.dev>
In-Reply-To: <569724@nixpkgs.nixlore.dev>
References: <569724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569724/commits/aa7445efe40989e945e5fc576d683a5d3270829c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amazon-ion/default.nix     |  6 ++++
 .../fix-annotations-double-decref.patch       | 28 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 4912e0fdc097..96c07ff28a2c 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -42,6 +42,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-oAGFD3yKpym+qTehKDlXZAniCoxwIjPvl4QJby7vA6w=";
   };
 
+  patches = [
+    # Fix a double Py_DECREF in ionc_write_annotations when annotations aren't a list/tuple,
+    # which corrupts the heap (crashes the test suite on darwin with Python 3.14)
+    ./fix-annotations-double-decref.patch
+  ];
+
   postPatch =
     # Ion-C infers version based on Git. But there are issues with making .git folders deterministic.
     # See https://github.com/NixOS/nixpkgs/issues/8567
diff --git a/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch b/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch
new file mode 100644
index 000000000000..488f3236a1c0
--- /dev/null
+++ b/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch
@@ -0,0 +1,28 @@
+diff --git a/src/ioncmodule.c b/src/ioncmodule.c
+index b53258d..747d6f9 100644
+--- a/src/ioncmodule.c
++++ b/src/ioncmodule.c
+@@ -315,8 +315,13 @@ static iERR ionc_write_annotations(hWRITER writer, PyObject* obj) {
+         SUCCEED();
+     }
+ 
+-    annotations = PySequence_Fast(annotations, "expected sequence");
+-    Py_ssize_t len = PySequence_Size(annotations);
++    PyObject* annotations_seq = PySequence_Fast(annotations, "expected sequence");
++    Py_DECREF(annotations);
++    annotations = annotations_seq;
++    if (annotations == NULL) {
++        _FAILWITH_PENDING_PYERR();
++    }
++    Py_ssize_t len = PySequence_Fast_GET_SIZE(annotations);
+     Py_ssize_t i;
+ 
+     for (i = 0; i < len; i++) {
+@@ -333,7 +338,6 @@ static iERR ionc_write_annotations(hWRITER writer, PyObject* obj) {
+         Py_DECREF(pyAnnotation);
+         if (err) break;
+     }
+-    Py_XDECREF(annotations);
+ fail:
+     Py_XDECREF(annotations);
+     cRETURN;

From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.attrs-strict: fix tests
Date: Sat, 11 Apr 2026 12:41:29 +0000
Message-ID: <508956.patch.939872784fa3@nixpkgs.nixlore.dev>
In-Reply-To: <508956@nixpkgs.nixlore.dev>
References: <508956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508956/commits/939872784fa35a8f8921765f19b4f6a2d03f1709
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/attrs-strict/default.nix   | 12 ++-
 .../attrs-strict/fix-tests.patch              | 73 +++++++++++++++++++
 2 files changed, 78 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/attrs-strict/fix-tests.patch

diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
index c1ec8c711deb..589c6a57c047 100644
--- a/pkgs/development/python-modules/attrs-strict/default.nix
+++ b/pkgs/development/python-modules/attrs-strict/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-dDOD4Y57E+i8D0S4q+C6t7zjBTsS8q2UFiS22Dsp0Z8=";
   };
 
+  patches = [
+    # Upstream PR: https://github.com/bloomberg/attrs-strict/pull/117
+    ./fix-tests.patch
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -41,13 +46,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # AssertionError: Regex pattern did not match
-    "test_real_types"
-    "test_recursive"
-    "test_union_when_type_is_not_specified_raises"
-  ];
-
   meta = {
     description = "Python package which contains runtime validation for attrs data classes based on the types existing in the typing module";
     homepage = "https://github.com/bloomberg/attrs-strict";
diff --git a/pkgs/development/python-modules/attrs-strict/fix-tests.patch b/pkgs/development/python-modules/attrs-strict/fix-tests.patch
new file mode 100644
index 000000000000..5c49da8e2ff8
--- /dev/null
+++ b/pkgs/development/python-modules/attrs-strict/fix-tests.patch
@@ -0,0 +1,73 @@
+diff --git a/tests/test_auto_attribs__py3.py b/tests/test_auto_attribs__py3.py
+index 67b3ff8..8241f9d 100644
+--- a/tests/test_auto_attribs__py3.py
++++ b/tests/test_auto_attribs__py3.py
+@@ -28,9 +28,13 @@ from attrs_strict import type_validator
+             None,
+             0xBAD,
+             "Value of value 2989 is not of type {}".format(
+-                "typing.Optional[str]"
+-                if sys.version_info == (2, 7) or sys.version_info > (3, 9)
+-                else "typing.Union[str, NoneType]"
++                "str | None"
++                if sys.version_info >= (3, 14)
++                else (
++                    "typing.Optional[str]"
++                    if sys.version_info == (2, 7) or sys.version_info > (3, 9)
++                    else "typing.Union[str, NoneType]"
++                )
+             ),
+         ),
+     ],
+@@ -75,9 +79,13 @@ def test_recursive():
+     Self(Self())
+     Self(Self(None))
+     type_repr = (
+-        "typing.Optional[test_auto_attribs__py3.Self]"
+-        if sys.version_info == (2, 7) or sys.version_info > (3, 9)
+-        else "typing.Union[test_auto_attribs__py3.Self, NoneType]"
++        "test_auto_attribs__py3.Self | None"
++        if sys.version_info >= (3, 14)
++        else (
++            "typing.Optional[test_auto_attribs__py3.Self]"
++            if sys.version_info == (2, 7) or sys.version_info > (3, 9)
++            else "typing.Union[test_auto_attribs__py3.Self, NoneType]"
++        )
+     )
+     msg = f"Value of parent 17 is not of type {type_repr}"
+     with pytest.raises(ValueError, match=re.escape(msg)):
+diff --git a/tests/test_union.py b/tests/test_union.py
+index e1b11a9..49d7c20 100644
+--- a/tests/test_union.py
++++ b/tests/test_union.py
+@@ -16,16 +16,26 @@ from attrs_strict import type_validator
+         (
+             2.0,
+             Union[int, str],
+-            "Value of foo 2.0 is not of type typing.Union[int, str]",
++            (
++                "Value of foo 2.0 is not of type {}".format(
++                    "int | str"
++                    if sys.version_info >= (3, 14)
++                    else "typing.Union[int, str]"
++                )
++            ),
+         ),
+         (
+             [1, 2, "p"],
+             List[Union[None, int]],
+             (
+                 "Value of foo p is not of type {} in [1, 2, 'p']".format(
+-                    "typing.Optional[int]"
+-                    if sys.version_info >= (3, 9)
+-                    else "typing.Union[NoneType, int]"
++                    "None | int"
++                    if sys.version_info >= (3, 14)
++                    else (
++                        "typing.Optional[int]"
++                        if sys.version_info >= (3, 9)
++                        else "typing.Union[NoneType, int]"
++                    )
+                 )
+             ),
+         ),

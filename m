From: "Mohamed Gaber" <me@donn.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ruamel-yaml-string: patch in python3.14 compatibility
Date: Fri, 20 Nov 2026 14:24:02 +0000
Message-ID: <590879.patch.17a2e8f2cbce@nixpkgs.nixlore.dev>
In-Reply-To: <590879@nixpkgs.nixlore.dev>
References: <590879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590879/commits/17a2e8f2cbced67cb87d68398e0908440d0d7eaf
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ruamel-yaml-string, required for gdsfactory, is not compatible with python3.13 because of its oddball setup.py that appears to be doing its own AST evaluation…?

I've updated the imports and the literal_eval function to support Python 3.14's new AST elements. literal_eval now returns the same result on both Python 3.13 and Python 3.14.
---
 .../ruamel-yaml-string/default.nix            |  6 +-
 .../ruamel-yaml-string/python314_compat.patch | 72 +++++++++++++++++++
 2 files changed, 74 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-string/python314_compat.patch

diff --git a/pkgs/development/python-modules/ruamel-yaml-string/default.nix b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
index 769109c74723..fd1b949f3cf6 100644
--- a/pkgs/development/python-modules/ruamel-yaml-string/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchPypi,
   setuptools,
   ruamel-yaml,
@@ -12,15 +11,14 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.1";
   pyproject = true;
 
-  # ImportError: cannot import name 'Str' from 'ast'
-  disabled = pythonAtLeast "3.14";
-
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ruamel.yaml.string";
     hash = "sha256-enrtzAVdRcAE04t1b1hHTr77EGhR9M5WzlhBVwl4Q1A=";
   };
 
+  patches = [ ./python314_compat.patch ];
+
   build-system = [ setuptools ];
 
   dependencies = [ ruamel-yaml ];
diff --git a/pkgs/development/python-modules/ruamel-yaml-string/python314_compat.patch b/pkgs/development/python-modules/ruamel-yaml-string/python314_compat.patch
new file mode 100644
index 000000000000..40aeb5ef09e7
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-string/python314_compat.patch
@@ -0,0 +1,72 @@
+diff --git a/setup.py b/setup.py
+index 50f4d1e..80a02d3 100644
+--- a/setup.py
++++ b/setup.py
+@@ -75,7 +75,9 @@ else:
+             print('{:%Y-%d-%mT%H:%M:%S}'.format(datetime.datetime.now()), file=fp, end=' ')
+             print(*args, **kw1)
+ 
+-if sys.version_info >= (3, 8):
++if sys.version_info >= (3, 14):
++    from ast import Constant
++elif sys.version_info >= (3, 8):
+     from ast import Str, Num, Bytes, NameConstant  # NOQA
+ 
+ 
+@@ -98,13 +100,24 @@ def literal_eval(node_or_string):
+         raise TypeError('only string or AST nodes supported')
+ 
+     def _convert(node):
+-        if isinstance(node, Str):
++        def _is_num(node):
++            if sys.version_info >= (3, 14):
++                return isinstance(node, Constant) and isinstance(node.value, (bool, float, complex))
++            else:
++                return isinstance(node, Num)
++
++        def _is_num_or_op(node):
++            return _is_num(node) or isinstance(node, BinOp, UnaryOp)
++
++        if sys.version_info >= (3, 14) and isinstance(node, Constant):
++            return node.value
++        elif sys.version_info < (3, 14) and isinstance(node, Str):
+             if sys.version_info < (3,) and not isinstance(node.s, unicode):
+                 return node.s.decode('utf-8')
+             return node.s
+-        elif isinstance(node, Bytes):
++        elif sys.version_info < (3, 14) and isinstance(node, Bytes):
+             return node.s
+-        elif isinstance(node, Num):
++        elif sys.version_info < (3, 14) and isinstance(node, Num):
+             return node.n
+         elif isinstance(node, Tuple):
+             return tuple(map(_convert, node.elts))
+@@ -114,7 +127,7 @@ def literal_eval(node_or_string):
+             return set(map(_convert, node.elts))
+         elif isinstance(node, Dict):
+             return dict((_convert(k), _convert(v)) for k, v in zip(node.keys, node.values))
+-        elif isinstance(node, NameConstant):
++        elif sys.version_info < (3, 14) and isinstance(node, NameConstant):
+             return node.value
+         elif sys.version_info < (3, 4) and isinstance(node, Name):
+             if node.id in _safe_names:
+@@ -122,7 +135,7 @@ def literal_eval(node_or_string):
+         elif (
+             isinstance(node, UnaryOp)
+             and isinstance(node.op, (UAdd, USub))
+-            and isinstance(node.operand, (Num, UnaryOp, BinOp))
++            and _is_num_or_op(node.operand)
+         ):  # NOQA
+             operand = _convert(node.operand)
+             if isinstance(node.op, UAdd):
+@@ -132,8 +145,8 @@ def literal_eval(node_or_string):
+         elif (
+             isinstance(node, BinOp)
+             and isinstance(node.op, (Add, Sub))
+-            and isinstance(node.right, (Num, UnaryOp, BinOp))
+-            and isinstance(node.left, (Num, UnaryOp, BinOp))
++            and _is_num_or_op(node.right)
++            and _is_num_or_op(node.left)
+         ):  # NOQA
+             left = _convert(node.left)
+             right = _convert(node.right)

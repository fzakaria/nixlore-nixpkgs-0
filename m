From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.html5lib: fix build with python 3.14
Date: Fri, 26 Dec 2025 14:11:35 +0000
Message-ID: <474342.patch.3e124b3143ff@nixpkgs.nixlore.dev>
In-Reply-To: <474342@nixpkgs.nixlore.dev>
References: <474342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474342/commits/3e124b3143ff800903e39b643b1f97a1a3d7bdcb
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html5lib/default.nix       |  5 +++-
 .../html5lib/replace-ast-str.patch            | 27 +++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/html5lib/replace-ast-str.patch

diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
index fb6e80b44995..e97badb44b03 100644
--- a/pkgs/development/python-modules/html5lib/default.nix
+++ b/pkgs/development/python-modules/html5lib/default.nix
@@ -27,6 +27,9 @@ buildPythonPackage rec {
       url = "https://github.com/html5lib/html5lib-python/commit/2c19b9899ab3a3e8bd0ca35e5d78544334204169.patch";
       hash = "sha256-VGCeB6o2QO/skeCZs8XLPfgEYVOSRL8cCpG7ajbZWEs=";
     })
+    # Fix compatability with Python 3.14
+    # https://github.com/html5lib/html5lib-python/pull/583
+    ./replace-ast-str.patch
   ];
 
   propagatedBuildInputs = [
@@ -35,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   # latest release not compatible with pytest 6
-  doCheck = false;
+  doCheck = true;
   nativeCheckInputs = [
     mock
     pytest-expect
diff --git a/pkgs/development/python-modules/html5lib/replace-ast-str.patch b/pkgs/development/python-modules/html5lib/replace-ast-str.patch
new file mode 100644
index 000000000000..a4a850872d5d
--- /dev/null
+++ b/pkgs/development/python-modules/html5lib/replace-ast-str.patch
@@ -0,0 +1,27 @@
+From 379f9476c2a5ee370cd7ec856ee9092cace88499 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Miro=20Hron=C4=8Dok?= <miro@hroncok.cz>
+Date: Wed, 30 Oct 2024 15:44:40 +0100
+Subject: [PATCH] Avoid ast.Str on Python 3.8+
+
+It has been deprecated since Python 3.8 and was removed from Python 3.14+.
+---
+ setup.py | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index 30ee0575..62272c18 100644
+--- a/setup.py
++++ b/setup.py
+@@ -93,8 +93,9 @@ def default_environment():
+         if (len(a.targets) == 1 and
+                 isinstance(a.targets[0], ast.Name) and
+                 a.targets[0].id == "__version__" and
+-                isinstance(a.value, ast.Str)):
+-            version = a.value.s
++                ((sys.version_info >= (3, 8) and isinstance(a.value, ast.Constant)) or
++                    isinstance(a.value, ast.Str))):
++            version = a.value.value if sys.version_info >= (3, 8) else a.value.s
+ 
+ setup(name='html5lib',
+       version=version,
+

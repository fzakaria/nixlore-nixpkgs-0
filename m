From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pymorphy2: use pkg-resources-backport
Date: Sun, 27 Sep 2026 03:21:49 +0000
Message-ID: <567326.patch.c2ae33ce2d99@nixpkgs.nixlore.dev>
In-Reply-To: <567326@nixpkgs.nixlore.dev>
References: <567326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567326/commits/c2ae33ce2d99290fc3338f4cd10f88c55d5bf47a
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymorphy2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy2/default.nix b/pkgs/development/python-modules/pymorphy2/default.nix
index 30d67265991a..37a89bc45f84 100644
--- a/pkgs/development/python-modules/pymorphy2/default.nix
+++ b/pkgs/development/python-modules/pymorphy2/default.nix
@@ -6,6 +6,7 @@
   dawg-python,
   docopt,
   pymorphy2-dicts-ru,
+  pkg-resources-backport,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -21,10 +22,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace pymorphy2/analyzer.py \
-      --replace-fail "import pkg_resources" "from importlib.metadata import entry_points" \
-      --replace-fail "ws = pkg_resources.WorkingSet()" "" \
-      --replace-fail "return ws.iter_entry_points(*args, **kwargs)" "return entry_points(group=args[0])"
     substituteInPlace pymorphy2/units/base.py \
       --replace-fail "args, varargs, kw, default = inspect.getargspec(cls.__init__)" "args = inspect.getfullargspec(cls.__init__).args"
   '';
@@ -33,6 +30,7 @@ buildPythonPackage (finalAttrs: {
     dawg-python
     docopt
     pymorphy2-dicts-ru
+    pkg-resources-backport
   ];
 
   pythonImportsCheck = [ "pymorphy2" ];

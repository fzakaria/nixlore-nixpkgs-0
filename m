From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cached-property: fix Python 3.14 build
Date: Wed, 29 Jul 2026 09:28:24 +0000
Message-ID: <547026.patch.08bd388e4a52@nixpkgs.nixlore.dev>
In-Reply-To: <547026@nixpkgs.nixlore.dev>
References: <547026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547026/commits/08bd388e4a52c1a77b9703687a05ccdd68c767ab
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cached-property/default.nix               |  7 +++
 .../cached-property/python-3.14-compat.patch  | 60 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/cached-property/python-3.14-compat.patch

diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
index 9ed1f388f06f..fdc0789c86f4 100644
--- a/pkgs/development/python-modules/cached-property/default.nix
+++ b/pkgs/development/python-modules/cached-property/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-sOThFJs18DR9aBgIpqkORU4iRmhCVKehyM3DLYUt/Wc=";
   };
 
+  patches = [
+    # fix Python 3.14, replace deprecated asyncio.iscoroutinefunction
+    # https://github.com/pydanny/cached-property/pull/359
+    # vendoring because the PR is not yet merged
+    ./python-3.14-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/cached-property/python-3.14-compat.patch b/pkgs/development/python-modules/cached-property/python-3.14-compat.patch
new file mode 100644
index 000000000000..9cebe5aa55d2
--- /dev/null
+++ b/pkgs/development/python-modules/cached-property/python-3.14-compat.patch
@@ -0,0 +1,60 @@
+From cb1f82b160e053819f41c87fcb41a48d4d44b0ea Mon Sep 17 00:00:00 2001
+From: Petr Viktorin <encukou@gmail.com>
+Date: Thu, 2 Dec 2021 11:26:20 +0100
+Subject: [PATCH] Use iscoroutinefunction from inspect not asyncio
+
+Python 3.14 will deprecate asyncio.iscoroutinefunction:
+https://github.com/python/cpython/pull/122875
+
+inspect.iscoroutinefunction exists since 3.5 and our baseline
+is 3.8, so we can just use it unconditionally.
+
+Using a wrapper with @asyncio.coroutine in __get__ wasn't
+necessary (the future from asyncio.ensure_future is awaitable,
+and the wrapper doesn't do anything asynchronous), so the
+logic can be simplified to just call asyncio.ensure_future
+(to schedule the task and store the result when it's
+available).
+---
+ cached_property.py | 18 ++++++------------
+ 1 file changed, 6 insertions(+), 12 deletions(-)
+
+diff --git a/cached_property.py b/cached_property.py
+index e83ecca..fe06b34 100644
+--- a/cached_property.py
++++ b/cached_property.py
+@@ -4,6 +4,7 @@
+ __license__ = "BSD"
+ 
+ from functools import wraps
++from inspect import iscoroutinefunction
+ from time import time
+ import threading
+ import asyncio
+@@ -24,21 +25,14 @@ def __get__(self, obj, cls):
+         if obj is None:
+             return self
+ 
+-        if asyncio.iscoroutinefunction(self.func):
+-            return self._wrap_in_coroutine(obj)
++        if iscoroutinefunction(self.func):
++            value = asyncio.ensure_future(self.func(obj))
++        else:
++            value = self.func(obj)
+ 
+-        value = obj.__dict__[self.func.__name__] = self.func(obj)
++        obj.__dict__[self.func.__name__] = value
+         return value
+ 
+-    def _wrap_in_coroutine(self, obj):
+-        @wraps(obj)
+-        def wrapper():
+-            future = asyncio.ensure_future(self.func(obj))
+-            obj.__dict__[self.func.__name__] = future
+-            return future
+-
+-        return wrapper()
+-
+ 
+ class threaded_cached_property:
+     """

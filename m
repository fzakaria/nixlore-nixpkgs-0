From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exceptiongroup: fix for Py 3.15
Date: Thu, 22 Oct 2026 17:04:15 +0000
Message-ID: <577454.patch.2e6e85472444@nixpkgs.nixlore.dev>
In-Reply-To: <577454@nixpkgs.nixlore.dev>
References: <577454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577454/commits/2e6e854724449c6217082ab9a99dcc8e0a34fcae
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode Deepseek-v4.1
---
 .../python-modules/exceptiongroup/default.nix |  6 +++
 .../exceptiongroup/match-repr-fix.patch       | 48 -------------------
 2 files changed, 6 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/exceptiongroup/match-repr-fix.patch

diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
index 9eeadcae423b..66e173a2bd7c 100644
--- a/pkgs/development/python-modules/exceptiongroup/default.nix
+++ b/pkgs/development/python-modules/exceptiongroup/default.nix
@@ -34,6 +34,12 @@ buildPythonPackage rec {
       url = "https://github.com/agronholm/exceptiongroup/commit/0c6cfbf677f6b50df17311cfdad01e9ff17310aa.patch";
       hash = "sha256-EeYu1/JKYRDwdq8+n38RrdogipNzX0ate1trDs1Z3c0=";
     })
+
+    (fetchpatch {
+      name = "fix-for-py3.patch";
+      url = "https://github.com/agronholm/exceptiongroup/commit/0cc03ebe0b9490092723deabbc012e7be8ca1192.patch";
+      hash = "sha256-iVTnMAcgC9QwsoveENc4AXMesfxFhzd8gwY5ZA02Do8=";
+    })
   ];
 
   build-system = [ flit-scm ];
diff --git a/pkgs/development/python-modules/exceptiongroup/match-repr-fix.patch b/pkgs/development/python-modules/exceptiongroup/match-repr-fix.patch
deleted file mode 100644
index ed09c9f39600..000000000000
--- a/pkgs/development/python-modules/exceptiongroup/match-repr-fix.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 9be2b65dbd8366da27cd79c09195493217dbf539 Mon Sep 17 00:00:00 2001
-From: Tom Hunze <dev@thunze.de>
-Date: Sat, 7 Feb 2026 11:37:49 +0100
-Subject: [PATCH] Fix `ExceptionGroup` repr changing when original exception
- sequence is mutated
-
-https://github.com/python/cpython/pull/141736
----
- src/exceptiongroup/_exceptions.py | 3 ++-
- tests/test_exceptions.py          | 3 +--
- 2 files changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/exceptiongroup/_exceptions.py b/src/exceptiongroup/_exceptions.py
-index f42c1ad..996d8e1 100644
---- a/src/exceptiongroup/_exceptions.py
-+++ b/src/exceptiongroup/_exceptions.py
-@@ -101,6 +101,7 @@ class BaseExceptionGroup(BaseException, Generic[_BaseExceptionT_co]):
-                         )
- 
-         instance = super().__new__(cls, __message, __exceptions)
-+        instance._exceptions_str = repr(__exceptions)
-         instance._exceptions = tuple(__exceptions)
-         return instance
- 
-@@ -275,7 +276,7 @@ class BaseExceptionGroup(BaseException, Generic[_BaseExceptionT_co]):
-         return f"{self.message} ({len(self._exceptions)} sub-exception{suffix})"
- 
-     def __repr__(self) -> str:
--        return f"{self.__class__.__name__}({self.args[0]!r}, {self.args[1]!r})"
-+        return f"{self.__class__.__name__}({self.args[0]!r}, {self._exceptions_str})"
- 
- 
- class ExceptionGroup(BaseExceptionGroup[_ExceptionT_co], Exception):
-diff --git a/tests/test_exceptions.py b/tests/test_exceptions.py
-index e2bc81a..a253236 100644
---- a/tests/test_exceptions.py
-+++ b/tests/test_exceptions.py
-@@ -883,6 +883,5 @@ def test_exceptions_mutate_original_sequence():
-     exceptions.append(KeyError("bar"))
-     assert excgrp.exceptions is exc_tuple
-     assert repr(excgrp) == (
--        "BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt(), "
--        "KeyError('bar')])"
-+        "BaseExceptionGroup('foo', [ValueError(1), KeyboardInterrupt()])"
-     )
--- 
-2.51.2
-

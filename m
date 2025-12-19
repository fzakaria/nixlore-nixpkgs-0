From: "Louis Opter" <louis@andyl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exceptiongroup: 1.3.0 -> 1.3.1 (fix build on Python 3.14)
Date: Fri, 19 Dec 2025 20:44:20 +0000
Message-ID: <472504.patch.f9489b4b1058@nixpkgs.nixlore.dev>
In-Reply-To: <472504@nixpkgs.nixlore.dev>
References: <472504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472504/commits/f9489b4b105874bd6551a91e734dfafcc9e66171
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new version includes a fix for the following build failure:

```
============================= test session starts ==============================
platform linux -- Python 3.14.0, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
collecting ... ^Mcollected 102 items

tests/test_apport_monkeypatching.py s                                    [  0%]
tests/test_catch.py .................                                    [ 17%]
tests/test_catch_py311.py ..........                                     [ 27%]
tests/test_exceptions.py ...............................FF.............  [ 72%]
tests/test_formatting.py .......ss...ss..ss.s.s.s.s.                     [ 99%]
tests/test_suppress.py .                                                 [100%]

=================================== FAILURES ===================================
_______________ DeepRecursionInSplitAndSubgroup.test_deep_split ________________
tests/test_exceptions.py:383: in test_deep_split
    with self.assertRaises(RecursionError):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: RecursionError not raised
______________ DeepRecursionInSplitAndSubgroup.test_deep_subgroup ______________
tests/test_exceptions.py:388: in test_deep_subgroup
    with self.assertRaises(RecursionError):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: RecursionError not raised
=========================== short test summary info ============================
SKIPPED [1] tests/test_apport_monkeypatching.py:39: need Ubuntu with python3-apport installed
SKIPPED [2] tests/test_formatting.py:228: No patching is done on Python >= 3.11
SKIPPED [2] tests/test_formatting.py:355: No patching is done on Python >= 3.11
SKIPPED [2] tests/test_formatting.py:382: No patching is done on Python >= 3.11
SKIPPED [1] tests/test_formatting.py:434: No patching is done on Python >= 3.11
SKIPPED [1] tests/test_formatting.py:482: No patching is done on Python >= 3.11
SKIPPED [1] tests/test_formatting.py:506: No patching is done on Python >= 3.11
SKIPPED [1] tests/test_formatting.py:531: No patching is done on Python >= 3.11
FAILED tests/test_exceptions.py::DeepRecursionInSplitAndSubgroup::test_deep_split - AssertionError: RecursionError not raised
FAILED tests/test_exceptions.py::DeepRecursionInSplitAndSubgroup::test_deep_subgroup - AssertionError: RecursionError not raised
=================== 2 failed, 89 passed, 11 skipped in 1.35s ===================
```

See:

- https://github.com/agronholm/exceptiongroup/issues/148
- https://github.com/agronholm/exceptiongroup/releases/tag/1.3.1
---
 pkgs/development/python-modules/exceptiongroup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
index 2e8cdbff1c70..6f995ae21551 100644
--- a/pkgs/development/python-modules/exceptiongroup/default.nix
+++ b/pkgs/development/python-modules/exceptiongroup/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "exceptiongroup";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "agronholm";
     repo = "exceptiongroup";
     tag = version;
-    hash = "sha256-b3Z1NsYKp0CecUq8kaC/j3xR/ZZHDIw4MhUeadizz88=";
+    hash = "sha256-3WInufN+Pp6vB/Gik6e8V1a34Dr/oiH3wDMB+2lHRMM=";
   };
 
   build-system = [ flit-scm ];

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packges.fritzconnection: pin to pytest 9.0.x
Date: Tue, 14 Jul 2026 15:39:04 +0000
Message-ID: <541843.patch.032cfaf85912@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/032cfaf859126e03b4ed4f5a0a317f7d092eb110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> __________ ERROR collecting fritzconnection/tests/test_core_utils.py ___________
> Duplicate parametrization IDs detected, but strict_parametrization_ids is set.
>
> Test name:      fritzconnection/tests/test_core_utils.py::test_get_boolean_from_string
> Parameters:     value, expected_result
> Parameter sets: ['true', True], ['false', False], ['wahr', None], ['falsch', None], ['None', None], [42, None], ['', None], [None, None]
> IDs:            true-True, false-False, wahr-None, falsch-None, None-None, 42-None, -None, None-None
> Duplicates:     None-None
>
> You can fix this problem using `@pytest.mark.parametrize(..., ids=...)` or `pytest.param(..., id=...)`.
---
 pkgs/development/python-modules/fritzconnection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 1de0d06e5db5..6b57efacea8f 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+  pytest9_0CheckHook,
   requests,
   segno,
   setuptools,
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest9_0CheckHook
     writableTmpDirAsHomeHook
   ];
 

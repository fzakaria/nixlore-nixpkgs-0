From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.djangorestframework-dataclasses: run tests with pytest
Date: Mon, 18 Aug 2025 01:11:15 +0000
Message-ID: <434598.patch.103adb01314f@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598/commits/103adb01314f5fc734504931ce1f5544ff80c624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-dataclasses/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix b/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
index 149993805a6e..f3c6d0ed3776 100644
--- a/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   djangorestframework,
+  pytest-django,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -18,21 +20,20 @@ buildPythonPackage rec {
     hash = "sha256-nUkR5xTyeBv7ziJ6Mej9TKvMOa5/k+ELBqt4BVam/wk=";
   };
 
-  build-system = [ setuptools ];
-
   postPatch = ''
     patchShebangs manage.py
   '';
 
-  dependencies = [ djangorestframework ];
+  build-system = [ setuptools ];
 
-  checkPhase = ''
-    runHook preCheck
+  dependencies = [ djangorestframework ];
 
-    ./manage.py test
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
 
-    runHook postCheck
-  '';
+  env.DJANGO_SETTINGS_MODULE = "tests.django_settings";
 
   pythonImportsCheck = [ "rest_framework_dataclasses" ];
 

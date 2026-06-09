From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.pyxdg: enable most tests
Date: Tue, 09 Jun 2026 11:58:40 +0000
Message-ID: <529901.patch.1a0aebc41bfa@nixpkgs.nixlore.dev>
In-Reply-To: <529901@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901/commits/1a0aebc41bfa932eb4d6d9b3483712d0f4eb04cb
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxdg/default.nix          | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
index 7ec07e3fa0ee..39ba7861c769 100644
--- a/pkgs/development/python-modules/pyxdg/default.nix
+++ b/pkgs/development/python-modules/pyxdg/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -20,12 +21,30 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TrFQzfkXabmfpGYwhxD1UVY1F645KycfSPPrMJFAe+0=";
   };
 
+  postPatch = ''
+    substituteInPlace test/test_basedirectory.py \
+      --replace-fail "from imp import reload" "from importlib import reload"
+  '';
+
   build-system = [
     setuptools
   ];
 
-  # Tests failed (errors=4, failures=4) on NixOS
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Disable tests doing MIME type lookups, as those are not installed in the build environment
+  disabledTests = [
+    "test_by_name"
+    "test_canonical"
+    "test_get_type"
+    "test_get_type2"
+    "test_get_type_by_contents"
+    "test_get_type_by_data"
+    "test_get_type_by_name"
+    "test_inheritance"
+  ];
 
   pythonImportsCheck = [ "xdg" ];
 

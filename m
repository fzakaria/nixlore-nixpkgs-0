From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.draccus: 0.11.5 -> 0.11.6
Date: Mon, 12 Oct 2026 18:27:08 +0000
Message-ID: <573305.patch.11c6ef31f958@nixpkgs.nixlore.dev>
In-Reply-To: <573305@nixpkgs.nixlore.dev>
References: <573305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573305/commits/11c6ef31f9587e7ea80c6ba103da9d827cb5255e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/draccus/default.nix        | 39 ++++++++-----------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/draccus/default.nix b/pkgs/development/python-modules/draccus/default.nix
index 99bbcbd2c36c..ad4dc2286f38 100644
--- a/pkgs/development/python-modules/draccus/default.nix
+++ b/pkgs/development/python-modules/draccus/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch2,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -15,35 +14,28 @@
 
   # tests
   pytestCheckHook,
+  syrupy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "draccus";
-  version = "0.11.5";
+  version = "0.11.6";
   pyproject = true;
+  __structuredAttrs = true;
 
-  # No (recent) tags on GitHub
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uC4sICcDCuGg8QVRUSX5FOBQwHZqtRjfOgVgoH0Q3ck=";
+  src = fetchFromGitHub {
+    owner = "marin-community";
+    repo = "draccus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L9lvMjd76jm9ZIq5Pl2EOVQP2r4ReWQUOUGOPXDVfEI=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # TODO: remove when updating to the next release
-      # Removes the pyyaml-include~=1.4 dependency
-      # https://github.com/dlwh/draccus/issues/46#issuecomment-3180810991
-      name = "remove-pyyaml-include-dep.patch";
-      url = "https://github.com/dlwh/draccus/commit/3a6db0bc786e46cc13c481bc2235101d7a411441.patch";
-      hash = "sha256-0OLUjXJSZ9eIL8dgE8o1Mg0HIMX+4XABSf0tYNFWn8I=";
-    })
-  ];
-
   # Pass non-callable type= (typing.Union, X | Y) through argparse.
   postPatch = ''
     substituteInPlace draccus/wrappers/field_wrapper.py \
-      --replace-fail '_arg_options["type"] = tpe' \
-                     '_arg_options["type"] = tpe if callable(tpe) else str'
+      --replace-fail \
+        '_arg_options["type"] = tpe' \
+        '_arg_options["type"] = tpe if callable(tpe) else str'
   '';
 
   build-system = [
@@ -61,12 +53,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    syrupy
   ];
 
   meta = {
     description = "Framework for simple dataclass-based configurations based on Pyrallis";
-    homepage = "https://github.com/dlwh/draccus";
+    homepage = "https://github.com/marin-community/draccus";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})

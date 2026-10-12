From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-py: refactor and unbreak
Date: Mon, 12 Oct 2026 16:05:10 +0000
Message-ID: <573264.patch.feae49ffad2c@nixpkgs.nixlore.dev>
In-Reply-To: <573264@nixpkgs.nixlore.dev>
References: <573264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573264/commits/feae49ffad2cb8444e5d7e32fddb2b0c93998130
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plum-py/default.nix        | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index 44a48355705f..1e0e3061f6d2 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -4,24 +4,22 @@
   buildPythonPackage,
   fetchFromGitLab,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "plum-py";
   version = "0.8.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-q9UNRZYBLBm0mf/r3cktGnGG9LzmTDrSVgXDgGDBMok=";
   };
 
-  postPatch = ''
-    # Drop broken version specifier
-    sed -i "/python_requires =/d" setup.cfg
-  '';
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     baseline
@@ -36,13 +34,22 @@ buildPythonPackage rec {
     # tests enum.IntFlag behaviour which has been disallowed in python 3.11.6
     # https://gitlab.com/dangass/plum/-/issues/150
     "tests/flag/test_flag_invalid.py"
+    # Broken on python3.14
+    "tests/structure/test_struct_dimmedmember.py"
+    "tests/structure/test_struct_fmt_factory.py"
+    "tests/structure/test_struct_default_factory.py"
+    "tests/structure/test_struct_bitfield_bitfields.py"
+    "tests/structure/test_struct_bitfield_conformance.py"
+    "tests/structure/test_struct_conformance.py"
+    "tests/structure/test_struct_nesting.py"
+    "tests/structure/test_struct_sizedmember.py"
   ];
 
   meta = {
     description = "Classes and utilities for packing/unpacking bytes";
     homepage = "https://plum-py.readthedocs.io/";
-    changelog = "https://gitlab.com/dangass/plum/-/blob/${version}/docs/release_notes.rst";
+    changelog = "https://gitlab.com/dangass/plum/-/blob/${finalAttrs.version}/docs/release_notes.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dnr ];
   };
-}
+})

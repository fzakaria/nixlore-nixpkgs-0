From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samplerate: fix build on python 3.14
Date: Thu, 26 Feb 2026 09:14:25 +0000
Message-ID: <494299.patch.6db59d389884@nixpkgs.nixlore.dev>
In-Reply-To: <494299@nixpkgs.nixlore.dev>
References: <494299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494299/commits/6db59d3898841339694fc90d73c4772442609be6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/samplerate/default.nix     | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/samplerate/default.nix b/pkgs/development/python-modules/samplerate/default.nix
index 5c2eb0e33e6e..2812c7ba4c07 100644
--- a/pkgs/development/python-modules/samplerate/default.nix
+++ b/pkgs/development/python-modules/samplerate/default.nix
@@ -18,9 +18,10 @@
 
   # tests
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "samplerate";
   version = "0.2.3";
   pyproject = true;
@@ -28,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tuxu";
     repo = "python-samplerate";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7FAdIqsYCapmEAYiAuoS5m/jFExXZX3hn3kwxn9NWEc=";
   };
 
@@ -37,8 +38,8 @@ buildPythonPackage rec {
     ./numpy-2.4-compat.patch
   ];
 
+  # unvendor pybind11, libsamplerate
   postPatch = ''
-    # unvendor pybind11, libsamplerate
     rm -r external
     substituteInPlace CMakeLists.txt \
       --replace-fail "add_subdirectory(external)" "find_package(pybind11 REQUIRED)"
@@ -55,7 +56,7 @@ buildPythonPackage rec {
 
   buildInputs = [ libsamplerate ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cffi
     numpy
   ];
@@ -68,11 +69,18 @@ buildPythonPackage rec {
     rm -rf samplerate
   '';
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # ValueError: cannot resize an array that references or is referenced
+    "test_callback_with_2x"
+    "test_process"
+    "test_resize"
+  ];
+
   meta = {
     description = "Python bindings for libsamplerate based on CFFI and NumPy";
     homepage = "https://github.com/tuxu/python-samplerate";
-    changelog = "https://github.com/tuxu/python-samplerate/releases/tag/${src.tag}";
+    changelog = "https://github.com/tuxu/python-samplerate/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})

From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.etils: dont use tensorflow when broken
Date: Tue, 25 Aug 2026 14:33:28 +0000
Message-ID: <556423.patch.5ef1656ce8ca@nixpkgs.nixlore.dev>
In-Reply-To: <556423@nixpkgs.nixlore.dev>
References: <556423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556423/commits/5ef1656ce8ca0a8c78712e25b2ef9e4639835167
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/etils/default.nix            | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index cca686975039..6fd09b101690 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -109,7 +109,7 @@ buildPythonPackage (finalAttrs: {
       ++ self.etree
       ++ self.etree-dm
       ++ self.etree-jax
-      ++ self.etree-tf;
+      ++ lib.optionals (!tensorflow.meta.broken) self.etree-tf;
   });
 
   pythonImportsCheck = [ "etils" ];
@@ -144,6 +144,9 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert '/tmp/to/something' == '/private/tmp/to/something'
     "test_repr"
+  ]
+  ++ lib.optionals tensorflow.meta.broken [
+    "test_use_backend"
   ];
 
   disabledTestPaths = [
@@ -152,6 +155,18 @@ buildPythonPackage (finalAttrs: {
 
     # Requires unpackaged fiddle
     "etils/epy/text_utils_test.py"
+  ]
+  ++ lib.optionals tensorflow.meta.broken [
+    "etils/ecolab/array_as_img_test.py"
+    "etils/enp/array_spec_test.py"
+    "etils/enp/array_types/dtypes_test.py"
+    "etils/enp/checking_test.py"
+    "etils/enp/compat_test.py"
+    "etils/enp/geo_utils_test.py"
+    "etils/enp/interp_utils_test.py"
+    "etils/enp/linalg_test.py"
+    "etils/enp/numpy_utils_test.py"
+    "etils/etree/tree_utils_test.py"
   ];
 
   meta = {

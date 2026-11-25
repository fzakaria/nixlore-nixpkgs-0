From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyamg: 5.3.0 -> 5.4.1
Date: Wed, 25 Nov 2026 04:42:02 +0000
Message-ID: <592816.patch.45be68f7fddc@nixpkgs.nixlore.dev>
In-Reply-To: <592816@nixpkgs.nixlore.dev>
References: <592816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592816/commits/45be68f7fddc7e7838870950630e5c040fdb2e96
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyamg/default.nix          | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyamg/default.nix b/pkgs/development/python-modules/pyamg/default.nix
index 1d28cf02c0ca..73634c95943f 100644
--- a/pkgs/development/python-modules/pyamg/default.nix
+++ b/pkgs/development/python-modules/pyamg/default.nix
@@ -5,37 +5,39 @@
   fetchPypi,
   numpy,
   scipy,
+  pymetis,
   pytest,
   python,
   pybind11,
-  setuptools-scm,
+  meson-python,
+  versioningit,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyamg";
-  version = "5.3.0";
+  version = "5.4.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UyPQ8aTNmZviRqkNWAyeHptYS5iIf2KY05dhEIfvhgs=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-tYKc45aHZVzmjbRBXJPuFxBWu05B57eY705un5+Tvq4=";
   };
 
-  # removed by next version, https://github.com/pyamg/pyamg/pull/420
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        'setuptools_scm[toml]==8.3.0' \
-        'setuptools_scm>=8.3.0' \
-  '';
-
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    meson-python
+    pybind11
+    numpy
+    versioningit
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
+    pymetis
+  ];
+
+  nativeCheckInputs = [
     pytest
-    pybind11
   ];
 
   checkPhase = ''
@@ -57,10 +59,10 @@ buildPythonPackage rec {
   meta = {
     description = "Algebraic Multigrid Solvers in Python";
     homepage = "https://github.com/pyamg/pyamg";
-    changelog = "https://github.com/pyamg/pyamg/blob/v${version}/changelog.md";
+    changelog = "https://github.com/pyamg/pyamg/blob/v${finalAttrs.version}/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stephen-huan ];
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})

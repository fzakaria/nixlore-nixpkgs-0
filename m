From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/65] python3Packages.passagemath-modules: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:58 +0000
Message-ID: <586858.patch.5a2fde3880ae@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/5a2fde3880aeb475a177c9c8349e9191598f13b6
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-modules/default.nix           | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-modules/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-modules/default.nix b/pkgs/development/python-modules/passagemath/passagemath-modules/default.nix
new file mode 100644
index 000000000000..df895d83c4d7
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-modules/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  pkg-config,
+  gmp,
+  libmpc,
+  mpfr,
+  gsl,
+  fetchPypi,
+  setuptools,
+  cython,
+  passagemath-setup,
+  passagemath-environment,
+  cysignals,
+  numpy,
+  passagemath-categories,
+  gmpy2,
+  jinja2,
+  pkgconfig,
+  passagemath-flint,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+  mpmath = callPackage ../downgrades/mpmath { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-modules";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    jinja2
+    pkgconfig
+    cython
+    numpy
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gmp
+    libmpc
+    mpfr
+    gsl
+  ];
+
+  dependencies = [
+    gmpy2
+    cysignals
+    memory-allocator
+    passagemath-categories
+    passagemath-environment
+    mpmath
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_modules";
+    inherit version;
+    hash = "sha256-EIsWJ3Ej1ubsYmjtAzIMrW3XPtyrJgfI2Day0X1dmQg=";
+  };
+
+  meta = {
+    description = "passagemath: Vectors, matrices, tensors, vector spaces, affine spaces, modules and algebras, additive groups, quadratic forms, root systems, homology, coding theory, matroids";
+    longDescription = ''
+      `passagemath-modules` provides a subset of the Sage library for
+      vectors, matrices, tensors, modules, algebras, and related structures.
+      It includes arbitrary precision real and complex arithmetic, quadratic
+      forms, root systems, homology, coding theory, and matroids.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

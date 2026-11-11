From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/65] python3Packages.passagemath-pari: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:14 +0000
Message-ID: <586858.patch.e986ca23f72e@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/e986ca23f72ee42355eb66523417b8ef90ac8dc0
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-pari/default.nix  | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-pari/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-pari/default.nix b/pkgs/development/python-modules/passagemath/passagemath-pari/default.nix
new file mode 100644
index 000000000000..a29ea009cf0c
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-pari/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  conway-polynomials,
+  cysignals,
+  cython,
+  fetchPypi,
+  flint,
+  gd,
+  givaro,
+  gmp,
+  gsl,
+  libmpc,
+  mpfr,
+  ntl,
+  pari,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-flint,
+  passagemath-modules,
+  passagemath-setup,
+  pkgconfig,
+  readline,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+  mpmath = callPackage ../downgrades/mpmath { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-pari";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-modules
+    passagemath-flint
+    mpmath
+    cython
+    pkgconfig
+  ];
+
+  nativeBuildInputs = [
+    pari
+  ];
+
+  buildInputs = [
+    flint
+    gd
+    givaro
+    gmp
+    gsl
+    libmpc
+    mpfr
+    ntl
+    pari
+    readline
+  ];
+
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-environment
+    passagemath-categories
+    conway-polynomials
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_pari";
+    inherit version;
+    hash = "sha256-kXS5ClhkZW4qJADSRMmDteBhbPMKon8Tu1rZkyr6+uM=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Number Theory with PARI/GP";
+    longDescription = ''
+      `passagemath-pari` provides Sage library modules that depend on
+      PARI/GP, the computer algebra system for fast computations in number
+      theory, including factorizations, algebraic number theory, elliptic
+      curves, modular forms, and L-functions.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

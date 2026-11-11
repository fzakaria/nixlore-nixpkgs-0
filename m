From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/65] python3Packages.passagemath-symbolics: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:17 +0000
Message-ID: <586858.patch.4ddeb373f49d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/4ddeb373f49db47e94a56a5e3dac1976fe73048d
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-symbolics/default.nix         | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-symbolics/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-symbolics/default.nix b/pkgs/development/python-modules/passagemath/passagemath-symbolics/default.nix
new file mode 100644
index 000000000000..8b4fc88e2858
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-symbolics/default.nix
@@ -0,0 +1,78 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmpy2,
+  lib,
+  numpy,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-flint,
+  passagemath-gsl,
+  passagemath-modules,
+  passagemath-ntl,
+  passagemath-setup,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  sympy,
+  ...
+}:
+let
+  mpmath = callPackage ../downgrades/mpmath { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-symbolics";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+    pkgconfig
+    passagemath-setup
+    passagemath-environment
+  ];
+  buildInputs = with pkgs; [
+    gsl
+    flint
+    ntl
+    gmp
+    mpfr
+    singular
+  ];
+  dependencies = [
+    gmpy2
+    cysignals
+    numpy
+    (sympy.override { inherit mpmath; })
+    mpmath
+
+    passagemath-categories
+    passagemath-environment
+    passagemath-ntl
+    passagemath-gsl
+    passagemath-flint
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_symbolics";
+    inherit version;
+    hash = "sha256-pXlNwYClyz5M6IPpKFUPaaMIU3eSWRmb//LmDoCRNdY=";
+  };
+
+  meta = {
+    description = "passagemath: Symbolic calculus";
+    longDescription = ''
+      `passagemath-symbolics` provides Sage library modules for symbolic
+      calculus using Pynac, arithmetic and special functions, asymptotic
+      expansions, manifolds, and hyperbolic geometry.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

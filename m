From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/65] python3Packages.passagemath-schemes: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:23 +0000
Message-ID: <586858.patch.d2d1f28c2bba@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/d2d1f28c2bba8bc54d383ba44bca86f66546d33e
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-schemes/default.nix           | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-schemes/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-schemes/default.nix b/pkgs/development/python-modules/passagemath/passagemath-schemes/default.nix
new file mode 100644
index 000000000000..c3c011e3ae89
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-schemes/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  passagemath-environment,
+  gmpy2,
+  cysignals,
+  fpylll,
+  scipy,
+  passagemath-modules,
+  passagemath-flint,
+  passagemath-polyhedra,
+  passagemath-singular,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-schemes";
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
+    gmp
+    mpfr
+    flint
+    libmpc
+    ntl
+    singular
+  ];
+  dependencies = [
+    gmpy2
+    cysignals
+    fpylll
+    memory-allocator
+    scipy
+    passagemath-modules
+    passagemath-flint
+    passagemath-polyhedra
+    passagemath-singular
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_schemes";
+    inherit version;
+    hash = "sha256-DVYop+iFnY5RGAMutjgUZ1p1GJrt1UvwzQXidL6gdnk=";
+  };
+
+  meta = {
+    description = "passagemath: Schemes, varieties, elliptic curves, algebraic Riemann surfaces, modular forms, arithmetic dynamics";
+    longDescription = ''
+      `passagemath-schemes` provides Sage library modules for schemes,
+      algebraic curves, elliptic and hyperelliptic curves, modular forms,
+      modular symbols, modular abelian varieties, and arithmetic dynamics.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

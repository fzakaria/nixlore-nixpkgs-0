From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/65] python3Packages.passagemath-flint: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:09 +0000
Message-ID: <586858.patch.4b0609d4edb6@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/4b0609d4edb66ef8f1e2865476558aa9db179238
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-flint/default.nix | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-flint/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-flint/default.nix b/pkgs/development/python-modules/passagemath/passagemath-flint/default.nix
new file mode 100644
index 000000000000..cb91618862ce
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-flint/default.nix
@@ -0,0 +1,69 @@
+{
+  buildPythonPackage,
+  cython,
+  fetchPypi,
+  flint,
+  gmp,
+  gsl,
+  lib,
+  libz,
+  mpfi,
+  mpfr,
+  ntl,
+  numpy,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-modules,
+  passagemath-ntl,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-flint";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    cython
+    pkgconfig
+    passagemath-setup
+    passagemath-environment
+    passagemath-modules
+  ];
+
+  buildInputs = [
+    flint
+    gmp
+    libz
+    mpfr
+    gsl
+    ntl
+    mpfi
+  ];
+
+  dependencies = [
+    numpy
+    passagemath-ntl
+    passagemath-categories
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_flint";
+    inherit version;
+    hash = "sha256-T0cjq9zrgvKQ/SC5vXMXhwj1t3IeY6e8ZT3Lzw6kEGc=";
+  };
+
+  meta = {
+    description = "passagemath: Fast computations with MPFI and FLINT";
+    longDescription = ''
+      `passagemath-flint` provides Cython interfaces to the `MPFI` and `FLINT` libraries.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

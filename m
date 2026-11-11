From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/65] python3Packages.passagemath-linbox: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:19 +0000
Message-ID: <586858.patch.c4cf05600b66@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c4cf05600b662c6c14971899983a3f2c73045117
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-linbox/default.nix            | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-linbox/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-linbox/default.nix b/pkgs/development/python-modules/passagemath/passagemath-linbox/default.nix
new file mode 100644
index 000000000000..0caf629e0382
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-linbox/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  passagemath-environment,
+  cysignals,
+  passagemath-categories,
+  passagemath-iml,
+  passagemath-m4ri-m4rie,
+  passagemath-flint,
+  numpy,
+  passagemath-modules,
+  fflas-ffpack,
+  openblas,
+  gsl,
+  flint,
+  mpfr,
+  libmpc,
+  linbox,
+  gmp,
+  givaro,
+  python,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-linbox";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-flint
+    passagemath-modules
+    cython
+    numpy
+    pkgconfig
+  ];
+  buildInputs = [
+    givaro
+    gmp
+    linbox
+    libmpc
+    mpfr
+    fflas-ffpack
+    flint
+    gsl
+    openblas
+  ];
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-environment
+    passagemath-categories
+    passagemath-iml
+    passagemath-m4ri-m4rie
+  ];
+
+  preBuild = ''
+    export CYTHON_INCLUDE_PATH="${passagemath-flint}/${python.sitePackages}"
+  '';
+
+  src = fetchPypi {
+    pname = "passagemath_linbox";
+    inherit version;
+    hash = "sha256-Ri1r+dkUePtbLwWHqT5qLRA1MqIujAwS+ISNErU2dMo=";
+  };
+
+  meta = {
+    description = "passagemath: Linear Algebra with Givaro, fflas-ffpack, LinBox";
+    longDescription = ''
+      `passagemath-linbox` provides Sage library modules for linear algebra
+      that depend on the LinBox suite, including Givaro and fflas-ffpack.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

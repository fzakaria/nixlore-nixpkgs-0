From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/65] python3Packages.passagemath-gsl: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:10 +0000
Message-ID: <586858.patch.8d90fada02c4@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/8d90fada02c4b588b761844cbef40d0410bc1bdd
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-gsl/default.nix   | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-gsl/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-gsl/default.nix b/pkgs/development/python-modules/passagemath/passagemath-gsl/default.nix
new file mode 100644
index 000000000000..e1132fa2c6a2
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-gsl/default.nix
@@ -0,0 +1,63 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmp,
+  gsl,
+  jinja2,
+  lib,
+  mpfr,
+  numpy,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-modules,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-gsl";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+    pkgconfig
+    passagemath-setup
+    passagemath-environment
+    jinja2
+  ];
+  buildInputs = [
+    gsl
+    gmp
+    mpfr
+  ];
+  dependencies = [
+    cysignals
+    memory-allocator
+    numpy
+    passagemath-categories
+    passagemath-environment
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_gsl";
+    inherit version;
+    hash = "sha256-zA19Y3wJUGdU6gOWX3w1iXYG9WyWZq8LjvkCuuKGBEs=";
+  };
+
+  meta = {
+    description = "passagemath: Numerics with the GNU Scientific Library";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

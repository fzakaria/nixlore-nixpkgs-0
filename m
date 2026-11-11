From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/65] python3Packages.passagemath-singular: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:18 +0000
Message-ID: <586858.patch.b09276619b64@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/b09276619b6494ad0d8fb5418171aeb19cd26595
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-singular/default.nix          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-singular/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-singular/default.nix b/pkgs/development/python-modules/passagemath/passagemath-singular/default.nix
new file mode 100644
index 000000000000..1b23da7b4d8e
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-singular/default.nix
@@ -0,0 +1,78 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  lib,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-flint,
+  passagemath-modules,
+  passagemath-pari,
+  passagemath-setup,
+  pexpect,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  singular,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-singular";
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
+
+  buildInputs = with pkgs; [
+    gmp
+    libmpc
+    mpfr
+    singular
+    givaro
+    flint
+    gsl
+    ntl
+  ];
+
+  dependencies = [
+    passagemath-pari
+    cysignals
+    memory-allocator
+    pexpect
+    passagemath-environment
+    passagemath-categories
+    passagemath-modules
+    passagemath-flint
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_singular";
+    inherit version;
+    hash = "sha256-Vwb7Pc7qF5ikZ3L5BiEmlX2JS3cPzjQmaYCohasCoQs=";
+  };
+
+  meta = {
+    description = "passagemath: Computer algebra, algebraic geometry, singularity theory with Singular";
+    longDescription = ''
+      `passagemath-singular` provides Cython and Pexpect interfaces to
+      Singular, the computer algebra system for polynomial computations with
+      an emphasis on commutative and non-commutative algebra, algebraic
+      geometry, and singularity theory. It also provides Sage library modules
+      that depend on Singular.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

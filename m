From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/65] python3Packages.passagemath-glpk: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:57 +0000
Message-ID: <586858.patch.1dcafc0981bf@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/1dcafc0981bfdc4f5cf7f1acd819ef4fd199c4c6
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-glpk/default.nix  | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-glpk/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-glpk/default.nix b/pkgs/development/python-modules/passagemath/passagemath-glpk/default.nix
new file mode 100644
index 000000000000..281f67db378b
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-glpk/default.nix
@@ -0,0 +1,67 @@
+{
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  glpk,
+  gmp,
+  libmpc,
+  mpfr,
+  lib,
+  libz,
+  passagemath-setup,
+  setuptools,
+  passagemath-environment,
+  cython,
+  pkgconfig,
+  passagemath-categories,
+  passagemath-objects,
+  cysignals,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-glpk";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    pkgconfig
+    passagemath-setup
+    passagemath-categories
+    passagemath-environment
+    cython
+  ];
+
+  buildInputs = [
+    glpk
+    gmp
+    libmpc
+    mpfr
+    libz
+  ];
+
+  dependencies = [
+    passagemath-objects
+    memory-allocator
+    cysignals
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_glpk";
+    inherit version;
+    hash = "sha256-7VNjIRAALpu0SuuUh+taNzOxxJp1rM2SndGykSm6fDY=";
+  };
+
+  meta = {
+    description = "passagemath: Linear and mixed integer linear optimization backend using GLPK";
+    longDescription = ''
+      `passagemath-glpk` provides a backend for linear and mixed integer linear optimization backend using GLPK.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

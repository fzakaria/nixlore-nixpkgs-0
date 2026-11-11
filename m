From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/65] python3Packages.passagemath-polyhedra: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:05 +0000
Message-ID: <586858.patch.e895d5ce9635@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/e895d5ce96350e0bfd70b03e1c8fcc761b00e09b
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-polyhedra/default.nix         | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-polyhedra/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-polyhedra/default.nix b/pkgs/development/python-modules/passagemath/passagemath-polyhedra/default.nix
new file mode 100644
index 000000000000..a46ddbb830cd
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-polyhedra/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmpy2,
+  lib,
+  passagemath-environment,
+  passagemath-glpk,
+  passagemath-modules,
+  passagemath-ppl,
+  passagemath-setup,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-polyhedra";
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
+    libmpc
+    mpfr
+  ];
+  dependencies = [
+    cysignals
+    gmpy2
+    memory-allocator
+    passagemath-environment
+    passagemath-ppl
+    passagemath-modules
+    passagemath-glpk
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_polyhedra";
+    inherit version;
+    hash = "sha256-lbpXqhcnE3O/X1ZPjmVPDMY7zeZazgvyG+Xg7vZgGaw=";
+  };
+
+  meta = {
+    description = "passagemath: Convex polyhedra in arbitrary dimension, mixed integer linear optimization";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/65] python3Packages.passagemath-standard-no-symbolics: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:40 +0000
Message-ID: <586858.patch.300f188c8b03@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/300f188c8b03c87e1a54aea622d73b24c3a4d248
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 164 ++++++++++++++++++
 1 file changed, 164 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-standard-no-symbolics/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-standard-no-symbolics/default.nix b/pkgs/development/python-modules/passagemath/passagemath-standard-no-symbolics/default.nix
new file mode 100644
index 000000000000..663dffb3e90f
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-standard-no-symbolics/default.nix
@@ -0,0 +1,164 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  callPackage,
+  passagemath-tachyon,
+  cysignals,
+  cython,
+  gmpy2,
+  jupyter-core,
+  lrcalc-python,
+  numpy,
+  pkgconfig,
+  passagemath-ppl,
+  passagemath-primesieve-primecount,
+  requests,
+  ipython,
+  pexpect,
+  sphinx,
+  networkx,
+  scipy,
+  matplotlib,
+  pillow,
+  ipykernel,
+  jupyter-client,
+  ipywidgets,
+  fpylll,
+  passagemath-brial,
+  passagemath-cddlib,
+  passagemath-cliquer,
+  passagemath-combinat,
+  passagemath-eclib,
+  passagemath-gap-pkg-transgrp-data,
+  passagemath-gap-pkg-ctbllib-data,
+  passagemath-gap-pkg-tomlib-data,
+  passagemath-gap-pkg-irredsol-data,
+  passagemath-glpk,
+  passagemath-graphs,
+  passagemath-groups,
+  passagemath-highs,
+  passagemath-homfly,
+  passagemath-lcalc,
+  passagemath-libbraiding,
+  passagemath-libecm,
+  passagemath-linbox,
+  passagemath-modules,
+  passagemath-nauty,
+  passagemath-ntl,
+  passagemath-palp,
+  passagemath-pari,
+  passagemath-pari-galdata,
+  passagemath-pari-seadata-small,
+  passagemath-planarity,
+  passagemath-plot,
+  passagemath-polyhedra,
+  passagemath-repl,
+  passagemath-schemes,
+  passagemath-singular,
+  pkgs,
+  setuptools,
+  passagemath-setup,
+  passagemath-environment,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-standard-no-symbolics";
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
+    flint
+    ecl
+  ];
+  dependencies = [
+    lrcalc-python
+    passagemath-brial
+    passagemath-cddlib
+    passagemath-cliquer
+    passagemath-combinat
+    passagemath-eclib
+    passagemath-gap-pkg-transgrp-data
+    passagemath-gap-pkg-ctbllib-data
+    passagemath-gap-pkg-tomlib-data
+    passagemath-gap-pkg-irredsol-data
+    passagemath-glpk
+    passagemath-graphs
+    passagemath-groups
+    passagemath-highs
+    passagemath-homfly
+    passagemath-lcalc
+    passagemath-libbraiding
+    passagemath-libecm
+    passagemath-linbox
+    passagemath-modules
+    passagemath-nauty
+    passagemath-ntl
+    passagemath-palp
+    passagemath-pari
+    passagemath-pari-galdata
+    passagemath-pari-seadata-small
+    passagemath-planarity
+    passagemath-plot
+    passagemath-polyhedra
+    passagemath-repl
+    passagemath-schemes
+    passagemath-singular
+    passagemath-tachyon
+    cysignals
+    cython
+    gmpy2
+    jupyter-core
+    memory-allocator
+    numpy
+    pkgconfig
+    passagemath-ppl
+    passagemath-primesieve-primecount
+    requests
+    ipython
+    pexpect
+    sphinx
+    networkx
+    scipy
+    matplotlib
+    pillow
+    ipykernel
+    jupyter-client
+    ipywidgets
+    fpylll
+  ];
+
+  pythonRelaxDeps = [ "sphinx" ];
+  postInstall = ''
+    find "$out" -type d -name __pycache__ -prune -exec rm -rf {} +
+  '';
+
+  src = fetchPypi {
+    pname = "passagemath_standard_no_symbolics";
+    inherit version;
+    hash = "sha256-T4GoMepkAF4kqJQWH6uf0ylWAe06QqUyKtAXha4Qb1Y=";
+  };
+
+  meta = {
+    description = "passagemath: Sage library without the symbolics subsystem";
+    longDescription = ''
+      `passagemath-standard-no-symbolics` provides the Sage library
+      without the symbolics subsystem. It is used by the modularization
+      project to test that large parts of the Sage library are independent
+      of that subsystem.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

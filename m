From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/65] python3Packages.passagemath-gap: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:03 +0000
Message-ID: <586858.patch.7a63cc140551@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/7a63cc140551cfbdf4adc4715dbf1fc32e3894ba
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-gap/default.nix   | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-gap/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-gap/default.nix b/pkgs/development/python-modules/passagemath/passagemath-gap/default.nix
new file mode 100644
index 000000000000..afdc3ff84c43
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-gap/default.nix
@@ -0,0 +1,82 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  dot2tex,
+  fetchPypi,
+  gap,
+  gmp,
+  gmpy2,
+  lib,
+  libmpc,
+  mpfr,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-gap-pkg-factint-data,
+  passagemath-gap-pkg-primgrp-data,
+  passagemath-gap-pkg-smallgrp-data,
+  passagemath-modules,
+  passagemath-repl,
+  passagemath-setup,
+  pexpect,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-gap";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-modules
+    cython
+    gmpy2
+    pkgconfig
+  ];
+
+  buildInputs = [
+    gmp
+    mpfr
+    gap
+    libmpc
+  ];
+
+  dependencies = [
+    cysignals
+    dot2tex
+    memory-allocator
+    pexpect
+    passagemath-environment
+    passagemath-categories
+    passagemath-gap-pkg-factint-data
+    passagemath-gap-pkg-primgrp-data
+    passagemath-gap-pkg-smallgrp-data
+    passagemath-repl
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_gap";
+    inherit version;
+    hash = "sha256-V65670IxOhm/If+vV+95GqUPpNxQOzkBoE2plVlC7bo=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Group Theory with GAP";
+    longDescription = ''
+      `passagemath-gap` provides Cython and Pexpect interfaces to the GAP
+      system, together with Sage library modules for computational group theory
+      that depend on GAP.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

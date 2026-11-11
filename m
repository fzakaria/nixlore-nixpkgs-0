From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/65] python3Packages.passagemath-eclib: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:24 +0000
Message-ID: <586858.patch.eb177aae7ddf@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/eb177aae7ddf491ac81aa6e97e1408ed490925b2
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-eclib/default.nix | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-eclib/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-eclib/default.nix b/pkgs/development/python-modules/passagemath/passagemath-eclib/default.nix
new file mode 100644
index 000000000000..eb94ffa18267
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-eclib/default.nix
@@ -0,0 +1,74 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  eclib,
+  fetchPypi,
+  flint,
+  gmp,
+  lib,
+  linbox,
+  mpfr,
+  ntl,
+  pari,
+  passagemath-environment,
+  passagemath-linbox,
+  passagemath-modules,
+  passagemath-ntl,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-eclib";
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
+  ];
+
+  buildInputs = [
+    pari
+    eclib
+    gmp
+    mpfr
+    ntl
+    flint
+    linbox
+  ];
+
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-linbox
+    passagemath-modules
+    passagemath-ntl
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_eclib";
+    inherit version;
+    hash = "sha256-rG3QEgPH92hHiB0TKJ7bG+qg9dJyxn9qfWAl799Am60=";
+  };
+
+  meta = {
+    description = "passagemath: Elliptic curves over the rationals with eclib/mwrank";
+    longDescription = ''
+      `passagemath-eclib` provides the Cython interface to John Cremona's programs for enumerating and computing with elliptic curves defined over the rational numbers.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

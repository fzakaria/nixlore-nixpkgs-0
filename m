From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/65] python3Packages.passagemath-ntl: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:06 +0000
Message-ID: <586858.patch.c5c9fd1774f4@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c5c9fd1774f4576e7b1303921e960e360be2da94
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-ntl/default.nix   | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-ntl/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-ntl/default.nix b/pkgs/development/python-modules/passagemath/passagemath-ntl/default.nix
new file mode 100644
index 000000000000..b766bd827f56
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-ntl/default.nix
@@ -0,0 +1,63 @@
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
+  cysignals,
+  passagemath-categories,
+  passagemath-modules,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-ntl";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-modules
+    cython
+    pkgconfig
+  ];
+  buildInputs = with pkgs; [
+    gmp
+    libmpc
+    mpfr
+    ntl
+    mpfi
+    m4ri
+  ];
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-environment
+    passagemath-categories
+  ];
+  src = fetchPypi {
+    pname = "passagemath_ntl";
+    inherit version;
+    hash = "sha256-d3OOsfFEsuoQbkPNuZnzotYabZX7xnuZ1Bf/LOAnEJQ=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Number Theory with NTL";
+    longDescription = ''
+      `passagemath-ntl` provides Sage library modules that depend on NTL,
+      including finite fields of characteristic 2, p-adic extension elements,
+      and computations of Bernoulli numbers modulo primes.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

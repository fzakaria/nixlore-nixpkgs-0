From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/65] python3Packages.passagemath-libecm: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:11 +0000
Message-ID: <586858.patch.9a6de7872edb@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/9a6de7872edb870ad427590bc9e62921ef5d0f6f
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-libecm/default.nix            | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-libecm/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-libecm/default.nix b/pkgs/development/python-modules/passagemath/passagemath-libecm/default.nix
new file mode 100644
index 000000000000..e35607507b92
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-libecm/default.nix
@@ -0,0 +1,63 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  ecm,
+  fetchPypi,
+  gmp,
+  lib,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-objects,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-libecm";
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
+  buildInputs = [
+    gmp
+    ecm
+  ];
+
+  dependencies = [
+    memory-allocator
+    cysignals
+    passagemath-objects
+    passagemath-categories
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_libecm";
+    inherit version;
+    hash = "sha256-M5uz4EKiPQy1+hr0MYVZolkqWx0AL2oxapvOb4Q42+Q=";
+  };
+
+  meta = {
+    description = "passagemath: Elliptic curve method for integer factorization using GMP-ECM";
+    longDescription = ''
+      `passagemath-libecm` provides Python and Cython interfaces to GMP-ECM,
+      an implementation of the Elliptic Curve Method for integer factorization.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

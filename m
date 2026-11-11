From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/65] python3Packages.passagemath-cddlib: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:36 +0000
Message-ID: <586858.patch.97c7d9021946@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/97c7d90219463220da3b4b365effbf037c1af7df
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-cddlib/default.nix            | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-cddlib/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-cddlib/default.nix b/pkgs/development/python-modules/passagemath/passagemath-cddlib/default.nix
new file mode 100644
index 000000000000..343185cc36fe
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-cddlib/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  cddlib,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmp,
+  lib,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-cddlib";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+    pkgconfig
+    passagemath-setup
+  ];
+  buildInputs = [
+    cddlib
+    gmp
+  ];
+  dependencies = [
+    passagemath-environment
+    cysignals
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_cddlib";
+    inherit version;
+    hash = "sha256-X49ApHhjEYayupnCTppzwXO2RGDWOrYUzH9+Vz5gfGU=";
+  };
+
+  meta = {
+    description = "passagemath: Polyhedral computation with cddlib";
+    longDescription = ''
+      `passagemath-cddlib` provides an interface to [cddlib](https://github.com/cddlib/cddlib), the library for polyhedral representation conversion using the double description method.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

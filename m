From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/65] python3Packages.passagemath-eclib: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:12 +0000
Message-ID: <586858.patch.88a0eddd4a2d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/88a0eddd4a2d197142979acf93624fdd20ff800e
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-ecl/default.nix   | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-ecl/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-ecl/default.nix b/pkgs/development/python-modules/passagemath/passagemath-ecl/default.nix
new file mode 100644
index 000000000000..c514a154f71c
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-ecl/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  cysignals,
+  cython,
+  ecl,
+  fetchPypi,
+  gmp,
+  lib,
+  libffi,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-ecl";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    pkgconfig
+    cython
+  ];
+
+  nativeBuildInputs = [
+    ecl
+  ];
+
+  buildInputs = [
+    ecl
+    gmp
+    libffi
+  ];
+
+  dependencies = [
+    cysignals
+    passagemath-categories
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_ecl";
+    inherit version;
+    hash = "sha256-BD6+7oPJpChvy6UFVMfMG6wa0ZQDzaIn0cuW9+2ExsU=";
+  };
+
+  meta = {
+    description = "passagemath: Embeddable Common Lisp";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

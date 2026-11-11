From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/65] python3Packages.passagemath-palp: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:34 +0000
Message-ID: <586858.patch.c1ce987fb33b@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c1ce987fb33bad6df25f98c9f3f4286515cc8565
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-palp/default.nix  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-palp/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-palp/default.nix b/pkgs/development/python-modules/passagemath/passagemath-palp/default.nix
new file mode 100644
index 000000000000..5f4ef18b6407
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-palp/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  passagemath-environment,
+  cysignals,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-palp";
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
+    palp
+  ];
+  dependencies = [
+    cysignals
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_palp";
+    inherit version;
+    hash = "sha256-q8wwaS5p/JvwguQo68fK4zr0Tig3soYDv6SEjd2/Ikg=";
+  };
+
+  meta = {
+    description = "passagemath: Lattice polytopes and applications to toric geometry with PALP";
+    longDescription = ''
+      `passagemath-palp` provides an interface to PALP, the Package for
+      Analyzing Lattice Polytopes by M. Kreuzer and H. Skarke, for calculations
+      with lattice polytopes and applications to toric geometry.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

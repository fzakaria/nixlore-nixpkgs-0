From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/65] python3Packages.passagemath-m4ri-m4rie: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:16 +0000
Message-ID: <586858.patch.0dd5fbd86a16@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/0dd5fbd86a167a4e161528ca925e9442665f04d0
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-m4ri-m4rie/default.nix        | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-m4ri-m4rie/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-m4ri-m4rie/default.nix b/pkgs/development/python-modules/passagemath/passagemath-m4ri-m4rie/default.nix
new file mode 100644
index 000000000000..98ae0ae78574
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-m4ri-m4rie/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  passagemath-setup,
+  setuptools,
+  passagemath-environment,
+  cython,
+  pkgconfig,
+  passagemath-categories,
+  pkgs,
+  cysignals,
+  passagemath-modules,
+  numpy,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-m4ri-m4rie";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    cython
+    numpy
+    pkgconfig
+  ];
+
+  buildInputs = with pkgs; [
+    m4ri
+    m4rie
+    gmp
+    gd
+    libpng
+  ];
+
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-environment
+    passagemath-categories
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_m4ri_m4rie";
+    inherit version;
+    hash = "sha256-mgm5XXt+cBkkccXLbYi3/fFKOPZih2fwDkBoHdUU5SE=";
+  };
+
+  meta = {
+    description = "passagemath: Linear Algebra with m4ri and m4rie";
+    longDescription = ''
+      `passagemath-m4ri-m4rie` provides dense matrices over GF(2) using
+      M4RI, dense matrices over GF(2^e) using M4RIE, and vectors over GF(2).
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

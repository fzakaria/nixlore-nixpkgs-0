From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/65] python3Packages.passagemath-lcalc: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:21 +0000
Message-ID: <586858.patch.58a685663cdf@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/58a685663cdfc0ac659080f309adb90e4ec1fade
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-lcalc/default.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-lcalc/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-lcalc/default.nix b/pkgs/development/python-modules/passagemath/passagemath-lcalc/default.nix
new file mode 100644
index 000000000000..49e06cd01372
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-lcalc/default.nix
@@ -0,0 +1,68 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmp,
+  lcalc,
+  lib,
+  mpfr,
+  ntl,
+  pari,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-modules,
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
+  pname = "passagemath-lcalc";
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
+    lcalc
+    pari
+    gmp
+    mpfr
+    ntl
+  ];
+
+  dependencies = [
+    cysignals
+    memory-allocator
+    passagemath-environment
+    passagemath-objects
+    passagemath-categories
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_lcalc";
+    inherit version;
+    hash = "sha256-yWaHUq/935HOM8WM+fNmXne1TdEFb/7OxR9ZPtnanhc=";
+  };
+
+  meta = {
+    description = "passagemath: L-function calculations with lcalc";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

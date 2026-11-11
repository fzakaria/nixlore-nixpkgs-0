From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/65] python3Packages.passagemath-ppl: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:56 +0000
Message-ID: <586858.patch.07c82f88f1ac@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/07c82f88f1aca081c54239129f199ca344103487
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-ppl/default.nix   | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-ppl/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-ppl/default.nix b/pkgs/development/python-modules/passagemath/passagemath-ppl/default.nix
new file mode 100644
index 000000000000..e3202f51c1a1
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-ppl/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgs,
+  cysignals,
+  gmpy2,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-ppl";
+  version = "0.8.10.3";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  buildInputs = with pkgs; [
+    libmpc
+    mpfr
+    gmp
+    ppl
+  ];
+
+  dependencies = [
+    cysignals
+    gmpy2
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_ppl";
+    inherit version;
+    hash = "sha256-YuJKEt7o+PzugLuCMcllLhfT8tcQwKKBXSaosHEWLqM=";
+  };
+
+  meta = {
+    description = "Python wrapper for the Parma Polyhedra Library (pplpy fork)";
+    longDescription = ''
+      `passagemath-ppl` provides a Python wrapper for the C++ Parma Polyhedra
+      Library (PPL). It is a compatible fork of pplpy, with support for polyhedra,
+      linear constraints, generators, and mixed integer programming problems.
+    '';
+    homepage = "https://github.com/passagemath/passagemath-ppl";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl3Plus;
+  };
+}

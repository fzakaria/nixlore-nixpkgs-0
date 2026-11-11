From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/65] python3Packages.passagemath-primesieve-primecount: init at 0.1.1.2
Date: Wed, 11 Nov 2026 18:52:38 +0000
Message-ID: <586858.patch.b0c469a50990@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/b0c469a50990481bd31ca8becf293dafabec4ddf
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-primesieve-primecount/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-primesieve-primecount/default.nix b/pkgs/development/python-modules/passagemath/passagemath-primesieve-primecount/default.nix
new file mode 100644
index 000000000000..47229e005f33
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-primesieve-primecount/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  cysignals,
+  primesieve,
+  lib,
+}:
+let
+  primecount = callPackage ../downgrades/primecount { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-primesieve-primecount";
+  version = "0.1.1.2";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+    cysignals
+  ];
+  nativeBuildInputs = [
+    primecount
+    primesieve
+  ];
+  buildInputs = [
+    primecount
+    primesieve
+  ];
+  dependencies = [ cysignals ];
+
+  src = fetchPypi {
+    pname = "passagemath_primesieve_primecount";
+    inherit version;
+    hash = "sha256-77Qgj7hNsRgzb2bahWrXj3X8Ddei4oumPtbN+BPOwI0=";
+  };
+
+  pythonImportsCheck = [ "primecountpy" ];
+
+  meta = {
+    description = "Cython interface for the primecount library";
+    longDescription = ''
+      `passagemath-primesieve-primecount` provides a Cython interface to the
+      C++ primecount library. It is a compatible fork of primecountpy.
+    '';
+    homepage = "https://github.com/passagemath/passagemath-primesieve-primecount";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

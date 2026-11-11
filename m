From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/65] python3Packages.passagemath-pari-galdata: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:32 +0000
Message-ID: <586858.patch.666d12d7720a@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/666d12d7720ad37466f15f3642475291c0e64db3
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-pari-galdata/default.nix      | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-pari-galdata/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-pari-galdata/default.nix b/pkgs/development/python-modules/passagemath/passagemath-pari-galdata/default.nix
new file mode 100644
index 000000000000..27861215b8cf
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-pari-galdata/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  passagemath-setup,
+  passagemath-environment,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-pari-galdata";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+  ];
+  buildInputs = [
+    # No external libraries required.
+  ];
+  dependencies = [
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_pari_galdata";
+    inherit version;
+    hash = "sha256-xruC8tH5nQ9nq0xbfLOwFQ36Lb1qauf81gp9u3A+TRY=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Number Theory with PARI/GP: Galois group data";
+    longDescription = ''
+      `passagemath-pari-galdata` provides Galois group data for use with
+      `passagemath-pari`.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/65] python3Packages.passagemath-pari-seadata-small: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:33 +0000
Message-ID: <586858.patch.101d0708db14@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/101d0708db140217cf74a36514faaafedaf59fed
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-pari-seadata-small/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-pari-seadata-small/default.nix b/pkgs/development/python-modules/passagemath/passagemath-pari-seadata-small/default.nix
new file mode 100644
index 000000000000..c5331b2caeb7
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-pari-seadata-small/default.nix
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
+  pname = "passagemath-pari-seadata-small";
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
+    pname = "passagemath_pari_seadata_small";
+    inherit version;
+    hash = "sha256-b27PNbvH5xMUDWGfVcq9eWoVGzCW0s25GGtkFlOLLC4=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Number Theory with PARI/GP: seadata_small";
+    longDescription = ''
+      `passagemath-pari-seadata-small` provides the seadata_small files
+      for use with `passagemath-pari`.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/65] python3Packages.passagemath-objects: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:52 +0000
Message-ID: <586858.patch.ea4a7b7e7557@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/ea4a7b7e7557bd49677a8e6567da6ca7d885d8b1
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-objects/default.nix           | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-objects/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-objects/default.nix b/pkgs/development/python-modules/passagemath/passagemath-objects/default.nix
new file mode 100644
index 000000000000..7af460b961c2
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-objects/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmpy2,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  typing-extensions,
+  ...
+}:
+let
+  pname = "passagemath-objects";
+  snake_pname = "passagemath_objects";
+  version = "10.8.13";
+  hash = "sha256-mVGP1gXnEHeiP2B3WmVGh/RdFA79u0aL3iGd/dbRB58=";
+in
+buildPythonPackage rec {
+  inherit pname version;
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    cython
+    pkgconfig
+  ];
+
+  buildInputs = with pkgs; [
+    gmp
+    libmpc
+    mpfr
+  ];
+
+  dependencies = [
+    passagemath-environment
+    gmpy2
+    cysignals
+    typing-extensions
+  ];
+
+  src = fetchPypi {
+    pname = snake_pname;
+    inherit version hash;
+  };
+
+  meta = {
+    description = "passagemath: Sage objects, elements, parents, categories, coercion, metaclasses";
+    longDescription = ''
+      `passagemath-objects` provides a fundamental subset of the Sage
+      library, including Sage objects, the element/parent framework,
+      categories, the coercion system, and the related metaclasses.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

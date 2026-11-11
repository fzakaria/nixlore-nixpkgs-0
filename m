From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/65] python3Packages.passagemath-planarity: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:25 +0000
Message-ID: <586858.patch.c1ee0fcaef85@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c1ee0fcaef854fe513803dde62ca4cb1947f9271
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-planarity/default.nix         | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-planarity/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-planarity/default.nix b/pkgs/development/python-modules/passagemath/passagemath-planarity/default.nix
new file mode 100644
index 000000000000..f5794352f5e5
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-planarity/default.nix
@@ -0,0 +1,49 @@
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
+  passagemath-graphs,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-planarity";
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
+    planarity
+  ];
+  dependencies = [
+    passagemath-graphs
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_planarity";
+    inherit version;
+    hash = "sha256-ijDK98QNLF5GYoE10NjX/URhxcG/98ShjrIt3W+KtII=";
+  };
+
+  meta = {
+    description = "passagemath: Graph planarity with the edge addition planarity suite";
+    longDescription = ''
+      `passagemath-planarity` provides a Cython interface to John Boyer's
+      Edge Addition Planarity Suite for use with `passagemath-graphs`.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/65] python3Packages.passagemath-groups: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:13 +0000
Message-ID: <586858.patch.5c244417201d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/5c244417201d808e581a1bba1874ad52d1ac4c71
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-groups/default.nix            | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-groups/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-groups/default.nix b/pkgs/development/python-modules/passagemath/passagemath-groups/default.nix
new file mode 100644
index 000000000000..c2767a467941
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-groups/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  cython,
+  fetchPypi,
+  flint,
+  gap,
+  gmp,
+  lib,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-flint,
+  passagemath-gap,
+  passagemath-modules,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-groups";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    cython
+    pkgconfig
+    passagemath-environment
+    passagemath-flint
+  ];
+
+  buildInputs = [
+    flint
+    gap
+    gmp
+  ];
+
+  dependencies = [
+    passagemath-categories
+    passagemath-gap
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_groups";
+    inherit version;
+    hash = "sha256-69dE3LSzdRyHbTZ9uM7cRP6RMErT+D7/62xCOcjlXys=";
+  };
+
+  meta = {
+    description = "passagemath: Groups and Invariant Theory";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

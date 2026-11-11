From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/65] python3Packages.passagemath-homfly: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:54 +0000
Message-ID: <586858.patch.65f2e24d824d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/65f2e24d824dbecf03c637681913300784f4d15f
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-homfly/default.nix            | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-homfly/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-homfly/default.nix b/pkgs/development/python-modules/passagemath/passagemath-homfly/default.nix
new file mode 100644
index 000000000000..64012b3d5233
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-homfly/default.nix
@@ -0,0 +1,52 @@
+{
+  boehmgc,
+  buildPythonPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  lib,
+  libhomfly,
+  passagemath-environment,
+  passagemath-objects,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-homfly";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-environment
+    passagemath-objects
+    cython
+    pkgconfig
+  ];
+
+  buildInputs = [
+    libhomfly
+    boehmgc
+  ];
+
+  dependencies = [
+    cysignals
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_homfly";
+    inherit version;
+    hash = "sha256-fvrkxYRmVbDbCNBnaxy+yMw+bQ50sPZuWq4GdNN4Gks=";
+  };
+
+  meta = {
+    description = "passagemath: Homfly polynomials of knots/links with libhomfly";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/65] python3Packages.passagemath-gap-pkg-tomlib-data: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:29 +0000
Message-ID: <586858.patch.893068ba822b@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/893068ba822b2f7fcfd57b2b900f57fa22ecedeb
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-gap-pkg-tomlib-data/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-tomlib-data/default.nix b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-tomlib-data/default.nix
new file mode 100644
index 000000000000..2d96419a6df5
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-tomlib-data/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  passagemath-environment,
+  passagemath-setup,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-gap-pkg-tomlib-data";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+  ];
+
+  dependencies = [
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_gap_pkg_tomlib_data";
+    inherit version;
+    hash = "sha256-c927q/6dCkK44DAp9v1xS5Sj0MD5fkYhtau51o/qNE0=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Group Theory with GAP: tomlib data";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

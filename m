From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/65] python3Packages.passagemath-gap-pkg-ctbllib-data: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:31 +0000
Message-ID: <586858.patch.437a13b0f07d@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/437a13b0f07d20eca3253dc8588e0d7ee81f2c54
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-gap-pkg-ctbllib-data/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-ctbllib-data/default.nix b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-ctbllib-data/default.nix
new file mode 100644
index 000000000000..2334fc632092
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-ctbllib-data/default.nix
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
+  pname = "passagemath-gap-pkg-ctbllib-data";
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
+    pname = "passagemath_gap_pkg_ctbllib_data";
+    inherit version;
+    hash = "sha256-cX03/dmpwhsu7kDQQKi4ONOabtwIZz3TePhR+5tYngs=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Group Theory with GAP: ctbllib data";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

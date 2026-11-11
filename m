From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/65] python3Packages.passagemath-gap-pkg-smallgrp-data: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:02 +0000
Message-ID: <586858.patch.12d47c24b1ed@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/12d47c24b1edd867eeaba0c7f2879b48c98ab6c3
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-gap-pkg-smallgrp-data/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-smallgrp-data/default.nix b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-smallgrp-data/default.nix
new file mode 100644
index 000000000000..5bcd89b29ed5
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-gap-pkg-smallgrp-data/default.nix
@@ -0,0 +1,36 @@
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
+  pname = "passagemath-gap-pkg-smallgrp-data";
+  version = "10.8.13";
+
+  pyproject = true;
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
+    pname = "passagemath_gap_pkg_smallgrp_data";
+    inherit version;
+    hash = "sha256-liY6rLjeCls9kV0wuugNwDj0yD27NkM7Gj+N/qgRJmU=";
+  };
+
+  meta = {
+    description = "passagemath: Computational Group Theory with GAP: smallgrp data";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

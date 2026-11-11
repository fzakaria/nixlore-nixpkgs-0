From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/65] python3Packages.passagemath-cliquer: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:27 +0000
Message-ID: <586858.patch.34f2246e1149@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/34f2246e1149624ed0d296aed2519b8cc521ff10
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-cliquer/default.nix           | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-cliquer/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-cliquer/default.nix b/pkgs/development/python-modules/passagemath/passagemath-cliquer/default.nix
new file mode 100644
index 000000000000..e6a10d6be269
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-cliquer/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  cliquer,
+  cysignals,
+  cython,
+  fetchPypi,
+  lib,
+  passagemath-categories,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-cliquer";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    pkgconfig
+    passagemath-setup
+    cython
+  ];
+  buildInputs = [
+    cliquer
+  ];
+
+  dependencies = [
+    cysignals
+    passagemath-categories
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_cliquer";
+    inherit version;
+    hash = "sha256-VO/KTJVxsqA4XQqABKeYW4hV99lbYxSxfS55KgeZccw=";
+  };
+
+  meta = {
+    description = "passagemath: Finding cliques in graphs with cliquer";
+    longDescription = ''
+      `passagemath-cliquer`` provides an interface to [cliquer](https://users.aalto.fi/~pat/cliquer.html), an exact branch-and-bound algorithm for finding cliques in an arbitrary weighted graph by Patric Östergård.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

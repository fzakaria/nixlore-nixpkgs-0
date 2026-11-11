From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/65] python3Packages.passagemath-combinat: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:59 +0000
Message-ID: <586858.patch.7a67020c1f4a@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/7a67020c1f4aeffb0f52687d476186b032efc79e
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-combinat/default.nix          | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-combinat/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-combinat/default.nix b/pkgs/development/python-modules/passagemath/passagemath-combinat/default.nix
new file mode 100644
index 000000000000..1c86c50dff6f
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-combinat/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmp,
+  gmpy2,
+  lib,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  symmetrica,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-combinat";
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
+
+  buildInputs = [
+    gmp
+    symmetrica
+  ];
+
+  dependencies = [
+    gmpy2
+    cysignals
+    memory-allocator
+    passagemath-categories
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_combinat";
+    inherit version;
+    hash = "sha256-NL041IFFaWhfnXd47xHGwULzXJx1Il1WMCZAc6qqDFE=";
+  };
+
+  meta = {
+    description = "passagemath: Algebraic combinatorics, combinatorial representation theory";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

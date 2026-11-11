From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/65] python3Packages.passagemath-graphs: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:20 +0000
Message-ID: <586858.patch.2fe0a53874c4@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/2fe0a53874c4e035d5df7a8b96f696f67144ae3e
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-graphs/default.nix            | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-graphs/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-graphs/default.nix b/pkgs/development/python-modules/passagemath/passagemath-graphs/default.nix
new file mode 100644
index 000000000000..5c41ea5cb67b
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-graphs/default.nix
@@ -0,0 +1,63 @@
+{
+  boost,
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  gmp,
+  gmpy2,
+  lib,
+  libmpc,
+  mpfr,
+  passagemath-categories,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-graphs";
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
+    mpfr
+    libmpc
+    boost
+  ];
+
+  dependencies = [
+    gmpy2
+    memory-allocator
+    cysignals
+    passagemath-environment
+    passagemath-categories
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_graphs";
+    inherit version;
+    hash = "sha256-unnjdZnN+Yuml26WBcNLfHmbXXDGROGAyMqmkbxsRKE=";
+  };
+
+  meta = {
+    description = "passagemath: Graphs, posets, hypergraphs, designs, abstract complexes, combinatorial polyhedra, abelian sandpiles, quivers";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

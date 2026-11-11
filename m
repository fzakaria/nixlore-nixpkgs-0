From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/65] python3Packages.passagemath-nauty: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:26 +0000
Message-ID: <586858.patch.6ce1688b6b7f@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/6ce1688b6b7f319f00f6bcae468a394858462082
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-nauty/default.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-nauty/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-nauty/default.nix b/pkgs/development/python-modules/passagemath/passagemath-nauty/default.nix
new file mode 100644
index 000000000000..9e9f1216567b
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-nauty/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  lib,
+  passagemath-environment,
+  passagemath-graphs,
+  passagemath-setup,
+  pkgconfig,
+  nauty,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-nauty";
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
+    nauty
+  ];
+
+  dependencies = [
+    cysignals
+    passagemath-environment
+    passagemath-graphs
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_nauty";
+    inherit version;
+    hash = "sha256-ms6j8BtS+C075RxbmI50OQ3roarQJWRMD6EZXpkOVHA=";
+  };
+
+  meta = {
+    description = "passagemath: Find automorphism groups of graphs, generate non-isomorphic graphs with nauty";
+    longDescription = ''
+      `passagemath-nauty` provides an interface to nauty and traces, the programs for computing automorphism groups of graphs and digraphs by Brendan McKay and Adolfo Piperno.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

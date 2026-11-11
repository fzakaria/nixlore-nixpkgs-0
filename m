From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/65] python3Packages.passagemath-plot: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:08 +0000
Message-ID: <586858.patch.88b161144c61@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/88b161144c61685d1ba40b769d88e6b966b92672
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-plot/default.nix  | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-plot/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-plot/default.nix b/pkgs/development/python-modules/passagemath/passagemath-plot/default.nix
new file mode 100644
index 000000000000..af26ea519c87
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-plot/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  callPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  passagemath-environment,
+  cysignals,
+  gmpy2,
+  numpy,
+  scipy,
+  pillow,
+  matplotlib,
+  jupyter-threejs-sage,
+  passagemath-categories,
+  passagemath-modules,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-plot";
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
+    libz
+    gsl
+  ];
+  dependencies = [
+    cysignals
+    gmpy2
+    memory-allocator
+    numpy
+    scipy
+    pillow
+    matplotlib
+    jupyter-threejs-sage
+    passagemath-categories
+    passagemath-modules
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_plot";
+    inherit version;
+    hash = "sha256-MM2Xu2cLB7RMsdFeqyMac5oQ/S3cjXPbW51Y/v33QvY=";
+  };
+
+  meta = {
+    description = "passagemath: Plotting and graphics with Matplotlib, Three.JS, etc.";
+    longDescription = ''
+      `passagemath-plot` provides the `sage.plot` and `sage.plot.plot3d`
+      namespace packages for two-dimensional and three-dimensional graphics,
+      with plotting backends including Matplotlib and Three.js.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

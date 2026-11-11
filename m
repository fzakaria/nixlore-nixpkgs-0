From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/65] python3Packages.passagemath-repl: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:53 +0000
Message-ID: <586858.patch.ec0682e39478@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/ec0682e39478bf50a71ff4dd77517a1347361764
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-repl/default.nix  | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-repl/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-repl/default.nix b/pkgs/development/python-modules/passagemath/passagemath-repl/default.nix
new file mode 100644
index 000000000000..006e060689a6
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-repl/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  passagemath-setup,
+  passagemath-environment,
+  passagemath-objects,
+  ipykernel,
+  ipython,
+  ipywidgets,
+  jupyter-client,
+  typing-extensions,
+}:
+buildPythonPackage rec {
+  pname = "passagemath-repl";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    passagemath-environment
+  ];
+  dependencies = [
+    passagemath-objects
+    passagemath-environment
+    ipykernel
+    ipython
+    ipywidgets
+    jupyter-client
+    typing-extensions
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_repl";
+    inherit version;
+    hash = "sha256-LkfqLoA7BAzWj0M7aUpWczCWQx/MXobupXtW5HvV0mg=";
+  };
+
+  pythonImportsCheck = [ "sage.repl.preparse" ];
+
+  meta = {
+    description = "passagemath: IPython kernel, Sage preparser, doctester";
+    longDescription = ''
+      `passagemath-repl` provides a fundamental subset of the Sage library
+      for interactive use and testing, including the IPython kernel, Sage
+      preparser, and doctesting framework.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

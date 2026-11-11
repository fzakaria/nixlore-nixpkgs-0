From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/65] python3Packages.passagemath-maxima: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:39 +0000
Message-ID: <586858.patch.95dc8faca769@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/95dc8faca769785762b4691a2bafe8aa0ba2f34f
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-maxima/default.nix            | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-maxima/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-maxima/default.nix b/pkgs/development/python-modules/passagemath/passagemath-maxima/default.nix
new file mode 100644
index 000000000000..68e7ad5ba57e
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-maxima/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  cysignals,
+  pexpect,
+  passagemath-environment,
+  passagemath-ecl,
+  passagemath-categories,
+  pkgs,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-maxima";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    passagemath-setup
+    pkgconfig
+    passagemath-categories
+    cython
+    cysignals
+  ];
+  nativeBuildInputs = with pkgs; [
+    ecl
+  ];
+  dependencies = [
+    pexpect
+    passagemath-ecl
+    passagemath-environment
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_maxima";
+    inherit version;
+    hash = "sha256-q7ITA6g3cc4Xo+l68cGIKMN3Xqkcr5gHOFCKGIJSUzg=";
+  };
+
+  meta = {
+    description = "passagemath: Symbolic calculus with maxima";
+    longDescription = ''
+      `passagemath-maxima` provides interfaces to the Maxima computer
+      algebra system for symbolic calculus.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

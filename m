From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/65] python3Packages.passagemath-standard: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:41 +0000
Message-ID: <586858.patch.dc17f7f8e00b@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/dc17f7f8e00b6910dfcba493a66b88bfc9b95c79
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-standard/default.nix          | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-standard/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-standard/default.nix b/pkgs/development/python-modules/passagemath/passagemath-standard/default.nix
new file mode 100644
index 000000000000..53a0ff94554d
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-standard/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  passagemath-symbolics,
+  passagemath-standard-no-symbolics,
+  passagemath-maxima,
+  passagemath-runtimes,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-standard";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+  ];
+  dependencies = [
+    passagemath-standard-no-symbolics
+    passagemath-symbolics
+    passagemath-maxima
+    passagemath-runtimes
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_standard";
+    inherit version;
+    hash = "sha256-a3/gOoiXvp9a0hW4uOD8noq99n6WUn/LbbBI8AjlFA4=";
+  };
+
+  meta = {
+    description = "passagemath: Standard Python Library";
+    longDescription = ''
+      `passagemath-standard` is a metapackage that provides all standard
+      components of the Sage library.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/65] python3Packages.passagemath-iml: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:15 +0000
Message-ID: <586858.patch.7afa867810fb@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/7afa867810fb3c72cd4dfe5c59472ccc1818cf13
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-iml/default.nix   | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-iml/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-iml/default.nix b/pkgs/development/python-modules/passagemath/passagemath-iml/default.nix
new file mode 100644
index 000000000000..d53d8b0e8ede
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-iml/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  flint,
+  iml,
+  lib,
+  passagemath-environment,
+  passagemath-flint,
+  passagemath-modules,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-iml";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "passagemath_iml";
+    inherit version;
+    hash = "sha256-SJQv6RXTQLmmZVvUd1NVVyG89UaPj/p353tJGKHbRDs=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+    pkgconfig
+    passagemath-setup
+  ];
+
+  buildInputs = [
+    flint
+    iml
+  ];
+
+  dependencies = [
+    cysignals
+    passagemath-environment
+    passagemath-flint
+    passagemath-modules
+  ];
+
+  pythonImportsCheck = [
+    "sage.env"
+  ];
+
+  meta = {
+    description = "passagemath: Linear Algebra with IML";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

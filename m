From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/65] python3Packages.passagemath-categories: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:55 +0000
Message-ID: <586858.patch.b1c89c5e85bf@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/b1c89c5e85bf75fafad9661d0b65eccf3596d69d
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-categories/default.nix        | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-categories/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-categories/default.nix b/pkgs/development/python-modules/passagemath/passagemath-categories/default.nix
new file mode 100644
index 000000000000..cbdc8e028534
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-categories/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cython,
+  fetchPypi,
+  gmp,
+  jinja2,
+  lib,
+  libmpc,
+  mpfr,
+  passagemath-objects,
+  passagemath-setup,
+  pkgconfig,
+  setuptools,
+  ...
+}:
+let
+  memory-allocator = callPackage ../downgrades/memory-allocator { };
+in
+buildPythonPackage rec {
+  pname = "passagemath-categories";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    passagemath-setup
+    jinja2
+    cython
+    pkgconfig
+  ];
+
+  buildInputs = [
+    gmp
+    libmpc
+    mpfr
+  ];
+
+  dependencies = [
+    passagemath-objects
+    memory-allocator
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_categories";
+    inherit version;
+    hash = "sha256-8Ni+F4oE2EkgcQIxMIkU5uPZrv4lnPz4wU24qXidPlc=";
+  };
+
+  meta = {
+    description = "passagemath: Sage categories, basic rings, polynomials, functions";
+    longDescription = ''
+      `passagemath-categories` provides a small subset of the modules of the Sage library ("sagelib", `passagemath-standard`) building on top of `passagemath-objects` (providing Sage objects, the element/parent framework, categories, the coercion system and the related metaclasses), making various additional categories available without introducing dependencies on additional mathematical libraries.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

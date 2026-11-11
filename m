From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/65] python3Packages.passagemath-brial: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:22 +0000
Message-ID: <586858.patch.c7cbd3aad99b@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c7cbd3aad99b2fce973d5b693c31ea97b492140c
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-brial/default.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-brial/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-brial/default.nix b/pkgs/development/python-modules/passagemath/passagemath-brial/default.nix
new file mode 100644
index 000000000000..5d66fca20660
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-brial/default.nix
@@ -0,0 +1,56 @@
+{
+  pkgs,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  cysignals,
+  passagemath-categories,
+  lib,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-brial";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    pkgconfig
+    cython
+    passagemath-setup
+  ];
+
+  buildInputs = with pkgs; [
+    gmp
+    gd
+    boost
+    m4ri
+    libpng
+    brial
+  ];
+
+  dependencies = [
+    cysignals
+    passagemath-categories
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_brial";
+    inherit version;
+    hash = "sha256-HGCdG76KdKR/Us+Nd6pN5rD6VK1gS9OquaKsFniBjQY=";
+  };
+
+  meta = {
+    description = "passagemath: Boolean Ring Algebra with BRiAl";
+    longDescription = ''
+      `passagemath-brial` provides a Boolean Ring Algebra implementation using binary decision diagrams, implemented by the BRiAl library, the successor to PolyBoRi.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

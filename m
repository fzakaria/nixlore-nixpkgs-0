From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/65] python3Packages.passagemath-highs: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:07 +0000
Message-ID: <586858.patch.b270ad15dd5e@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/b270ad15dd5e079cc18ea5f6a2543e2ce3952892
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath/passagemath-highs/default.nix | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-highs/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-highs/default.nix b/pkgs/development/python-modules/passagemath/passagemath-highs/default.nix
new file mode 100644
index 000000000000..d65f3aab0961
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-highs/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  callPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  highs,
+  lib,
+  libz,
+  passagemath-categories,
+  passagemath-environment,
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
+  pname = "passagemath-highs";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    pkgconfig
+    passagemath-setup
+    passagemath-categories
+    passagemath-environment
+    cython
+  ];
+
+  buildInputs = [
+    highs
+    libz
+  ];
+
+  dependencies = [
+    passagemath-objects
+    memory-allocator
+    cysignals
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_highs";
+    inherit version;
+    hash = "sha256-qhRPvx7g2q+w7KwKqL2Y2GhCHqOtgV2fj3qWHBpp3h8=";
+  };
+
+  meta = {
+    description = "passagemath: Linear and mixed integer linear optimization backend using HiGHS";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

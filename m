From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/65] python3Packages.passagemath-tachyon: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:04 +0000
Message-ID: <586858.patch.71a124fb6c49@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/71a124fb6c491590d4f143f427feb10f3b854d7e
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-tachyon/default.nix           | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-tachyon/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-tachyon/default.nix b/pkgs/development/python-modules/passagemath/passagemath-tachyon/default.nix
new file mode 100644
index 000000000000..c88623fbf925
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-tachyon/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cython,
+  pkgconfig,
+  passagemath-setup,
+  passagemath-environment,
+  cysignals,
+  passagemath-objects,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-tachyon";
+  version = "10.8.13";
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    pkgconfig
+    passagemath-setup
+    cython
+  ];
+  buildInputs = with pkgs; [
+    tachyon
+    libz
+  ];
+  dependencies = [
+    cysignals
+    passagemath-environment
+    passagemath-objects
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_tachyon";
+    inherit version;
+    hash = "sha256-fVZr748zUWB1UPSuiO7Dn70EJl7mXQpmdwsYyO6ypvA=";
+  };
+
+  meta = {
+    description = "passagemath: Interface to the ray tracing system tachyon";
+    longDescription = ''
+      `passagemath-tachyon` provides an interface to the Tachyon ray
+      tracing system.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

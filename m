From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/65] python3Packages.passagemath-libbraiding: init at 10.8.13
Date: Wed, 11 Nov 2026 18:52:35 +0000
Message-ID: <586858.patch.10c9e807cbe9@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/10c9e807cbe9ecad30cd6259f5df295f7317d83d
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-libbraiding/default.nix       | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-libbraiding/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-libbraiding/default.nix b/pkgs/development/python-modules/passagemath/passagemath-libbraiding/default.nix
new file mode 100644
index 000000000000..96516191fe03
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-libbraiding/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  cysignals,
+  cython,
+  fetchPypi,
+  lib,
+  passagemath-environment,
+  passagemath-setup,
+  pkgconfig,
+  pkgs,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-libbraiding";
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
+    libbraiding
+  ];
+  dependencies = [
+    cysignals
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_libbraiding";
+    inherit version;
+    hash = "sha256-3av3c7KSk6K9CuvFJb4fJYXNSSFl4CFPKNDpKq7hlXA=";
+  };
+
+  meta = {
+    description = "passagemath: Braid computations with libbraiding";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

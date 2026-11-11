From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/65] python3Packages.passagemath-environment: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:43 +0000
Message-ID: <586858.patch.bc3bdf7139ff@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/bc3bdf7139ff64230536bc2640d30a5391708683
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-environment/default.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-environment/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-environment/default.nix b/pkgs/development/python-modules/passagemath/passagemath-environment/default.nix
new file mode 100644
index 000000000000..2efe26431a51
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-environment/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  passagemath-conf-nix,
+  platformdirs,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "passagemath-environment";
+  version = "10.8.13";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    passagemath-conf-nix
+    platformdirs
+  ];
+
+  src = fetchPypi {
+    pname = "passagemath_environment";
+    inherit version;
+    hash = "sha256-N6dB1NP1uUED/DxAwuRSChQejV4lyHqI6U8B6gQ7paI=";
+  };
+
+  pythonImportsCheck = [
+    "sage"
+    "sage.features"
+    "sage.misc.package"
+    "sage.misc.package_dir"
+    "sage.misc.temporary_file"
+    # "sage.misc.viewer" # Module not found in passagemath's sources
+  ];
+
+  meta = {
+    description = "passagemath: System and software environment";
+    homepage = "https://passagemath.org/";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.gpl2Plus;
+  };
+}

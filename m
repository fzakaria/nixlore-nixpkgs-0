From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pymultihash: init at 0.8.2
Date: Sat, 27 Sep 2025 20:38:00 +0000
Message-ID: <446766.patch.c90be8c82c4b@nixpkgs.nixlore.dev>
In-Reply-To: <446766@nixpkgs.nixlore.dev>
References: <446766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446766/commits/c90be8c82c4b78353a125f48d8588bc4c6a6c7da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python implementation of the multihash specification

https://pypi.org/project/pymultihash/
---
 .../python-modules/pymultihash/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymultihash/default.nix

diff --git a/pkgs/development/python-modules/pymultihash/default.nix b/pkgs/development/python-modules/pymultihash/default.nix
new file mode 100644
index 000000000000..96e120985846
--- /dev/null
+++ b/pkgs/development/python-modules/pymultihash/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pyblake2,
+  pysha3,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymultihash";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ScdaGunsxtItJZBk1Fl7NoXaPwJY9N7WMuA6OnmvIVs=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    blake2 = [ pyblake2 ];
+    sha3 = [ pysha3 ];
+  };
+
+  # Tests are not available
+  doCheck = false;
+
+  pythonImportsCheck = [ "multihash" ];
+
+  meta = {
+    description = "Python implementation of the multihash specification";
+    homepage = "https://pypi.org/project/pymultihash/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7fb3fe294f7..417482a9e1bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13555,6 +13555,8 @@ self: super: with self; {
 
   pymsteams = callPackage ../development/python-modules/pymsteams { };
 
+  pymultihash = callPackage ../development/python-modules/pymultihash { };
+
   pymumble = callPackage ../development/python-modules/pymumble { };
 
   pymunk = callPackage ../development/python-modules/pymunk { };

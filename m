From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clearpasspy: init at 1.1.3
Date: Sun, 24 Aug 2025 05:20:14 +0000
Message-ID: <436365.patch.dc5be8dcdbd1@nixpkgs.nixlore.dev>
In-Reply-To: <436365@nixpkgs.nixlore.dev>
References: <436365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436365/commits/dc5be8dcdbd1050684eec1c104937ac957e89973
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clearpasspy/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/clearpasspy/default.nix

diff --git a/pkgs/development/python-modules/clearpasspy/default.nix b/pkgs/development/python-modules/clearpasspy/default.nix
new file mode 100644
index 000000000000..54bbbc571d42
--- /dev/null
+++ b/pkgs/development/python-modules/clearpasspy/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "clearpasspy";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HAi9z7DT5g0Pkr+rASUK18/tEsorWXScCODE95Q+ZZ0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [ "requests" ];
+
+  dependencies = [ requests ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "clearpasspy" ];
+
+  meta = {
+    description = "ClearPass API Python Library";
+    homepage = "https://github.com/zemerick1/clearpasspy";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3429aee40ea..0c57efcd6b22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2594,6 +2594,8 @@ self: super: with self; {
 
   cleanvision = callPackage ../development/python-modules/cleanvision { };
 
+  clearpasspy = callPackage ../development/python-modules/clearpasspy { };
+
   cleo = callPackage ../development/python-modules/cleo { };
 
   clevercsv = callPackage ../development/python-modules/clevercsv { };

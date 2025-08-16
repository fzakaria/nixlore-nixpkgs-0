From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysmarty2: init at 0.10.2
Date: Sat, 16 Aug 2025 05:44:18 +0000
Message-ID: <434148.patch.206937dab6e2@nixpkgs.nixlore.dev>
In-Reply-To: <434148@nixpkgs.nixlore.dev>
References: <434148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434148/commits/206937dab6e23bb4a6202126ed66bb301172b982
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmarty2/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysmarty2/default.nix

diff --git a/pkgs/development/python-modules/pysmarty2/default.nix b/pkgs/development/python-modules/pysmarty2/default.nix
new file mode 100644
index 000000000000..67efcfb109b6
--- /dev/null
+++ b/pkgs/development/python-modules/pysmarty2/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pymodbus,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pysmarty2";
+  version = "0.10.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "martinssipenko";
+    repo = "pysmarty2";
+    tag = "v${version}";
+    hash = "sha256-vDm+ThPHb6O+CoBiRAVCA01O7yQqVLcmVb+Ca2JSljY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pymodbus ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pysmarty2" ];
+
+  meta = {
+    description = "Python API for Salda Smarty Modbus TCP";
+    homepage = "https://github.com/martinssipenko/pysmarty2";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..ec42de18dbf3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14050,6 +14050,8 @@ self: super: with self; {
 
   pysmartthings = callPackage ../development/python-modules/pysmartthings { };
 
+  pysmarty2 = callPackage ../development/python-modules/pysmarty2 { };
+
   pysmb = callPackage ../development/python-modules/pysmb { };
 
   pysmbc = callPackage ../development/python-modules/pysmbc { };

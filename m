From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyW800rf32: init at 0.4
Date: Sat, 16 Aug 2025 17:08:35 +0000
Message-ID: <434271.patch.820dcf0439a6@nixpkgs.nixlore.dev>
In-Reply-To: <434271@nixpkgs.nixlore.dev>
References: <434271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434271/commits/820dcf0439a638b49b9d4ba0273de6e658c459a7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyw800rf32/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyw800rf32/default.nix

diff --git a/pkgs/development/python-modules/pyw800rf32/default.nix b/pkgs/development/python-modules/pyw800rf32/default.nix
new file mode 100644
index 000000000000..b7a9b73b4640
--- /dev/null
+++ b/pkgs/development/python-modules/pyw800rf32/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "pyW800rf32";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-i0XXqohKY5pWIjcOCUxUQdx/FSSqgTnTaWcDxnIYjMk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
+
+  pythonImportsCheck = [ "W800rf32" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python library to communicate with the W800rf32 family of devices";
+    homepage = "https://github.com/horga83/pyW800rf32";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 736a0186fa96..bda8b125e368 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15183,6 +15183,8 @@ self: super: with self; {
 
   pyw215 = callPackage ../development/python-modules/pyw215 { };
 
+  pyw800rf32 = callPackage ../development/python-modules/pyw800rf32 { };
+
   pywal = callPackage ../development/python-modules/pywal { };
 
   pywatchman = callPackage ../development/python-modules/pywatchman { };

From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyw215: init at 0.8.0
Date: Sat, 19 Jul 2025 03:25:05 +0000
Message-ID: <426561.patch.08c5b11d444d@nixpkgs.nixlore.dev>
In-Reply-To: <426561@nixpkgs.nixlore.dev>
References: <426561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426561/commits/08c5b11d444d8b144edd440d272138e72157f4f2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyw215/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyw215/default.nix

diff --git a/pkgs/development/python-modules/pyw215/default.nix b/pkgs/development/python-modules/pyw215/default.nix
new file mode 100644
index 000000000000..44c3bfbe873f
--- /dev/null
+++ b/pkgs/development/python-modules/pyw215/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyw215";
+  version = "0.8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-AQRGXpuduHRMozEZQMNLX5f5GtJa3T/5rHIGqGvWUP4=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyW215" ];
+
+  meta = {
+    description = "Python library for interfacing with D-Link W215 Smart Plugs";
+    homepage = "https://github.com/linuxchristian/pyW215";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..96cffb81e2ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14995,6 +14995,8 @@ self: super: with self; {
 
   pyvows = callPackage ../development/python-modules/pyvows { };
 
+  pyw215 = callPackage ../development/python-modules/pyw215 { };
+
   pywal = callPackage ../development/python-modules/pywal { };
 
   pywatchman = callPackage ../development/python-modules/pywatchman { };

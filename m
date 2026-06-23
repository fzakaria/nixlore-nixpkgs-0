From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.adbc-driver-manager: init at 1.11.0
Date: Tue, 23 Jun 2026 16:04:54 +0000
Message-ID: <534632.patch.8fb3a890e51c@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/8fb3a890e51ce8442616966bf676ca3489b75b02
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../adbc-driver-manager/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/adbc-driver-manager/default.nix

diff --git a/pkgs/development/python-modules/adbc-driver-manager/default.nix b/pkgs/development/python-modules/adbc-driver-manager/default.nix
new file mode 100644
index 000000000000..ede872592456
--- /dev/null
+++ b/pkgs/development/python-modules/adbc-driver-manager/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adbc-driver-manager";
+  version = "1.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "adbc_driver_manager";
+    inherit (finalAttrs) version;
+    hash = "sha256-xkqqvrWBAQmrPSlhAI8bAU6fLYez30QWwqCApAI3r1A=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  # Tests create a circular dependency on adbc-driver-sqlite
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "adbc_driver_manager"
+  ];
+
+  meta = {
+    description = "A generic entrypoint for ADBC drivers";
+    homepage = "https://pypi.org/project/adbc-driver-manager";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e76e16fe9b95..58c2f075df0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -83,6 +83,8 @@ self: super: with self; {
 
   adb-shell = callPackage ../development/python-modules/adb-shell { };
 
+  adbc-driver-manager = callPackage ../development/python-modules/adbc-driver-manager { };
+
   adblock = callPackage ../development/python-modules/adblock { };
 
   adbutils = callPackage ../development/python-modules/adbutils { };

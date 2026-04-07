From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.casaconfig: init at 1.5.0
Date: Tue, 07 Apr 2026 17:51:26 +0000
Message-ID: <507670.patch.fc8c57ea28ab@nixpkgs.nixlore.dev>
In-Reply-To: <507670@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670/commits/fc8c57ea28ab8ccfaf0c924eb6bd477bf79641d7
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/casaconfig/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/casaconfig/default.nix

diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
new file mode 100644
index 000000000000..5b0040af4b1a
--- /dev/null
+++ b/pkgs/development/python-modules/casaconfig/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  certifi,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "casaconfig";
+  version = "1.5.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-/O0rzef1Yqn+ezjTWfe1oRIh6FyU1W3Ev9tuXldukys=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ certifi ];
+
+  meta = {
+    description = "Reference data and converters for CASA operation";
+    homepage = "https://casa.nrao.edu/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kiranshila ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 106da0d63b21..eb69ca3cf792 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2500,6 +2500,8 @@ self: super: with self; {
 
   casa-formats-io = callPackage ../development/python-modules/casa-formats-io { };
 
+  casaconfig = callPackage ../development/python-modules/casaconfig { };
+
   casadi = toPythonModule (
     pkgs.casadi.override {
       pythonSupport = true;

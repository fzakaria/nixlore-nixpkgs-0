From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.compit-inext-api: init at 0.3.1
Date: Wed, 05 Nov 2025 04:15:14 +0000
Message-ID: <458715.patch.8e2ce3a081a1@nixpkgs.nixlore.dev>
In-Reply-To: <458715@nixpkgs.nixlore.dev>
References: <458715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458715/commits/8e2ce3a081a1fe48b77c6931340d1b8a85e78423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compit-inext-api/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/compit-inext-api/default.nix

diff --git a/pkgs/development/python-modules/compit-inext-api/default.nix b/pkgs/development/python-modules/compit-inext-api/default.nix
new file mode 100644
index 000000000000..0263ecd56fe4
--- /dev/null
+++ b/pkgs/development/python-modules/compit-inext-api/default.nix
@@ -0,0 +1,40 @@
+{
+  aiofiles,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "compit-inext-api";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Przemko92";
+    repo = "compit-inext-api";
+    tag = version;
+    hash = "sha256-Wx3V0AdxNGLdCIl4G7FlfzeDSirRPnxgQ9Fbp5cRjFw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "compit_inext_api" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python client for the Compit iNext API";
+    homepage = "https://github.com/Przemko92/compit-inext-api";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22805eed7cc..c9edc5cbe55d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2929,6 +2929,8 @@ self: super: with self; {
 
   commonregex = callPackage ../development/python-modules/commonregex { };
 
+  compit-inext-api = callPackage ../development/python-modules/compit-inext-api { };
+
   compliance-trestle = callPackage ../development/python-modules/compliance-trestle { };
 
   complycube = callPackage ../development/python-modules/complycube { };

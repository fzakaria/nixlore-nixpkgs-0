From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-openevse-http: init at 0.2.4
Date: Thu, 26 Feb 2026 06:04:06 +0000
Message-ID: <494249.patch.7d9840b4b9c0@nixpkgs.nixlore.dev>
In-Reply-To: <494249@nixpkgs.nixlore.dev>
References: <494249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494249/commits/7d9840b4b9c02b0b08030fac1dad4db0dae82be9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-openevse-http/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-openevse-http/default.nix

diff --git a/pkgs/development/python-modules/python-openevse-http/default.nix b/pkgs/development/python-modules/python-openevse-http/default.nix
new file mode 100644
index 000000000000..bc1d7b5e044d
--- /dev/null
+++ b/pkgs/development/python-modules/python-openevse-http/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  awesomeversion,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  pytestCheckHook,
+  pytest-asyncio,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-openevse-http";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "firstof9";
+    repo = "python-openevse-http";
+    tag = finalAttrs.version;
+    hash = "sha256-aI1IU9mGThg9tNAqdgKAG5miuVDQozWJoBaoy3cFhwY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    awesomeversion
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    freezegun
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "openevsehttp" ];
+
+  meta = {
+    description = "Python wrapper for OpenEVSE HTTP API";
+    homepage = "https://github.com/firstof9/python-openevse-http";
+    changelog = "https://github.com/firstof9/python-openevse-http/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 018d05fc4efd..ff3351976148 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15654,6 +15654,8 @@ self: super: with self; {
 
   python-openems = callPackage ../development/python-modules/python-openems { };
 
+  python-openevse-http = callPackage ../development/python-modules/python-openevse-http { };
+
   python-opensky = callPackage ../development/python-modules/python-opensky { };
 
   python-openstackclient = callPackage ../development/python-modules/python-openstackclient { };

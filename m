From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.elkoep-aio-mqtt: init at 0.1.0b4
Date: Sun, 16 Nov 2025 08:02:50 +0000
Message-ID: <462161.patch.a5140ab27c95@nixpkgs.nixlore.dev>
In-Reply-To: <462161@nixpkgs.nixlore.dev>
References: <462161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462161/commits/a5140ab27c95319aebaded41b1ebc7ed04530cda
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elkoep-aio-mqtt/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/elkoep-aio-mqtt/default.nix

diff --git a/pkgs/development/python-modules/elkoep-aio-mqtt/default.nix b/pkgs/development/python-modules/elkoep-aio-mqtt/default.nix
new file mode 100644
index 000000000000..9e30e92a851b
--- /dev/null
+++ b/pkgs/development/python-modules/elkoep-aio-mqtt/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  attrs,
+  paho-mqtt,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "elkoep-aio-mqtt";
+  version = "0.1.0.beta.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "epdevlab";
+    repo = "elkoep-aio-mqtt";
+    tag = "0.1.0.beta.4";
+    hash = "sha256-pQzM0wLLZk6cEizhDqLbVF4pMeyefgSUU0ay3CiGgAE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    paho-mqtt
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "inelsmqtt" ];
+
+  meta = {
+    description = "Python library for iNELS mqtt protocol";
+    homepage = "https://github.com/epdevlab/elkoep-aio-mqtt";
+    changelog = "https://github.com/epdevlab/elkoep-aio-mqtt/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3dec5926a889..6509a33fe561 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4763,6 +4763,8 @@ self: super: with self; {
 
   elkm1-lib = callPackage ../development/python-modules/elkm1-lib { };
 
+  elkoep-aio-mqtt = callPackage ../development/python-modules/elkoep-aio-mqtt { };
+
   elmax = callPackage ../development/python-modules/elmax { };
 
   elmax-api = callPackage ../development/python-modules/elmax-api { };

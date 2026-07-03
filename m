From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.vtherm-api: init at 0.3.0
Date: Fri, 03 Jul 2026 06:53:08 +0000
Message-ID: <538043.patch.2fa9e71421e2@nixpkgs.nixlore.dev>
In-Reply-To: <538043@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043/commits/2fa9e71421e260946a8d02ba8ffd15db4a1531d0
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jmcollin78/vtherm_api/releases/tag/0.3.0

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 .../python-modules/vtherm-api/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/vtherm-api/default.nix

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
new file mode 100644
index 000000000000..37abc93a5435
--- /dev/null
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  home-assistant,
+  pythonOlder,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vtherm-api";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "jmcollin78";
+    repo = "vtherm_api";
+    tag = finalAttrs.version;
+    hash = "sha256-8YE9+Y+R6TvBKssRPvDLSdVzonDawWgg01Ngk94eMzM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ home-assistant ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "vtherm_api" ];
+
+  meta = {
+    changelog = "https://github.com/jmcollin78/vtherm_api/releases/tag/${finalAttrs.version}";
+    description = "API for Versatile Thermostat Home Assistant integrations";
+    homepage = "https://github.com/jmcollin78/vtherm_api";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ geri1701 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d26ad71ac9f..0e99aa82d882 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21558,6 +21558,8 @@ self: super: with self; {
 
   vt-py = callPackage ../development/python-modules/vt-py { };
 
+  vtherm-api = callPackage ../development/python-modules/vtherm-api { };
+
   vtjp = callPackage ../development/python-modules/vtjp { };
 
   vtk = toPythonModule (

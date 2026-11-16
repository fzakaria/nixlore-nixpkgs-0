From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.googlewifiapi: init at 0.1.3
Date: Mon, 16 Nov 2026 14:53:28 +0000
Message-ID: <589054.patch.4667e902e685@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/4667e902e6858d1063a8f56289c9207eef51ea74
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/googlewifiapi/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/googlewifiapi/default.nix

diff --git a/pkgs/development/python-modules/googlewifiapi/default.nix b/pkgs/development/python-modules/googlewifiapi/default.nix
new file mode 100644
index 000000000000..71e3c56d1a46
--- /dev/null
+++ b/pkgs/development/python-modules/googlewifiapi/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "googlewifiapi";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "EReaso";
+    repo = "GoogleWifiApi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k+/TEexMU/eFUlT7mxYvzsMM4MQ9k+eSHhs2M2sD1Ik=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "googlewifiapi" ];
+
+  meta = {
+    description = "Asynchronous Python wrapper for the local Google Wifi JSON API";
+    homepage = "https://github.com/EReaso/GoogleWifiApi";
+    changelog = "https://github.com/EReaso/GoogleWifiApi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..a1bea16b5e2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7286,6 +7286,8 @@ self: super: with self; {
 
   googletrans = callPackage ../development/python-modules/googletrans { };
 
+  googlewifiapi = callPackage ../development/python-modules/googlewifiapi { };
+
   gophish = callPackage ../development/python-modules/gophish { };
 
   gorilla = callPackage ../development/python-modules/gorilla { };

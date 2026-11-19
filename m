From: "Shiroki Satsuki" <me@shirok1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.xiaomi-weather: init at 0.1.0
Date: Thu, 19 Nov 2026 08:36:09 +0000
Message-ID: <590280.patch.b0ca163d66e5@nixpkgs.nixlore.dev>
In-Reply-To: <590280@nixpkgs.nixlore.dev>
References: <590280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590280/commits/b0ca163d66e5d5664e60b8c96dee3057094ab1c1
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/xiaomi-weather/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/xiaomi-weather/default.nix

diff --git a/pkgs/development/python-modules/xiaomi-weather/default.nix b/pkgs/development/python-modules/xiaomi-weather/default.nix
new file mode 100644
index 000000000000..4c0756e8527a
--- /dev/null
+++ b/pkgs/development/python-modules/xiaomi-weather/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xiaomi-weather";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchPypi {
+    pname = "xiaomi_weather";
+    inherit (finalAttrs) version;
+    hash = "sha256-JzYofdCHsfh02XMpeJl1xUWvrDVLCZljTIdHo7wkunQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "xiaomi_weather" ];
+
+  meta = {
+    description = "Typed asyncio client for Xiaomi Weather";
+    homepage = "https://github.com/shirok1/python-xiaomi-weather";
+    changelog = "https://github.com/shirok1/python-xiaomi-weather/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.shirok1 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 322bfb1824fe..8b572e40b1ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23189,6 +23189,8 @@ self: super: with self; {
 
   xiaomi-ble = callPackage ../development/python-modules/xiaomi-ble { };
 
+  xiaomi-weather = callPackage ../development/python-modules/xiaomi-weather { };
+
   xkbcommon = callPackage ../development/python-modules/xkbcommon { };
 
   xkcdpass = callPackage ../development/python-modules/xkcdpass { };

From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xiaomi-weather: init at 0.2.0
Date: Mon, 23 Nov 2026 21:54:02 +0000
Message-ID: <592291.patch.3bb6e2556206@nixpkgs.nixlore.dev>
In-Reply-To: <592291@nixpkgs.nixlore.dev>
References: <592291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592291/commits/3bb6e255620641d3c64c68d8072f5b867df0c048
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xiaomi-weather/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/xiaomi-weather/default.nix

diff --git a/pkgs/development/python-modules/xiaomi-weather/default.nix b/pkgs/development/python-modules/xiaomi-weather/default.nix
new file mode 100644
index 000000000000..b85cd651ea46
--- /dev/null
+++ b/pkgs/development/python-modules/xiaomi-weather/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xiaomi-weather";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "shirok1";
+    repo = "python-xiaomi-weather";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wii69gKBfjt6h+W61QNhc6fChR1UChbyLVLtEXKsTY4=";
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
+    changelog = "https://github.com/shirok1/python-xiaomi-weather/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..2f5ceafd0b79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23209,6 +23209,8 @@ self: super: with self; {
 
   xiaomi-ble = callPackage ../development/python-modules/xiaomi-ble { };
 
+  xiaomi-weather = callPackage ../development/python-modules/xiaomi-weather { };
+
   xkbcommon = callPackage ../development/python-modules/xkbcommon { };
 
   xkcdpass = callPackage ../development/python-modules/xkcdpass { };

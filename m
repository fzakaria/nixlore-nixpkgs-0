From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/87] python3Packages.tile-ble: init at 0.1.0
Date: Tue, 01 Dec 2026 15:28:24 +0000
Message-ID: <596149.patch.b13a814d44ed@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/b13a814d44ed1c784cfa68786ca44e1ccc90758d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tile-ble/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/tile-ble/default.nix

diff --git a/pkgs/development/python-modules/tile-ble/default.nix b/pkgs/development/python-modules/tile-ble/default.nix
new file mode 100644
index 000000000000..7c0c12deebaf
--- /dev/null
+++ b/pkgs/development/python-modules/tile-ble/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  aiohttp,
+  bleak,
+  bleak-retry-connector,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tile-ble";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joostlek";
+    repo = "python-tile-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZlSH9X4IvRR4Hlm1GUh3Q8o362DyqLHoFuyjZdqBLZ4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    bleak
+    bleak-retry-connector
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "tile_ble" ];
+
+  meta = {
+    description = "Asynchronous Python client for Tile trackers over Bluetooth";
+    homepage = "https://github.com/joostlek/python-tile-ble";
+    changelog = "https://github.com/joostlek/python-tile-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..81196f07ce63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21108,6 +21108,8 @@ self: super: with self; {
 
   tiktoken = callPackage ../development/python-modules/tiktoken { };
 
+  tile-ble = callPackage ../development/python-modules/tile-ble { };
+
   tiledb = callPackage ../development/python-modules/tiledb { inherit (pkgs) tiledb; };
 
   tilelang = callPackage ../development/python-modules/tilelang { };

From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lighthouse-ble: init at 0.2.0
Date: Mon, 23 Nov 2026 21:46:49 +0000
Message-ID: <592287.patch.5efbdbf64746@nixpkgs.nixlore.dev>
In-Reply-To: <592287@nixpkgs.nixlore.dev>
References: <592287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592287/commits/5efbdbf647461ffdf283f7f30f0fc615d90526a5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lighthouse-ble/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/lighthouse-ble/default.nix

diff --git a/pkgs/development/python-modules/lighthouse-ble/default.nix b/pkgs/development/python-modules/lighthouse-ble/default.nix
new file mode 100644
index 000000000000..007377707c2e
--- /dev/null
+++ b/pkgs/development/python-modules/lighthouse-ble/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  hatchling,
+  bleak,
+  bleak-retry-connector,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lighthouse-ble";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "g4bri3lDev";
+    repo = "lighthouse-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GnzYyrM25ycb66u+c+YK1DAVnMvip8MIG4lAFRfrTpc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "lighthouse_ble" ];
+
+  meta = {
+    description = "Async Bluetooth LE control of SteamVR Lighthouse base stations (Valve Index V2, HTC Vive V1)";
+    homepage = "https://github.com/g4bri3lDev/lighthouse-ble";
+    changelog = "https://github.com/g4bri3lDev/lighthouse-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "lighthouse-ble";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..6d863ce78c7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10064,6 +10064,8 @@ self: super: with self; {
 
   lightgbm = callPackage ../development/python-modules/lightgbm { };
 
+  lighthouse-ble = callPackage ../development/python-modules/lighthouse-ble { };
+
   lightify = callPackage ../development/python-modules/lightify { };
 
   lightning = callPackage ../development/python-modules/lightning { };

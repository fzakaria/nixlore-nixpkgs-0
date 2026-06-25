From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.wecom-aibot-sdk: init at 1.0.7
Date: Thu, 25 Jun 2026 11:24:36 +0000
Message-ID: <535249.patch.1ea8b75b3718@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/1ea8b75b3718ca2a686918e322242c1b2016247f
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wecom-aibot-sdk/default.nix               | 70 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/wecom-aibot-sdk/default.nix

diff --git a/pkgs/development/python-modules/wecom-aibot-sdk/default.nix b/pkgs/development/python-modules/wecom-aibot-sdk/default.nix
new file mode 100644
index 000000000000..73597a578327
--- /dev/null
+++ b/pkgs/development/python-modules/wecom-aibot-sdk/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  hatchling,
+  # Dependencies
+  cryptography,
+  httpx,
+  websockets,
+  # Optional dependencies
+  python-dotenv,
+  pytest,
+  pytest-asyncio,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "wecom-aibot-sdk";
+  version = "1.0.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xiaowangzhixiao";
+    repo = "wecom-aibot-python-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-34+UByfMw2t1/E+Of58K/s5f6hRc6DPIpVHbDaOoh3Y=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    cryptography
+    httpx
+    websockets
+  ];
+
+  optional-dependencies = {
+    examples = [
+      python-dotenv
+    ];
+    test = [
+      pytest
+      pytest-asyncio
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.test;
+  pythonImportsCheck = [
+    "wecom_aibot_sdk"
+  ];
+  enabledTestPaths = [
+    "tests"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "WeCom Enterprise Chatbot Python SDK";
+    homepage = "https://github.com/xiaowangzhixiao/wecom-aibot-python-sdk";
+    changelog = "https://github.com/xiaowangzhixiao/wecom-aibot-python-sdk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index afc7eef87e27..3f11e104f09d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -830,6 +830,7 @@ mapAliases {
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
+  wecom-aibot-python-sdk = throw "'wecom-aibot-python-sdk' has been renamed to/replaced by 'wecom-aibot-sdk'"; # added 2026-06-25
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   WSME = throw "'WSME' has been renamed to/replaced by 'wsme'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27cc916dbd8f..e63cea755ce3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22731,6 +22731,8 @@ self: super: with self; {
 
   webthing-ws = callPackage ../development/python-modules/webthing-ws { };
 
+  wecom-aibot-sdk = callPackage ../development/python-modules/wecom-aibot-sdk { };
+
   weconnect = callPackage ../development/python-modules/weconnect { };
 
   weconnect-mqtt = callPackage ../development/python-modules/weconnect-mqtt { };

From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sunsynk-api-client: init at 1.4.0
Date: Tue, 13 Oct 2026 03:31:06 +0000
Message-ID: <573470.patch.540258853b73@nixpkgs.nixlore.dev>
In-Reply-To: <573470@nixpkgs.nixlore.dev>
References: <573470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573470/commits/540258853b73fe603832c3cde2717c1ff07f7d8a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sunsynk-api-client/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/sunsynk-api-client/default.nix

diff --git a/pkgs/development/python-modules/sunsynk-api-client/default.nix b/pkgs/development/python-modules/sunsynk-api-client/default.nix
new file mode 100644
index 000000000000..36779bdaf8b1
--- /dev/null
+++ b/pkgs/development/python-modules/sunsynk-api-client/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sunsynk-api-client";
+  version = "1.4.0";
+  pyproject = true;
+  disabled = pythonOlder "3.13";
+
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "jamesridgway";
+    repo = "sunsynk-api-client";
+    tag = finalAttrs.version;
+    hash = "sha256-6TL0UPcfPI6B1QkkO5IP+2M4CbsyUnhflck10BPNRiU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "sunsynk.client" ];
+
+  meta = {
+    description = "API client for interacting with SunSynk APIs";
+    homepage = "https://github.com/jamesridgway/sunsynk-api-client";
+    changelog = "https://github.com/jamesridgway/sunsynk-api-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12945a0a3c89..ccf618720422 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20275,6 +20275,8 @@ self: super: with self; {
 
   sunpy = callPackage ../development/python-modules/sunpy { };
 
+  sunsynk-api-client = callPackage ../development/python-modules/sunsynk-api-client { };
+
   suntime = callPackage ../development/python-modules/suntime { };
 
   sunwatcher = callPackage ../development/python-modules/sunwatcher { };

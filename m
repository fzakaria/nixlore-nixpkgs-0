From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioecosmart: init at 0.1.0
Date: Tue, 17 Nov 2026 03:56:23 +0000
Message-ID: <589304.patch.44d2714469ee@nixpkgs.nixlore.dev>
In-Reply-To: <589304@nixpkgs.nixlore.dev>
References: <589304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589304/commits/44d2714469eea305a5d5c39f73e6f6471628d6be
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioecosmart/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioecosmart/default.nix

diff --git a/pkgs/development/python-modules/aioecosmart/default.nix b/pkgs/development/python-modules/aioecosmart/default.nix
new file mode 100644
index 000000000000..696ab1551a5e
--- /dev/null
+++ b/pkgs/development/python-modules/aioecosmart/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioecosmart";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "ecosmart-nz";
+    repo = "aioecosmart";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i0n12WQslieCKBdPQxeRPctkSdLMjeJ63yIeRbshhQA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aioecosmart" ];
+
+  meta = {
+    description = "Async client for the Ecosmart price API";
+    homepage = "https://github.com/ecosmart-nz/aioecosmart";
+    changelog = "https://github.com/ecosmart-nz/aioecosmart/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..45db353029b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -300,6 +300,8 @@ self: super: with self; {
 
   aioeagle = callPackage ../development/python-modules/aioeagle { };
 
+  aioecosmart = callPackage ../development/python-modules/aioecosmart { };
+
   aioecowitt = callPackage ../development/python-modules/aioecowitt { };
 
   aioelectricitymaps = callPackage ../development/python-modules/aioelectricitymaps { };

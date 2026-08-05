From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.aiospinel: init at 1.2.0
Date: Wed, 05 Aug 2026 17:38:07 +0000
Message-ID: <549606.patch.27ffcdcb5593@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/27ffcdcb55931995ea0eeb32f9794063d88dca4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for zigpy-ziggurat.
---
 .../python-modules/aiospinel/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiospinel/default.nix

diff --git a/pkgs/development/python-modules/aiospinel/default.nix b/pkgs/development/python-modules/aiospinel/default.nix
new file mode 100644
index 000000000000..1e5156451762
--- /dev/null
+++ b/pkgs/development/python-modules/aiospinel/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-timeout,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiospinel";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "aiospinel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AMIrm9AGFjRSDwJtDXcOH9HIBFiqszjjNma+egRa5Tw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-timeout
+  ];
+
+  pythonImportsCheck = [
+    "aiospinel"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Asyncio implementation of the Spinel protocol used to communicate with OpenThread RCPs over a serial connection";
+    homepage = "https://github.com/home-assistant-libs/aiospinel";
+    changelog = "https://github.com/home-assistant-libs/aiospinel/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f792d912e4dc..0e296171383b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -560,6 +560,8 @@ self: super: with self; {
 
   aiosonos = callPackage ../development/python-modules/aiosonos { };
 
+  aiospinel = callPackage ../development/python-modules/aiospinel { };
+
   aiosql = callPackage ../development/python-modules/aiosql { };
 
   aiosqlite = callPackage ../development/python-modules/aiosqlite { };

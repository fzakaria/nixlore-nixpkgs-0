From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.bleak-smlight: init at 1.1.1
Date: Wed, 05 Aug 2026 17:38:12 +0000
Message-ID: <549606.patch.ed2be10381d8@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/ed2be10381d83f977928c06313d2e9d9bfffa4aa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bleak-smlight/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/bleak-smlight/default.nix

diff --git a/pkgs/development/python-modules/bleak-smlight/default.nix b/pkgs/development/python-modules/bleak-smlight/default.nix
new file mode 100644
index 000000000000..50147c47e748
--- /dev/null
+++ b/pkgs/development/python-modules/bleak-smlight/default.nix
@@ -0,0 +1,57 @@
+{
+  bluetooth-data-tools,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  habluetooth,
+  lib,
+  poetry-core,
+  pysmlight,
+  pytest-asyncio,
+  pytest-codspeed,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bleak-smlight";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bluetooth-devices";
+    repo = "bleak-smlight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U98TZup4JV4D+g3YuVXyoUWTUjspGRymUiMasrT7ang=";
+  };
+
+  build-system = [
+    cython
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    bluetooth-data-tools
+    habluetooth
+    pysmlight
+  ];
+
+  pythonImportsCheck = [ "bleak_smlight" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-codspeed
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/bluetooth-devices/bleak-smlight/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Bleak backend for SMLIGHT SLZB Bluetooth proxies";
+    homepage = "https://github.com/bluetooth-devices/bleak-smlight";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e296171383b..fddcb4d3036f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2483,6 +2483,8 @@ self: super: with self; {
 
   bleak-retry-connector = callPackage ../development/python-modules/bleak-retry-connector { };
 
+  bleak-smlight = callPackage ../development/python-modules/bleak-smlight { };
+
   blebox-uniapi = callPackage ../development/python-modules/blebox-uniapi { };
 
   bless = callPackage ../development/python-modules/bless { };

From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.spinev-ble: init at 0.5.0
Date: Mon, 16 Nov 2026 14:53:16 +0000
Message-ID: <589054.patch.e440aae9e01e@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/e440aae9e01ee2bd4939062a2cbfbe410e08f856
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spinev-ble/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/spinev-ble/default.nix

diff --git a/pkgs/development/python-modules/spinev-ble/default.nix b/pkgs/development/python-modules/spinev-ble/default.nix
new file mode 100644
index 000000000000..8b904d06e884
--- /dev/null
+++ b/pkgs/development/python-modules/spinev-ble/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pythonOlder,
+  bleak,
+  bleak-retry-connector,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "spinev-ble";
+  version = "0.5.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "Dr-Blank";
+    repo = "spinev-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xQtSoFN5jktW5M+ZIwdRQCcHe4ocLH4YiSogviz4v1E=";
+  };
+
+  build-system = [ hatchling ];
+
+  optional-dependencies.bleak = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.bleak;
+
+  pythonImportsCheck = [ "spinev_ble" ];
+
+  meta = {
+    description = "Local Bluetooth LE control for Exicom Spin EV chargers";
+    homepage = "https://github.com/Dr-Blank/spinev-ble";
+    changelog = "https://github.com/Dr-Blank/spinev-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "spinev-ble";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..3ab5ed6e4fb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20068,6 +20068,8 @@ self: super: with self; {
 
   spidev = callPackage ../development/python-modules/spidev { };
 
+  spinev-ble = callPackage ../development/python-modules/spinev-ble { };
+
   spinners = callPackage ../development/python-modules/spinners { };
 
   splines = callPackage ../development/python-modules/splines { };

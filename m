From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.nrf-ota: init at 0.4.0
Date: Wed, 05 Aug 2026 17:37:40 +0000
Message-ID: <549606.patch.5da12fe83d51@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/5da12fe83d51b582e61fb8711222953e3f80a4a8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for py-opendisplay.
---
 .../python-modules/nrf-ota/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/nrf-ota/default.nix

diff --git a/pkgs/development/python-modules/nrf-ota/default.nix b/pkgs/development/python-modules/nrf-ota/default.nix
new file mode 100644
index 000000000000..0771ddd07f87
--- /dev/null
+++ b/pkgs/development/python-modules/nrf-ota/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  bleak,
+  mypy,
+  ruff,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nrf-ota";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenDisplay";
+    repo = "nrf-ota";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l7mcwf0HZfzcTVitGwzEnD+RxC5/ujAsOgGyQFZZprE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    bleak
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "nrf_ota"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Flash firmware to Nordic nRF5x devices over BLE";
+    homepage = "https://github.com/OpenDisplay/nrf-ota";
+    changelog = "https://github.com/OpenDisplay/nrf-ota/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c55f3f9197a..ffcbf9294843 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11930,6 +11930,8 @@ self: super: with self; {
 
   npyscreen = callPackage ../development/python-modules/npyscreen { };
 
+  nrf-ota = callPackage ../development/python-modules/nrf-ota { };
+
   nrgkick-api = callPackage ../development/python-modules/nrgkick-api { };
 
   nsapi = callPackage ../development/python-modules/nsapi { };

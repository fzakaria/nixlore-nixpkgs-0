From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.modbus-connection: init at 3.3.0
Date: Mon, 06 Jul 2026 01:50:36 +0000
Message-ID: <538840.patch.3d8a6e75ec65@nixpkgs.nixlore.dev>
In-Reply-To: <538840@nixpkgs.nixlore.dev>
References: <538840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538840/commits/3d8a6e75ec65db9465255645a763d57920f64311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modbus-connection/default.nix             | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/modbus-connection/default.nix

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
new file mode 100644
index 000000000000..ee941c0f623b
--- /dev/null
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -0,0 +1,63 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pymodbus,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  tmodbus,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "modbus-connection";
+  version = "3.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "modbus-connection";
+    tag = finalAttrs.version;
+    hash = "sha256-IEdOLd+BjX2b6bQS7hw33CyuDFVJ5dO0BaHLLhGp3LE=";
+  };
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
+    hatchling
+  ];
+
+  optional-dependencies = {
+    pymodbus = [
+      pymodbus
+    ]
+    ++ pymodbus.optional-dependencies.serial;
+    tmodbus = [
+      tmodbus
+    ]
+    ++ tmodbus.optional-dependencies.async-serial
+    ++ tmodbus.optional-dependencies.smart;
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [
+    "modbus_connection"
+  ];
+
+  meta = {
+    description = "Small, backend-neutral Modbus connection abstraction";
+    homepage = "https://github.com/home-assistant-libs/modbus-connection";
+    changelog = "https://github.com/home-assistant-libs/modbus-connection/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c95ad1659460..d2f71262370e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10689,6 +10689,8 @@ self: super: with self; {
 
   modal = callPackage ../development/python-modules/modal { };
 
+  modbus-connection = callPackage ../development/python-modules/modbus-connection { };
+
   modbus-tk = callPackage ../development/python-modules/modbus-tk { };
 
   moddb = callPackage ../development/python-modules/moddb { };

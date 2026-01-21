From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.victron-mqtt: init at 2026.1.8
Date: Wed, 21 Jan 2026 17:43:25 +0000
Message-ID: <482364.patch.1313780fc41f@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/1313780fc41fe1e23660ccbe998ae27b9541040f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for victro-vrm.
---
 .../python-modules/victron-mqtt/default.nix   | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/victron-mqtt/default.nix

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
new file mode 100644
index 000000000000..582aa93285f8
--- /dev/null
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  paho-mqtt,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  victron-vrm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "victron-mqtt";
+  version = "2026.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomer-w";
+    repo = "victron_mqtt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KSfP7kZZzMPYa6HWlLS/jF6kJWyHX8SemA9bTPsI11w=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    paho-mqtt
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # requires local mqtt broker
+    "test_connect"
+    "test_create_full_raw_snapshot"
+    "test_devices_and_metrics"
+    "test_two_hubs_connect"
+    # network access
+    "test_connect_auth_failure"
+  ];
+
+  pythonImportsCheck = [
+    "victron_mqtt"
+  ];
+
+  meta = {
+    changelog = "https://github.com/tomer-w/victron_mqtt/releases/tag/${finalAttrs.src.tag}";
+    description = "Victron Venus MQTT client library documentation";
+    homepage = "https://github.com/tomer-w/victron_mqtt";
+    license = lib.licenses.mit;
+    inherit (victron-vrm.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd8310f85433..c6e52a30c78e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20418,6 +20418,8 @@ self: super: with self; {
 
   vharfbuzz = callPackage ../development/python-modules/vharfbuzz { };
 
+  victron-mqtt = callPackage ../development/python-modules/victron-mqtt { };
+
   victron-vrm = callPackage ../development/python-modules/victron-vrm { };
 
   videocr = callPackage ../development/python-modules/videocr { };

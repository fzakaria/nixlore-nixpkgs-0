From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/64] home-assistant-custom-components.sleep_as_android_mqtt: rename from sleep_as_android
Date: Fri, 31 Oct 2025 22:51:05 +0000
Message-ID: <457380.patch.6d8e1b6d305f@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/6d8e1b6d305f7dc64de4779ef5b0c2a9ab9af32e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and upgrade from 2.3.2 -> 3.0.2.

https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v3.0.0
https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v3.0.1
https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v3.0.2
---
 .../sleep_as_android/package.nix              | 65 -----------------
 .../sleep_as_android_mqtt/package.nix         | 71 +++++++++++++++++++
 2 files changed, 71 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
deleted file mode 100644
index 373923e17a3d..000000000000
--- a/pkgs/servers/home-assistant/custom-components/sleep_as_android/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  pyhaversion,
-  nix-update-script,
-  # Test dependencies
-  pytestCheckHook,
-  pytest-homeassistant-custom-component,
-  aiohttp-cors,
-  paho-mqtt,
-}:
-let
-  version = "2.3.2";
-in
-buildHomeAssistantComponent {
-  owner = "IATkachenko";
-  domain = "sleep_as_android";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "IATkachenko";
-    repo = "HA-SleepAsAndroid";
-    tag = "v${version}";
-    hash = "sha256-aJKjHZcRdmiXJdtWRY4fv5oxCHTDIVpvZEwhIE9ISv8=";
-  };
-
-  dependencies = [
-    pyhaversion
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-homeassistant-custom-component
-    aiohttp-cors
-    paho-mqtt
-  ];
-
-  pytestFlags = [
-    # Fixes `AttributeError: 'async_generator' object has no attribute 'data'`
-    #  See https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/issues/158
-    "--asyncio-mode=auto"
-  ];
-
-  disabledTests = [
-    # Broken on upstream, see https://github.com/IATkachenko/HA-SleepAsAndroid/issues/85
-    #  AttributeError: module 'homeassistant.data_entry_flow' has no attribute 'RESULT_TYPE_FORM'
-    "test_successful_config_flow"
-    "test_options_flow"
-
-    # Likely fails due to --asyncio-mode=auto
-    #  TypeError: object MagicMock can't be used in 'await' expression
-    "test_async_setup_entry"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Sleep As Android integration for Home Assistant";
-    homepage = "https://github.com/IATkachenko/HA-SleepAsAndroid";
-    changelog = "https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ blenderfreaky ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix b/pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix
new file mode 100644
index 000000000000..f461f86da1ee
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/sleep_as_android_mqtt/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  pyhaversion,
+  nix-update-script,
+  # Test dependencies
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+  aiohttp-cors,
+  paho-mqtt,
+}:
+let
+  version = "3.0.2";
+in
+buildHomeAssistantComponent {
+  owner = "IATkachenko";
+  domain = "sleep_as_android_mqtt";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "IATkachenko";
+    repo = "HA-SleepAsAndroid";
+    tag = "v${version}";
+    hash = "sha256-vJAi63RMF7jdmLUZNmnSqNxbiJi52/PgmTQm0KB3ZP8=";
+  };
+
+  postPatch = ''
+    # Fix incomplete rename of package name
+    substituteInPlace tests/unit/test_instance.py \
+      --replace-fail "sleep_as_android." "sleep_as_android_mqtt."
+  '';
+
+  dependencies = [
+    pyhaversion
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-homeassistant-custom-component
+    aiohttp-cors
+    paho-mqtt
+  ];
+
+  pytestFlags = [
+    # Fixes `AttributeError: 'async_generator' object has no attribute 'data'`
+    #  See https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/issues/158
+    "--asyncio-mode=auto"
+  ];
+
+  disabledTests = [
+    # Broken on upstream, see https://github.com/IATkachenko/HA-SleepAsAndroid/issues/85
+    #  AttributeError: module 'homeassistant.data_entry_flow' has no attribute 'RESULT_TYPE_FORM'
+    "test_successful_config_flow"
+    "test_options_flow"
+
+    # Likely fails due to --asyncio-mode=auto
+    #  TypeError: object MagicMock can't be used in 'await' expression
+    "test_async_setup_entry"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sleep As Android integration for Home Assistant";
+    homepage = "https://github.com/IATkachenko/HA-SleepAsAndroid";
+    changelog = "https://github.com/IATkachenko/HA-SleepAsAndroid/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ blenderfreaky ];
+  };
+}

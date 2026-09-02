From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/93] home-assistant-custom-components.frigate: 5.15.4 -> 5.15.6
Date: Wed, 02 Sep 2026 20:40:51 +0000
Message-ID: <559280.patch.f5be9f01de6e@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/f5be9f01de6e4b100e908e25dff0620f38d5c6a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.15.5
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.15.6
---
 .../custom-components/frigate/package.nix     | 17 ++++--
 .../remove-advanced-options-gate.patch        | 57 -------------------
 2 files changed, 13 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/frigate/remove-advanced-options-gate.patch

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index f390a4a79ed4..b5de4d08b39b 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -19,13 +19,13 @@
 buildHomeAssistantComponent rec {
   owner = "blakeblackshear";
   domain = "frigate";
-  version = "5.15.4";
+  version = "5.15.6";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
     tag = "v${version}";
-    hash = "sha256-xckHpwKujlWJ0M/fDlCU96WocMIlMk37+TwmY8iEnNo=";
+    hash = "sha256-xh8+X4C6QCb2Y4fbo60xCX3QuXEktbopB2DbOTfzAhA=";
   };
 
   patches = [
@@ -35,8 +35,6 @@ buildHomeAssistantComponent rec {
     ./llmcontext-user-prompt.patch
     # https://github.com/blakeblackshear/frigate-hass-integration/pull/1096
     ./async-publish-compat.patch
-    # https://github.com/blakeblackshear/frigate-hass-integration/pull/1095
-    ./remove-advanced-options-gate.patch
   ];
 
   dependencies = [
@@ -61,6 +59,17 @@ buildHomeAssistantComponent rec {
     "test_frigate_camera_setup_birdseye"
     "test_frigate_camera_setup_webrtc"
     "test_frigate_camera_setup_birdseye_webrtc"
+    "test_binary_sensor_device_info"
+    # https://github.com/blakeblackshear/frigate-hass-integration/issues/1121
+    "test_camera_device_info"
+    "test_get_frigate_via_device_legacy"
+    "test_entry_remove_old_devices"
+    "test_profile_select_option"
+    "test_profile_select_device_info"
+    "test_per_camerazone_device_info"
+    "test_per_camerazone_device_info"
+    "test_per_entry_device_info"
+    "test_switch_device_info"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/servers/home-assistant/custom-components/frigate/remove-advanced-options-gate.patch b/pkgs/servers/home-assistant/custom-components/frigate/remove-advanced-options-gate.patch
deleted file mode 100644
index b95bd77a8298..000000000000
--- a/pkgs/servers/home-assistant/custom-components/frigate/remove-advanced-options-gate.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 88c34b9d3bc34307cae90e286aa5305e7d74fb91 Mon Sep 17 00:00:00 2001
-From: Martin Weinelt <hexa@darmstadt.ccc.de>
-Date: Thu, 4 Jun 2026 18:28:22 +0200
-Subject: [PATCH] Remove advanced options gate
-
-https://developers.home-assistant.io/blog/2026/05/26/advanced-mode-config-flow-deprecation/
----
- custom_components/frigate/config_flow.py |  3 ---
- tests/test_config_flow.py                | 23 -----------------------
- 2 files changed, 26 deletions(-)
-
-diff --git a/custom_components/frigate/config_flow.py b/custom_components/frigate/config_flow.py
-index 263dcff0..45d7c8d6 100644
---- a/custom_components/frigate/config_flow.py
-+++ b/custom_components/frigate/config_flow.py
-@@ -161,9 +161,6 @@ async def async_step_init(
-         if user_input is not None:
-             return self.async_create_entry(title="", data=user_input)
- 
--        if not self.show_advanced_options:
--            return self.async_abort(reason="only_advanced_options")
--
-         schema: dict[Any, Any] = {
-             # Whether to enable Frigate-native WebRTC for camera streaming
-             vol.Optional(
-diff --git a/tests/test_config_flow.py b/tests/test_config_flow.py
-index 41b38408..1a4011f3 100644
---- a/tests/test_config_flow.py
-+++ b/tests/test_config_flow.py
-@@ -281,26 +281,3 @@ async def test_options_advanced(hass: HomeAssistant) -> None:
-         assert result["data"][CONF_NOTIFICATION_PROXY_EXPIRE_AFTER_SECONDS] == 60
-         assert not result["data"][CONF_NOTIFICATION_PROXY_ENABLE]
-         assert not result["data"][CONF_MEDIA_BROWSER_ENABLE]
--
--
--async def test_options(hass: HomeAssistant) -> None:
--    """Check an options flow without advanced options."""
--
--    config_entry = create_mock_frigate_config_entry(hass)
--    mock_client = create_mock_frigate_client()
--
--    with patch(
--        "custom_components.frigate.config_flow.FrigateApiClient",
--        return_value=mock_client,
--    ), patch(
--        "custom_components.frigate.async_setup_entry",
--        return_value=True,
--    ):
--        await hass.async_block_till_done()
--
--        result = await hass.config_entries.options.async_init(
--            config_entry.entry_id,
--        )
--
--        assert result["type"] == FlowResultType.ABORT
--        assert result["reason"] == "only_advanced_options"
-

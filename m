From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.38.0 -> 0.38.1
Date: Wed, 09 Dec 2026 14:17:57 +0000
Message-ID: <599856.patch.53f7e3feb586@nixpkgs.nixlore.dev>
In-Reply-To: <599856@nixpkgs.nixlore.dev>
References: <599856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599856/commits/53f7e3feb586548e7c14947af3905f804ec73856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.38.0...v0.38.1

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.38.1
---
 .../ha-2026.12-tests.patch                    | 98 -------------------
 .../philips-sonicare-ble/package.nix          | 10 +-
 2 files changed, 2 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/ha-2026.12-tests.patch

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/ha-2026.12-tests.patch b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/ha-2026.12-tests.patch
deleted file mode 100644
index 7e11d158f511..000000000000
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/ha-2026.12-tests.patch
+++ /dev/null
@@ -1,98 +0,0 @@
-From 95e13e91f35a9f1ef12311f67dc8b77b37bb62a4 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
-Date: Tue, 8 Dec 2026 14:50:30 +0100
-Subject: [PATCH] Fix device registry tests on Home Assistant 2026.12
-
----
- tests/test_condor_port_gating.py   | 11 +++--------
- tests/test_device_registry_info.py | 15 ++++++++++-----
- tests/test_sub_device_link.py      |  8 ++++++--
- 3 files changed, 19 insertions(+), 15 deletions(-)
-
-diff --git a/tests/test_condor_port_gating.py b/tests/test_condor_port_gating.py
-index 44b98bb..15c1b81 100644
---- a/tests/test_condor_port_gating.py
-+++ b/tests/test_condor_port_gating.py
-@@ -688,9 +688,7 @@ async def test_the_empty_brushhead_subdevice_goes_too(hass) -> None:
- 
-     _async_drop_unserved_condor_entities(hass, entry)
- 
--    assert (
--        dev_reg.async_get_device(identifiers={(DOMAIN, f"{ADDRESS}_brushhead")}) is None
--    )
-+    assert dev_reg.async_get(sub.id) is None
- 
- 
- async def test_the_brushhead_subdevice_survives_a_served_port(hass) -> None:
-@@ -702,17 +700,14 @@ async def test_the_brushhead_subdevice_survives_a_served_port(hass) -> None:
- 
-     entry = make_entry(hass, HX742X_PORTS)
-     dev_reg = dr.async_get(hass)
--    dev_reg.async_get_or_create(
-+    sub = dev_reg.async_get_or_create(
-         config_entry_id=entry.entry_id,
-         identifiers={(DOMAIN, f"{ADDRESS}_brushhead")},
-     )
- 
-     _async_drop_unserved_condor_entities(hass, entry)
- 
--    assert (
--        dev_reg.async_get_device(identifiers={(DOMAIN, f"{ADDRESS}_brushhead")})
--        is not None
--    )
-+    assert dev_reg.async_get(sub.id) is not None
- 
- 
- async def test_dropping_session_storage_removes_both_sensors(hass) -> None:
-diff --git a/tests/test_device_registry_info.py b/tests/test_device_registry_info.py
-index 47c3715..aa5b335 100644
---- a/tests/test_device_registry_info.py
-+++ b/tests/test_device_registry_info.py
-@@ -210,10 +210,15 @@ def test_sub_device_names_are_translatable(hass) -> None:
-         (PhilipsConnectionEntity, "connection"),
-     ):
-         info = _sub_device_info(hass, cls)
--        assert info["translation_key"] == key
--        assert info["translation_placeholders"] == {"device_name": "Bathroom Sonicare"}
--        # A leftover "name" would win over the key and silently undo this.
--        assert "name" not in info
-+        if isinstance(info, dict):  # DeviceInfo before HA 2026.12
-+            assert info["translation_key"] == key
-+            assert info["translation_placeholders"] == {"device_name": "Bathroom Sonicare"}
-+            # A leftover "name" would win over the key and silently undo this.
-+            assert "name" not in info
-+        else:
-+            assert info.translation_key == key
-+            assert info.translation_placeholders == {"device_name": "Bathroom Sonicare"}
-+            assert info.name is dr.Undefined
- 
- 
- def test_sub_device_keys_resolve_to_the_localized_names(hass) -> None:
-@@ -221,7 +226,7 @@ def test_sub_device_keys_resolve_to_the_localized_names(hass) -> None:
- 
-     A wrong key path or a renamed placeholder makes async_get_or_create fall
-     back to the bare key — "brush_head", parent name lost — which the
--    dict-level test above cannot see. Templates come from the real
-+    DeviceInfo-level test above cannot see. Templates come from the real
-     strings.json, so a renamed key or a missing device section fails here.
-     """
-     strings = json.loads(
-diff --git a/tests/test_sub_device_link.py b/tests/test_sub_device_link.py
-index 6585e84..fd432d5 100644
---- a/tests/test_sub_device_link.py
-+++ b/tests/test_sub_device_link.py
-@@ -104,8 +104,12 @@ def test_sub_device_info_names_no_parent(hass) -> None:
-     coordinator = PhilipsSonicareCoordinator(hass, entry, StubTransport())
-     for cls in (PhilipsBrushHeadEntity, PhilipsConnectionEntity):
-         info = cls(coordinator, entry)._attr_device_info
--        assert "via_device" not in info
--        assert "via_device_id" not in info
-+        if isinstance(info, dict):  # DeviceInfo before HA 2026.12
-+            assert "via_device" not in info
-+            assert "via_device_id" not in info
-+        else:
-+            assert info.via_device is dr.Undefined
-+            assert info.via_device_id is dr.Undefined
- 
- 
- def test_link_hangs_both_sub_devices_under_the_brush(hass) -> None:
diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 9500f30edea0..da0c0a4569cc 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,21 +10,15 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.38.0";
+  version = "0.38.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cRH8l7DXed8quxbT/71IgJPuTVdl6pjKw2SlwEVzkyE=";
+    hash = "sha256-QOx6HqJ7hrSgs0XV1L8f/u+h0Mmxz8IYdqL9BIq81b4=";
   };
 
-  patches = [
-    # Fix device registry tests on Home Assistant 2026.12
-    # https://github.com/mtheli/philips_sonicare_ble/pull/59
-    ./ha-2026.12-tests.patch
-  ];
-
   nativeCheckInputs = [
     pytest-homeassistant-custom-component
     pytestCheckHook

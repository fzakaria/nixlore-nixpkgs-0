From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] home-assistant: 2026.5.3 -> 2026.5.4
Date: Sat, 23 May 2026 12:28:29 +0000
Message-ID: <523097.c4525347832@nixpkgs.nixlore.dev>
In-Reply-To: <523097@nixpkgs.nixlore.dev>
References: <523097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523097#issuecomment-4525347832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did two rebased, first applying the fixup, than rebasing against master to drop a commit that was already there.

I would suggest that we ignore those tests:

> tests.home-assistant-components.homewizard

Fails in tests, not sure if we need to update a package for them to pass.
```
FAILED tests/components/homewizard/test_select.py::test_select_entity_snapshots[HWE-P1-select.device_battery_group_mode] - assert None
FAILED tests/components/homewizard/test_select.py::test_select_set_option[HWE-P1-select.device_battery_group_mode-standby-standby] - AssertionError: expected call not found.
FAILED tests/components/homewizard/test_select.py::test_select_set_option[HWE-P1-select.device_battery_group_mode-to_full-to_full] - AssertionError: expected call not found.
FAILED tests/components/homewizard/test_select.py::test_select_set_option[HWE-P1-select.device_battery_group_mode-zero-zero] - AssertionError: expected call not found.
FAILED tests/components/homewizard/test_select.py::test_select_request_error[HWE-P1-select.device_battery_group_mode-zero] - Failed: DID NOT RAISE <class 'homeassistant.exceptions.HomeAssistantError'>
FAILED tests/components/homewizard/test_select.py::test_select_request_error[HWE-P1-select.device_battery_group_mode-standby] - Failed: DID NOT RAISE <class 'homeassistant.exceptions.HomeAssistantError'>
FAILED tests/components/homewizard/test_select.py::test_select_request_error[HWE-P1-select.device_battery_group_mode-to_full] - Failed: DID NOT RAISE <class 'homeassistant.exceptions.HomeAssistantError'>
FAILED tests/components/homewizard/test_select.py::test_select_unauthorized_error[HWE-P1-select.device_battery_group_mode-to_full] - Failed: DID NOT RAISE <class 'homeassistant.exceptions.HomeAssistantError'>
FAILED tests/components/homewizard/test_select.py::test_select_unreachable[select.device_battery_group_mode-combined-RequestError-HWE-P1] - assert None
FAILED tests/components/homewizard/test_select.py::test_select_unreachable[select.device_battery_group_mode-combined-UnsupportedError-HWE-P1] - assert None
FAILED tests/components/homewizard/test_select.py::test_select_multiple_state_changes[HWE-P1-select.device_battery_group_mode] - AssertionError: expected call not found.
FAILED tests/components/homewizard/test_select.py::test_disabled_by_default_selects[HWE-P1-no-batteries-entity_ids0] - assert None
```
> tests.home-assistant-components.lutron_caseta
```
FAILED tests/components/lutron_caseta/test_binary_sensor.py::test_battery_sensor_handles_bridge_response_error - assert None is not None
```
> tests.home-assistant-components.shelly

tests take forever as they are probably timing sensitive
```
FAILED tests/components/shelly/test_coordinator.py::test_block_sleeping_device_connection_error - AssertionError: assert 'Sleeping device did not update' in '2026-05-23 12:2...
FAILED tests/components/shelly/test_coordinator.py::test_rpc_sleeping_device_connection_error - AssertionError: assert 'Sleeping device did not update' in '2026-05-23 12:2...
```
> home-assistant-custom-components.mypyllant

mypyllant has an update, lets see if that fixes the test failure. Nope, saidly not...
```
ERROR tests/test_services.py::test_service_generate_test_data[test_data0] - AttributeError: 'NoneType' object has no attribute 'general'
ERROR tests/test_services.py::test_service_export[test_data0] - AttributeError: 'NoneType' object has no attribute 'general'
```

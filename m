From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.modbus-connection: 4.10.0 -> 4.12.3, python3Packages.modbus-connection: 4.10.0 -> 4.12.
Date: Fri, 02 Oct 2026 08:55:28 +0000
Message-ID: <569352.c5948595768@nixpkgs.nixlore.dev>
In-Reply-To: <569352@nixpkgs.nixlore.dev>
References: <569352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569352#issuecomment-5948595768
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569352`
Commit: `43ca53a64a33aa39baab29b3a723ef978b40d1ea`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tests.home-assistant-components.modbus
- tests.home-assistant-components.sofar

  ✅ 13 packages built:

- python314Packages.modbus-connection
- python314Packages.flexit-modbus
- python313Packages.modbus-connection
- python313Packages.flexit-modbus
- python314Packages.pystiebeleltron
- python314Packages.sofar-modbus
- python313Packages.pystiebeleltron
- tests.home-assistant-components.flexit
- python314Packages.fronius-modbus
- python313Packages.fronius-modbus
- python313Packages.sofar-modbus
- tests.home-assistant-components.stiebel_eltron
- tests.home-assistant-components.fronius

---

tests.home-assistant-components.modbus
<pre>2026-10-02 08:54:47.622 INFO     MainThread tests.common:common.py:1683 Adding mock integration platform: test.config_flow
2026-10-02 08:54:47.622 INFO     MainThread tests.common:common.py:1618 Adding mock config flow: test
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.setup:Setting up test
------------------------------ Captured log call -------------------------------
2026-10-02 08:54:47.623 INFO     MainThread homeassistant.setup:setup.py:393 Setting up test
=============================== warnings summary ===============================
tests/components/modbus/test_connection.py::test_one_device_cannot_be_used_with_two_link_settings
  /build/source/tests/components/modbus/test_connection.py:118: DeprecationWarning: ModbusTcpParams(framer=&#x27;rtu&#x27;) is deprecated. RTU frames a serial line, so carrying it over a socket is a serial link: use ModbusSerialParams(device=&quot;socket://1.2.3.4:502&quot;, framer=&#x27;rtu&#x27;) instead.
    hass, entry, ModbusTcpParams(host=&quot;1.2.3.4&quot;, port=502, framer=&quot;rtu&quot;), 2

tests/components/modbus/test_connection.py::test_a_temporary_unit_cannot_clash_with_held_link_settings
  /build/source/tests/components/modbus/test_connection.py:254: DeprecationWarning: ModbusTcpParams(framer=&#x27;rtu&#x27;) is deprecated. RTU frames a serial line, so carrying it over a socket is a serial link: use ModbusSerialParams(device=&quot;socket://1.2.3.4:502&quot;, framer=&#x27;rtu&#x27;) instead.
    hass, ModbusTcpParams(host=&quot;1.2.3.4&quot;, port=502, framer=&quot;rtu&quot;), 2

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/modbus/test_connection.py::test_one_device_cannot_be_used_with_two_link_settings - Failed: DID NOT RAISE HomeAssistantError
FAILED tests/components/modbus/test_connection.py::test_a_temporary_unit_cannot_clash_with_held_link_settings - Failed: DID NOT RAISE HomeAssistantError
============ 2 failed, 462 passed, 7 skipped, 2 warnings in 45.69s =============</pre>

tests.home-assistant-components.sofar
<pre>
Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/sofar/test_config_flow.py::test_user_step_success - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_config_flow.py::test_user_step_success_without_model - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_config_flow.py::test_user_step_errors[cannot_connect] - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_config_flow.py::test_user_step_errors[unrecognized_inverter] - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_config_flow.py::test_user_step_already_configured - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_init.py::test_settings_failure_does_not_block_reading_sensors - assert None is not None
FAILED tests/components/sofar/test_init.py::test_settings_recover_without_a_reload - assert None is not None
FAILED tests/components/sofar/test_init.py::test_device_info_carries_the_firmware_versions - AssertionError: assert None == &#x27;V100&#x27;
FAILED tests/components/sofar/test_init.py::test_device_versions_recover_without_a_reload - AssertionError: assert None == &#x27;V100&#x27;
FAILED tests/components/sofar/test_init.py::test_every_component_failing_recovers_on_a_later_poll - AssertionError: assert &#x27;no component answered&#x27; in &#x27;2026-10-02 08:54:35.177 ...
FAILED tests/components/sofar/test_init.py::test_total_survives_a_torn_first_poll_after_reload - AssertionError: assert &#x27;unknown&#x27; == &#x27;1000.0&#x27;
FAILED tests/components/sofar/test_sensor.py::test_all_entities - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/sofar/test_sensor.py::test_sensor_description_components_are_real - TypeError: SofarInverter.__init__() missing 1 required keyword-only argumen...
FAILED tests/components/sofar/test_sensor.py::test_enabled_by_default_partition[pv] - AssertionError: assert 71 == 72
FAILED tests/components/sofar/test_sensor.py::test_enabled_by_default_partition[hybrid] - AssertionError: assert 137 == 138
FAILED tests/components/sofar/test_sensor.py::test_settings_backed_sensor_created_and_state - assert None is not None
======================== 16 failed, 22 passed in 3.98s =========================</pre>

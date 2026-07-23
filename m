From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: wiz integration stopped working
Date: Thu, 23 Jul 2026 06:50:53 +0000
Message-ID: <544794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544794
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The wiz integration seems to be incompatible with the current version of home assistant or it is just broken.

### Steps to reproduce

* Install home assistant on nixos-unstable from a month or two ago or so with the wiz integration.
* Add some lamps.
* Update to current nixos-unstable.
* After home assistant restarts, it throws some errors about the wiz lamps, and is not able to communicate with them anymore.

### Expected behaviour

After the update, the lamps continue working normally.

### Screenshots

_No response_

### Relevant log output
```console
Jul 23 09:33:03 local hass[836461]: 2026-07-23 09:33:03.651 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
Jul 23 09:33:03 local hass[836461]: 2026-07-23 09:33:03.793 WARNING (SyncWorker_0) [homeassistant.loader] We found a custom integration hacs which has not been tested by Home Assistant. This component might cause stability problems, be sure to disable it if you experience issues with Home Assistant
Jul 23 09:33:09 local hass[836461]: 2026-07-23 09:33:09.887 WARNING (MainThread) [homeassistant.components.lovelace] Lovelace is running in storage mode. Define resources via user interface
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.250 ERROR (MainThread) [homeassistant.components.light] Error while setting up wiz platform for light: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 61, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities([WizBulbEntity(entry.runtime_data, entry.title)])
Jul 23 09:33:51 local hass[836461]:                         ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 92, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 100, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (brightness := state.get_brightness()) is not None:
Jul 23 09:33:51 local hass[836461]:                       ^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.261 ERROR (MainThread) [homeassistant.components.number] Error while setting up wiz platform for number: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 93, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities(
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~^
Jul 23 09:33:51 local hass[836461]:         WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         for description in NUMBERS
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         if _supports_number_description(entry.runtime_data.bulb, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:     )
Jul 23 09:33:51 local hass[836461]:     ^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 615, in _async_schedule_add_entities_for_entry
Jul 23 09:33:51 local hass[836461]:     new_entities if type(new_entities) is list else list(new_entities)
Jul 23 09:33:51 local hass[836461]:                                                     ~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 94, in <genexpr>
Jul 23 09:33:51 local hass[836461]:     WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 113, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 128, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (value := self.entity_description.value_fn(self._device)) is not None:
Jul 23 09:33:51 local hass[836461]:                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 49, in <lambda>
Jul 23 09:33:51 local hass[836461]:     value_fn=lambda device: cast(int | None, device.state.get_speed()),
Jul 23 09:33:51 local hass[836461]:                                              ^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.268 ERROR (MainThread) [homeassistant.components.sensor] Error while setting up wiz platform for sensor: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 51, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     WizSensor(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 76, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 82, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     self._attr_native_value = self._device.state.pilotResult.get(
Jul 23 09:33:51 local hass[836461]:                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.272 ERROR (MainThread) [homeassistant.components.light] Error while setting up wiz platform for light: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 61, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities([WizBulbEntity(entry.runtime_data, entry.title)])
Jul 23 09:33:51 local hass[836461]:                         ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 92, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 100, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (brightness := state.get_brightness()) is not None:
Jul 23 09:33:51 local hass[836461]:                       ^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.274 ERROR (MainThread) [homeassistant.components.number] Error while setting up wiz platform for number: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 93, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities(
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~^
Jul 23 09:33:51 local hass[836461]:         WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         for description in NUMBERS
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         if _supports_number_description(entry.runtime_data.bulb, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:     )
Jul 23 09:33:51 local hass[836461]:     ^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 615, in _async_schedule_add_entities_for_entry
Jul 23 09:33:51 local hass[836461]:     new_entities if type(new_entities) is list else list(new_entities)
Jul 23 09:33:51 local hass[836461]:                                                     ~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 94, in <genexpr>
Jul 23 09:33:51 local hass[836461]:     WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 113, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 128, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (value := self.entity_description.value_fn(self._device)) is not None:
Jul 23 09:33:51 local hass[836461]:                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 49, in <lambda>
Jul 23 09:33:51 local hass[836461]:     value_fn=lambda device: cast(int | None, device.state.get_speed()),
Jul 23 09:33:51 local hass[836461]:                                              ^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.277 ERROR (MainThread) [homeassistant.components.sensor] Error while setting up wiz platform for sensor: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 51, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     WizSensor(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 76, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 82, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     self._attr_native_value = self._device.state.pilotResult.get(
Jul 23 09:33:51 local hass[836461]:                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.279 ERROR (MainThread) [homeassistant.components.light] Error while setting up wiz platform for light: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 61, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities([WizBulbEntity(entry.runtime_data, entry.title)])
Jul 23 09:33:51 local hass[836461]:                         ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 92, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 100, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (brightness := state.get_brightness()) is not None:
Jul 23 09:33:51 local hass[836461]:                       ^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.281 ERROR (MainThread) [homeassistant.components.number] Error while setting up wiz platform for number: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 93, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities(
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~^
Jul 23 09:33:51 local hass[836461]:         WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         for description in NUMBERS
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         if _supports_number_description(entry.runtime_data.bulb, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:     )
Jul 23 09:33:51 local hass[836461]:     ^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 615, in _async_schedule_add_entities_for_entry
Jul 23 09:33:51 local hass[836461]:     new_entities if type(new_entities) is list else list(new_entities)
Jul 23 09:33:51 local hass[836461]:                                                     ~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 94, in <genexpr>
Jul 23 09:33:51 local hass[836461]:     WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 113, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 128, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (value := self.entity_description.value_fn(self._device)) is not None:
Jul 23 09:33:51 local hass[836461]:                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 49, in <lambda>
Jul 23 09:33:51 local hass[836461]:     value_fn=lambda device: cast(int | None, device.state.get_speed()),
Jul 23 09:33:51 local hass[836461]:                                              ^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.284 ERROR (MainThread) [homeassistant.components.sensor] Error while setting up wiz platform for sensor: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 51, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     WizSensor(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 76, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 82, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     self._attr_native_value = self._device.state.pilotResult.get(
Jul 23 09:33:51 local hass[836461]:                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.286 ERROR (MainThread) [homeassistant.components.light] Error while setting up wiz platform for light: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 61, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities([WizBulbEntity(entry.runtime_data, entry.title)])
Jul 23 09:33:51 local hass[836461]:                         ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 92, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/light.py", line 100, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (brightness := state.get_brightness()) is not None:
Jul 23 09:33:51 local hass[836461]:                       ^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_brightness'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.288 ERROR (MainThread) [homeassistant.components.number] Error while setting up wiz platform for number: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 93, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     async_add_entities(
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~^
Jul 23 09:33:51 local hass[836461]:         WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         for description in NUMBERS
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:         if _supports_number_description(entry.runtime_data.bulb, description)
Jul 23 09:33:51 local hass[836461]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:     )
Jul 23 09:33:51 local hass[836461]:     ^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 615, in _async_schedule_add_entities_for_entry
Jul 23 09:33:51 local hass[836461]:     new_entities if type(new_entities) is list else list(new_entities)
Jul 23 09:33:51 local hass[836461]:                                                     ~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 94, in <genexpr>
Jul 23 09:33:51 local hass[836461]:     WizSpeedNumber(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 113, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 128, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     if (value := self.entity_description.value_fn(self._device)) is not None:
Jul 23 09:33:51 local hass[836461]:                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/number.py", line 49, in <lambda>
Jul 23 09:33:51 local hass[836461]:     value_fn=lambda device: cast(int | None, device.state.get_speed()),
Jul 23 09:33:51 local hass[836461]:                                              ^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'get_speed'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.291 ERROR (MainThread) [homeassistant.components.sensor] Error while setting up wiz platform for sensor: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/helpers/entity_platform.py", line 496, in _async_setup_platform
Jul 23 09:33:51 local hass[836461]:     await asyncio.shield(awaitable)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 51, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     WizSensor(entry.runtime_data, entry.title, description)
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 76, in __init__
Jul 23 09:33:51 local hass[836461]:     self._async_update_attrs()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/wiz/sensor.py", line 82, in _async_update_attrs
Jul 23 09:33:51 local hass[836461]:     self._attr_native_value = self._device.state.pilotResult.get(
Jul 23 09:33:51 local hass[836461]:                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]: AttributeError: 'list' object has no attribute 'pilotResult'
Jul 23 09:33:51 local hass[836461]: 2026-07-23 09:33:51.638 ERROR (MainThread) [homeassistant.config_entries] Error setting up entry Google Translate text-to-speech for google_translate
Jul 23 09:33:51 local hass[836461]: Traceback (most recent call last):
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 798, in __async_setup_with_context
Jul 23 09:33:51 local hass[836461]:     result = await component.async_setup_entry(hass, self)
Jul 23 09:33:51 local hass[836461]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/google_translate/__init__.py", line 12, in async_setup_entry
Jul 23 09:33:51 local hass[836461]:     await hass.config_entries.async_forward_entry_setups(entry, PLATFORMS)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 2777, in async_forward_entry_setups
Jul 23 09:33:51 local hass[836461]:     await integration.async_get_platforms(platforms)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/loader.py", line 1202, in async_get_platforms
Jul 23 09:33:51 local hass[836461]:     import_future.result()
Jul 23 09:33:51 local hass[836461]:     ~~~~~~~~~~~~~~~~~~~~^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/loader.py", line 1171, in async_get_platforms
Jul 23 09:33:51 local hass[836461]:     await self.hass.async_add_import_executor_job(
Jul 23 09:33:51 local hass[836461]:         self._load_platforms, platform_names
Jul 23 09:33:51 local hass[836461]:     )
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/concurrent/futures/thread.py", line 86, in run
Jul 23 09:33:51 local hass[836461]:     result = ctx.run(self.task)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/concurrent/futures/thread.py", line 73, in run
Jul 23 09:33:51 local hass[836461]:     return fn(*args, **kwargs)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/loader.py", line 1114, in _load_platforms
Jul 23 09:33:51 local hass[836461]:     platform_name: self._load_platform(platform_name)
Jul 23 09:33:51 local hass[836461]:                    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/loader.py", line 1289, in _load_platform
Jul 23 09:33:51 local hass[836461]:     cache[full_name] = self._import_platform(platform_name)
Jul 23 09:33:51 local hass[836461]:                        ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/loader.py", line 1321, in _import_platform
Jul 23 09:33:51 local hass[836461]:     return importlib.import_module(f"{self.pkg_path}.{platform_name}")
Jul 23 09:33:51 local hass[836461]:            ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/util/loop.py", line 201, in protected_loop_func
Jul 23 09:33:51 local hass[836461]:     return func(*args, **kwargs)
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/importlib/__init__.py", line 88, in import_module
Jul 23 09:33:51 local hass[836461]:     return _bootstrap._gcd_import(name[level:], package, level)
Jul 23 09:33:51 local hass[836461]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
Jul 23 09:33:51 local hass[836461]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
Jul 23 09:33:51 local hass[836461]:   File "/nix/store/q8vz3iiazq0fahvhk97bhhrnzafz59yw-homeassistant-2026.7.2/lib/python3.14/site-packages/homeassistant/components/google_translate/tts.py", line 7, in <module>
Jul 23 09:33:51 local hass[836461]:     from gtts import gTTS, gTTSError
Jul 23 09:33:51 local hass[836461]: ModuleNotFoundError: No module named 'gtts'
```
### Additional context

There are four lamps in the log output above. I tried to focus only on the startup where all the errors are thrown, but it's possible that there is other stuff in the log as well. At least at the very beginning there are a few relevant errors.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Notify maintainers

@dotlambda @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544794

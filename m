From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.looptime: disable failing time-based tests on darwin
Date: Mon, 23 Mar 2026 21:33:59 +0000
Message-ID: <502823.c4113839391@nixpkgs.nixlore.dev>
In-Reply-To: <502823@nixpkgs.nixlore.dev>
References: <502823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502823#issuecomment-4113839391
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502823](https://github.com/NixOS/nixpkgs/pull/502823)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502823`
Commit: [`03542a04716df0ba473e5573ac617826b5a3429c`](https://github.com/NixOS/nixpkgs/commit/03542a04716df0ba473e5573ac617826b5a3429c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03542a04716df0ba473e5573ac617826b5a3429c..pull/502823/head))
Merge: [`add8c0ae68c1d7a27680da4450d4887b011b9871`](https://github.com/NixOS/nixpkgs/commit/add8c0ae68c1d7a27680da4450d4887b011b9871)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23460901392

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.otbr

  :white_check_mark: 12 packages built:

- python313Packages.looptime
- python313Packages.looptime.dist
- python313Packages.zha
- python313Packages.zha.dist
- python314Packages.looptime
- python314Packages.looptime.dist
- python314Packages.zha
- python314Packages.zha.dist
- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.zha

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.homeassistant_sky_connect
<pre>2026-03-23 21:31:08.497 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
2026-03-23 21:31:08.499 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new update.homeassistant_sky_connect entity: update.home_assistant_skyconnect_3c0ed67c_firmware
2026-03-23 21:31:08.506 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-03-23 21:31:08.509 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-03-23 21:31:08.511 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new switch.homeassistant_sky_connect entity: switch.home_assistant_skyconnect_3c0ed67c_beta_firmware_updates
2026-03-23 21:31:08.520 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-03-23 21:31:08.523 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_sky_connect/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 31 passed, 2 warnings in 5.68s ===================</pre>

tests.home-assistant-component-tests.otbr
<pre>    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 100 passed, 2 warnings, 2 errors in 7.97s ===================</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.otbr

  :white_check_mark: 11 packages built:

- python313Packages.looptime
- python313Packages.looptime.dist
- python313Packages.zha
- python313Packages.zha.dist
- python314Packages.looptime
- python314Packages.looptime.dist
- python314Packages.zha
- python314Packages.zha.dist
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.zha

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.homeassistant_connect_zbt2
<pre>2026-03-23 21:30:37.492 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
2026-03-23 21:30:37.493 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new update.homeassistant_connect_zbt2 entity: update.home_assistant_connect_zbt_2_80b54eefae18_firmware
2026-03-23 21:30:37.497 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-03-23 21:30:37.499 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_connect_zbt2.switch
2026-03-23 21:30:37.500 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new switch.homeassistant_connect_zbt2 entity: switch.home_assistant_connect_zbt_2_80b54eefae18_beta_firmware_updates
2026-03-23 21:30:37.505 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_connect_zbt2.switch
2026-03-23 21:30:37.507 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_connect_zbt2/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 17 passed, 2 warnings in 3.00s ===================</pre>

tests.home-assistant-component-tests.homeassistant_sky_connect
<pre>2026-03-23 21:30:38.457 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new switch.homeassistant_sky_connect entity: switch.home_assistant_skyconnect_3c0ed67c_beta_firmware_updates
2026-03-23 21:30:38.460 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded update from homeassistant.components.update
2026-03-23 21:30:38.463 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-03-23 21:30:38.466 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
2026-03-23 21:30:38.469 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new update.homeassistant_sky_connect entity: update.home_assistant_skyconnect_3c0ed67c_firmware
2026-03-23 21:30:38.478 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-03-23 21:30:38.480 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_sky_connect/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 31 passed, 2 warnings in 3.92s ===================</pre>

tests.home-assistant-component-tests.otbr
<pre>    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 100 passed, 2 warnings, 2 errors in 7.98s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.looptime
- python313Packages.looptime.dist
- python314Packages.looptime
- python314Packages.looptime.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.looptime
- python313Packages.looptime.dist
- python314Packages.looptime
- python314Packages.looptime.dist

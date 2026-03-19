From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: 0.8.0 -> 1.0.0
Date: Thu, 19 Mar 2026 14:33:38 +0000
Message-ID: <501108.c4090576884@nixpkgs.nixlore.dev>
In-Reply-To: <501108@nixpkgs.nixlore.dev>
References: <501108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501108#issuecomment-4090576884
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501108`
Commit: `af503093c5455c99a0d3d543c8baf192136f0697`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.otbr

  :white_check_mark: 11 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- tests.home-assistant-component-tests.hassio
- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_green
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.zha

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.otbr
<pre>    return Task(coro, loop=loop, name=name, eager_start=True)
Traceback (most recent call last):
  File &quot;/build/source/homeassistant/helpers/integration_platform.py&quot;, line 122, in _async_process_integration_platforms_for_component
    await asyncio.gather(*futures)
  File &quot;/build/source/homeassistant/util/logging.py&quot;, line 179, in _async_wrapper
    log_exception(format_err, *args)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/util/logging.py&quot;, line 177, in _async_wrapper
    await async_func(*args)
  File &quot;/build/source/homeassistant/components/homeassistant_hardware/silabs_multiprotocol_addon.py&quot;, line 160, in _register_multipan_platform
    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======================== 100 passed, 2 errors in 7.16s =========================</pre>

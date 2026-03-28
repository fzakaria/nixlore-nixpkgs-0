From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otbr-api: 2.9.0 -> 2.10.0
Date: Sat, 28 Mar 2026 14:51:45 +0000
Message-ID: <498369.c4148206119@nixpkgs.nixlore.dev>
In-Reply-To: <498369@nixpkgs.nixlore.dev>
References: <498369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498369#issuecomment-4148206119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498369`
Commit: `b98576543abd1f38671ca574e08bfc616c7c9629`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.otbr

  :white_check_mark: 7 packages built:

- python313Packages.python-otbr-api
- python313Packages.python-otbr-api.dist
- python314Packages.python-otbr-api
- python314Packages.python-otbr-api.dist
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.thread

---

Error logs: `x86_64-linux`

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
================== 100 passed, 2 warnings, 2 errors in 6.60s ===================</pre>

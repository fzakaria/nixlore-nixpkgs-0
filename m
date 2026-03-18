From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiocomelit: 2.0.0 -> 2.0.1
Date: Wed, 18 Mar 2026 10:09:59 +0000
Message-ID: <500793.c4081274944@nixpkgs.nixlore.dev>
In-Reply-To: <500793@nixpkgs.nixlore.dev>
References: <500793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500793#issuecomment-4081274944
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500793`
Commit: `563a53da242ca02026b8385d3e8e50b77d7fdea0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.comelit

  :white_check_mark: 4 packages built:

- python313Packages.aiocomelit
- python313Packages.aiocomelit.dist
- python314Packages.aiocomelit
- python314Packages.aiocomelit.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.comelit
<pre>  File &quot;/build/source/homeassistant/helpers/update_coordinator.py&quot;, line 200, in async_update_listeners
    update_callback()
    ~~~~~~~~~~~~~~~^^
  File &quot;/build/source/homeassistant/components/comelit/humidifier.py&quot;, line 165, in _handle_coordinator_update
    self._update_attributes()
    ~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/source/homeassistant/components/comelit/humidifier.py&quot;, line 145, in _update_attributes
    values = load_api_data(device, HUMIDIFIER_DOMAIN)
  File &quot;/build/source/homeassistant/components/comelit/utils.py&quot;, line 37, in load_api_data
    raise HomeAssistantError(
        translation_domain=domain, translation_key=&quot;invalid_clima_data&quot;
    )
homeassistant.exceptions.HomeAssistantError: invalid_clima_data
2026-03-18 10:09:22.102 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-2832&#x27; coro=&lt;test_humidifier_data_update_bad_data() running at /build/source/tests/components/comelit/test_humidifier.py:159&gt; cb=[_run_until_complete_cb() at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/runners.py:100&gt; took 5.000 seconds
--------------------------- snapshot report summary ----------------------------
16 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/comelit/test_climate.py::test_climate_data_update_bad_data - homeassistant.exceptions.HomeAssistantError: invalid_clima_data
ERROR tests/components/comelit/test_humidifier.py::test_humidifier_data_update_bad_data - homeassistant.exceptions.HomeAssistantError: invalid_clima_data
========================= 89 passed, 2 errors in 7.37s =========================</pre>

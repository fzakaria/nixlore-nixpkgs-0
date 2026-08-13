From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modbus-connection: 3.9.0 -> 4.6.1
Date: Thu, 13 Aug 2026 02:28:27 +0000
Message-ID: <552093.c5275221874@nixpkgs.nixlore.dev>
In-Reply-To: <552093@nixpkgs.nixlore.dev>
References: <552093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552093#issuecomment-5275221874
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552093`
Commit: `15816d6634fcc869bae5cfb99be7d48d6f8a9785`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.stiebel_eltron

  :white_check_mark: 4 packages built:

- python313Packages.modbus-connection
- python313Packages.pystiebeleltron
- python314Packages.modbus-connection
- python314Packages.pystiebeleltron

---

tests.home-assistant-components.stiebel_eltron
<pre>2026-08-13 02:27:57.751 DEBUG    MainThread homeassistant.core:core.py:1607 Bus:Handling &lt;Event homeassistant_close[L]&gt;
2026-08-13 02:27:57.758 WARNING  MainThread tests.conftest:conftest.py:422 Lingering timer after test &lt;TimerHandle when=1048862.197613 DataUpdateCoordinator.__wrap_handle_refresh_interval() created at /build/source/homeassistant/helpers/update_coordinator.py:277&gt;
2026-08-13 02:27:57.760 DEBUG    MainThread asyncio:base_events.py:743 Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
2026-08-13 02:27:57.762 DEBUG    MainThread asyncio:base_events.py:743 Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):

tests/conftest.py:153
  /build/source/tests/conftest.py:153: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/stiebel_eltron/test_init.py::test_unload_entry_does_not_close_connection_if_platform_unload_fails - assert False is True
 +  where False = &lt;modbus_connection.mock.MockModbusConnection object at 0x7fffea878050&gt;.connected
=================== 1 failed, 38 passed, 2 warnings in 3.27s ===================</pre>

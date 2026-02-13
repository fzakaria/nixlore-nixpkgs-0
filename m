From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.librouteros: 3.4.1 -> 3.4.2
Date: Fri, 13 Feb 2026 16:30:36 +0000
Message-ID: <489702.c3898114311@nixpkgs.nixlore.dev>
In-Reply-To: <489702@nixpkgs.nixlore.dev>
References: <489702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489702#issuecomment-3898114311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489702`
Commit: `0b4f6636a0f282bab80b36da51684e0162e44fb9`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- tests.home-assistant-component-tests.mikrotik

  :white_check_mark: 22 packages built:

- bundlewrap (python313Packages.bundlewrap)
- bundlewrap.dist (python313Packages.bundlewrap.dist)
- python313Packages.bundlewrap-keepass
- python313Packages.bundlewrap-keepass.dist
- python313Packages.bundlewrap-pass
- python313Packages.bundlewrap-pass.dist
- python313Packages.bundlewrap-teamvault
- python313Packages.bundlewrap-teamvault.dist
- python313Packages.librouteros
- python313Packages.librouteros.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python314Packages.bundlewrap
- python314Packages.bundlewrap-keepass
- python314Packages.bundlewrap-keepass.dist
- python314Packages.bundlewrap-pass
- python314Packages.bundlewrap-pass.dist
- python314Packages.bundlewrap-teamvault
- python314Packages.bundlewrap-teamvault.dist
- python314Packages.bundlewrap.dist
- python314Packages.librouteros
- python314Packages.librouteros.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.mikrotik
<pre>  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 762, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/mikrotik/__init__.py&quot;, line 27, in async_setup_entry
    await hass.async_add_executor_job(coordinator.api.get_hub_details)
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/concurrent/futures/thread.py&quot;, line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File &quot;/build/source/homeassistant/components/mikrotik/coordinator.py&quot;, line 102, in get_hub_details
    self.hostname = self.get_info(NAME)
                    ~~~~~~~~~~~~~^^^^^^
  File &quot;/build/source/homeassistant/components/mikrotik/coordinator.py&quot;, line 96, in get_info
    if data := self.command(MIKROTIK_SERVICES[cmd], suppress_errors=(cmd == INFO)):
               ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/mikrotik/coordinator.py&quot;, line 228, in command
    return list(self.api(cmd=cmd))
                ~~~~~~~~^^^^^^^^^
TypeError: Api.__call__() missing 1 required positional argument: &#x27;cmd&#x27;
=========================== short test summary info ============================
FAILED tests/components/mikrotik/test_init.py::test_successful_config_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
========================= 1 failed, 20 passed in 1.02s =========================</pre>

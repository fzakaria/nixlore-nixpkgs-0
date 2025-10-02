From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioasuswrt: 1.4.0 -> 1.5.0
Date: Thu, 02 Oct 2025 12:15:13 +0000
Message-ID: <447103.c3360919732@nixpkgs.nixlore.dev>
In-Reply-To: <447103@nixpkgs.nixlore.dev>
References: <447103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447103#issuecomment-3360919732
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447103`
Commit: `271adc4df7d728deb158b06eee3b98bc17cb0617`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.asuswrt

  :white_check_mark: 4 packages built:

- python312Packages.aioasuswrt
- python312Packages.aioasuswrt.dist
- python313Packages.aioasuswrt
- python313Packages.aioasuswrt.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.asuswrt
<pre>    hassjob.target(*args)
  File &quot;/build/source/homeassistant/core.py&quot;, line 1436, in __call__
    self.hass.async_run_hass_job(self.listener_job, event)
  File &quot;/build/source/homeassistant/core.py&quot;, line 940, in async_run_hass_job
    return self._async_add_hass_job(hassjob, *args, background=background)
  File &quot;/build/source/homeassistant/core.py&quot;, line 755, in _async_add_hass_job
    task = create_eager_task(
  File &quot;/build/source/homeassistant/util/async_.py&quot;, line 44, in create_eager_task
    return Task(coro, loop=loop, name=name, eager_start=True)
Traceback (most recent call last):
  File &quot;/build/source/homeassistant/components/asuswrt/__init__.py&quot;, line 24, in async_close_connection
    await router.close()
  File &quot;/build/source/homeassistant/components/asuswrt/router.py&quot;, line 363, in close
    await self._api.async_disconnect()
  File &quot;/build/source/homeassistant/components/asuswrt/bridge.py&quot;, line 227, in async_disconnect
    self._api.connection.disconnect()
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/unittest/mock.py&quot;, line 690, in __getattr__
    raise AttributeError(&quot;Mock object has no attribute %r&quot; % name)
AttributeError: Mock object has no attribute &#x27;disconnect&#x27;. Did you mean: &#x27;_disconnect&#x27;?</pre>

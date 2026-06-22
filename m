From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant-custom-components.alarmo: No module named 'paho'
Date: Mon, 22 Jun 2026 08:25:31 +0000
Message-ID: <534179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534179
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Error log from home assistant:
```bash
Setup failed for custom integration 'alarmo': Unable to import component: No module named 'paho'

Traceback (most recent call last):
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/setup.py", line 341, in _async_setup_component
    component = await integration.async_get_component()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1042, in async_get_component
    self._component_future.result()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1022, in async_get_component
    comp = await self.hass.async_add_import_executor_job(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self._get_component, True
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/concurrent/futures/thread.py", line 86, in run
    result = ctx.run(self.task)
  File "/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/concurrent/futures/thread.py", line 73, in run
    return fn(*args, **kwargs)
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1082, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/util/loop.py", line 201, in protected_loop_func
    return func(*args, **kwargs)
  File "/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/var/lib/hass/custom_components/alarmo/__init__.py", line 34, in <module>
    from .mqtt import MqttHandler
  File "/var/lib/hass/custom_components/alarmo/mqtt.py", line 11, in <module>
    from homeassistant.components import mqtt
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/components/mqtt/__init__.py", line 45, in <module>
    from . import debug_info, discovery
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/components/mqtt/debug_info.py", line 15, in <module>
    from .models import DATA_MQTT, PublishPayloadType
  File "/nix/store/9ikw0ymw0gp7gv2yr6hlvfbkaa96m93d-homeassistant-2026.6.3/lib/python3.14/site-packages/homeassistant/components/mqtt/models.py", line 12, in <module>
    from paho.mqtt.client import MQTTMessage
ModuleNotFoundError: No module named 'paho'
```
### Steps to reproduce

1. install the custom component `alarmo`
2. go to the home assistant logs page.

### Expected behaviour

No python errors, custom component works.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@mindstorms6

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534179

From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: "systemmonitor" broken, psutil version mismatch
Date: Tue, 03 Mar 2026 08:04:56 +0000
Message-ID: <496133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496133
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

System monitor integration is broken on HASS 2026.2.3.

Sounds like a version mismatch for `pythonPackages.psutil` - see logs for further details.

HASS config: https://github.com/matteo-pacini/nixos-configs/blob/master/hosts/Nexus/services/home-assistant.nix

### Steps to reproduce

- Run latest HASS with System Monitor integration turned on.

### Expected behaviour

System monitor integration should load correctly

### Screenshots

_No response_

### Relevant log output
```console
Logger: homeassistant.setup
Source: setup.py:343
First occurred: 3:01:53 AM (1 occurrence)
Last logged: 3:01:53 AM

Setup failed for 'systemmonitor': Unable to import component: cannot import name 'sbattery' from 'psutil._common' (/nix/store/cmhwsajfy5ygcxvd6x5kvsixdjm61zc8-python3.13-psutil-7.2.1/lib/python3.13/site-packages/psutil/_common.py)
Traceback (most recent call last):
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/loader.py", line 1018, in async_get_component
    comp = await self.hass.async_add_import_executor_job(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self._get_component, True
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/loader.py", line 1078, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/util/loop.py", line 201, in protected_loop_func
    return func(*args, **kwargs)
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/systemmonitor/__init__.py", line 14, in <module>
    from .coordinator import SystemMonitorCoordinator
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/systemmonitor/coordinator.py", line 12, in <module>
    from psutil._common import sbattery, sdiskusage, shwtemp, snetio, snicaddr, sswap
ImportError: cannot import name 'sbattery' from 'psutil._common' (/nix/store/cmhwsajfy5ygcxvd6x5kvsixdjm61zc8-python3.13-psutil-7.2.1/lib/python3.13/site-packages/psutil/_common.py)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/setup.py", line 343, in _async_setup_component
    component = await integration.async_get_component()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/loader.py", line 1038, in async_get_component
    self._component_future.result()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/loader.py", line 1030, in async_get_component
    comp = self._get_component()
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/loader.py", line 1078, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/util/loop.py", line 201, in protected_loop_func
    return func(*args, **kwargs)
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/systemmonitor/__init__.py", line 14, in <module>
    from .coordinator import SystemMonitorCoordinator
  File "/nix/store/gcfdamlgxkd0hfwzjzaz23pmlmjc183j-homeassistant-2026.2.3/lib/python3.13/site-packages/homeassistant/components/systemmonitor/coordinator.py", line 12, in <module>
    from psutil._common import sbattery, sdiskusage, shwtemp, snetio, snicaddr, sswap
ImportError: cannot import name 'sbattery' from 'psutil._common' (/nix/store/cmhwsajfy5ygcxvd6x5kvsixdjm61zc8-python3.13-psutil-7.2.1/lib/python3.13/site-packages/psutil/_common.py)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260227.dd9b079`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/kzqqrhnhh9q3dnrj3x10cdihmj09yc8p-source`

### Notify maintainers

@dotlambda @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496133

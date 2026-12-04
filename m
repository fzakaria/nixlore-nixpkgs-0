From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: thread integration cannot find python_otbr_api
Date: Fri, 04 Dec 2026 16:19:03 +0000
Message-ID: <597552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597552
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I'm trying to upgrade from 26.05 to 26.11 and the thread integration doesn't work, because it can't find one of its dependencies. From the code in nixpkgs the dependency should be available.

### Steps to reproduce

Set up the thread integration in 26.05 and then upgrade to 26.11.

### Minimal reproducer
```nix
services.home-assistant.extraComponents = [ "thread" ];
```
### Expected behaviour

The dependency python_otbr_api should be found.

### Screenshots

_No response_

### Relevant log output
```console
Logger: homeassistant.setup
Source: setup.py:337
First occurred: 5:12:42 PM (1 occurrence)
Last logged: 5:12:42 PM

Setup failed for 'thread': Unable to import component: No module named 'python_otbr_api'
Traceback (most recent call last):
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/setup.py", line 337, in _async_setup_component
    component = await integration.async_get_component()
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1195, in async_get_component
    self._component_future.result()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1175, in async_get_component
    comp = await self.hass.async_add_import_executor_job(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self._get_component, True
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/concurrent/futures/thread.py", line 86, in run
    result = ctx.run(self.task)
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/concurrent/futures/thread.py", line 73, in run
    return fn(*args, **kwargs)
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/loader.py", line 1235, in _get_component
    ComponentProtocol, importlib.import_module(self.pkg_path)
                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/util/loop.py", line 201, in protected_loop_func
    return func(*args, **kwargs)
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 763, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/components/thread/__init__.py", line 9, in <module>
    from .dataset_store import (
    ...<5 lines>...
    )
  File "/nix/store/0n3wkg85zy9vj0r05g2m50grdsk90dky-homeassistant-2026.11.3/lib/python3.14/site-packages/homeassistant/components/thread/dataset_store.py", line 12, in <module>
    from python_otbr_api import tlv_parser
ModuleNotFoundError: No module named 'python_otbr_api'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261121.94c3211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/0j3mwnl5n7xfl45ar8nn4z08iq5l34qq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597552

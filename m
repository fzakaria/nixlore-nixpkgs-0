From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: throttled: ModuleNotFoundError: No module named 'dbus_next'
Date: Tue, 07 Jul 2026 20:06:11 +0000
Message-ID: <539365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539365
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Throttled fails to start

### Steps to reproduce

`services.throttled.enable = true`

### Expected behaviour

It shouldn't crash on startup due to a missing dependency

### Screenshots

_No response_

### Relevant log output
```console
Jul 07 12:40:32 apple throttled.py[203951]: [I] Detected CPU architecture: Intel KabyLake
Jul 07 12:40:32 apple throttled.py[203951]: [I] Trying to unlock MSR allow_writes.
Jul 07 12:40:32 apple throttled.py[203951]: [I] Testing if undervolt is supported...
Jul 07 12:40:32 apple throttled.py[203951]: [I] Testing if HWP is supported...
Jul 07 12:40:32 apple throttled.py[203951]: [I] Loading config file.
Jul 07 12:40:32 apple throttled.py[203951]: [I] Starting main loop.
Jul 07 12:40:32 apple throttled.py[203995]: setpci: Cannot map ecam region: Operation not permitted.
Jul 07 12:40:32 apple throttled.py[203951]: Traceback (most recent call last):
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/migg9ar07gg52kpkwvfwcy7g5r5c4shf-throttled-0.12/bin/.throttled.py-wrapped", line 1166, in <module>
Jul 07 12:40:32 apple throttled.py[203951]:     main()
Jul 07 12:40:32 apple throttled.py[203951]:     ~~~~^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/migg9ar07gg52kpkwvfwcy7g5r5c4shf-throttled-0.12/bin/.throttled.py-wrapped", line 1155, in main
Jul 07 12:40:32 apple throttled.py[203951]:     asyncio.run(run_dbus_loop(state))
Jul 07 12:40:32 apple throttled.py[203951]:     ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/asyncio/runners.py", line 195, in run
Jul 07 12:40:32 apple throttled.py[203951]:     return runner.run(main)
Jul 07 12:40:32 apple throttled.py[203951]:            ~~~~~~~~~~^^^^^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/asyncio/runners.py", line 118, in run
Jul 07 12:40:32 apple throttled.py[203951]:     return self._loop.run_until_complete(task)
Jul 07 12:40:32 apple throttled.py[203951]:            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/asyncio/base_events.py", line 725, in run_until_complete
Jul 07 12:40:32 apple throttled.py[203951]:     return future.result()
Jul 07 12:40:32 apple throttled.py[203951]:            ~~~~~~~~~~~~~^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/migg9ar07gg52kpkwvfwcy7g5r5c4shf-throttled-0.12/bin/.throttled.py-wrapped", line 453, in run_dbus_loop
Jul 07 12:40:32 apple throttled.py[203951]:     context = await setup_dbus_signal_handlers(config_or_state)
Jul 07 12:40:32 apple throttled.py[203951]:               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/migg9ar07gg52kpkwvfwcy7g5r5c4shf-throttled-0.12/bin/.throttled.py-wrapped", line 427, in setup_dbus_signal_handlers
Jul 07 12:40:32 apple throttled.py[203951]:     MessageBus, BusType = get_dbus_next()
Jul 07 12:40:32 apple throttled.py[203951]:                           ~~~~~~~~~~~~~^^
Jul 07 12:40:32 apple throttled.py[203951]:   File "/nix/store/migg9ar07gg52kpkwvfwcy7g5r5c4shf-throttled-0.12/bin/.throttled.py-wrapped", line 355, in get_dbus_next
Jul 07 12:40:32 apple throttled.py[203951]:     from dbus_next.aio import MessageBus
Jul 07 12:40:32 apple throttled.py[203951]: ModuleNotFoundError: No module named 'dbus_next'
Jul 07 12:40:32 apple systemd[1]: throttled.service: Main process exited, code=exited, status=1/FAILURE
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOwOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

No package maintainer; pinging people that touched the file between the last nixos-unstable branch update and the one before it

@SuperSandro2000 (https://github.com/NixOS/nixpkgs/pull/538768) @pbsds (https://github.com/NixOS/nixpkgs/pull/536023)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539365

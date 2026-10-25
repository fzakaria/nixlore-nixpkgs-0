From: "FknGoose" <FknGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/throttled: service fails to start
Date: Sun, 25 Oct 2026 22:49:42 +0000
Message-ID: <579007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579007
X-GitHub-Login: FknGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On a host where nothing else enables UPower,
`services.throttled.enable = true` produces a `throttled.service` that crash-loops forever.

### Steps to reproduce

1. On a host without a desktop environment, enable
   `services.throttled.enable = true;`
2. `nixos-rebuild switch`, then reboot
3. `systemctl status throttled.service` — the unit restarts every few seconds

### Expected behaviour

throttled starts.

### Screenshots

_No response_

### Relevant log output
```console
$ sudo journalctl -u throttled.service -b --no-pager | tail -40

Oct 25 20:48:12 nixos-x390 systemd[1]: throttled.service: Scheduled restart job, restart counter is at 6.
Oct 25 20:48:12 nixos-x390 systemd[1]: Started Stop Intel throttling.
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Loading config file.
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Detected CPU architecture: Intel CometLake-U
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Trying to unlock MSR allow_writes.
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Testing if undervolt is supported...
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Testing if IccMax is supported...
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Testing if HWP is supported...
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [I] Starting main loop.
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: [W] Unknown Intel PCI host bridge device 0x3e34; disabling only MMIO package power-limit writes.
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: Traceback (most recent call last):
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/37r8i1y40zg57rxihn7c8ak09fy8vkia-throttled-0.13/bin/.throttled.py-wrapped", line 1626, in <module>
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     main()
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     ~~~~^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/37r8i1y40zg57rxihn7c8ak09fy8vkia-throttled-0.13/bin/.throttled.py-wrapped", line 1615, in main
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     asyncio.run(run_dbus_loop(state))
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/asyncio/runners.py", line 205, in run
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     return runner.run(main)
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:            ~~~~~~~~~~^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/asyncio/runners.py", line 128, in run
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     return self._loop.run_until_complete(task)
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/asyncio/base_events.py", line 720, in run_until_complete
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     return future.result()
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:            ~~~~~~~~~~~~~^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/37r8i1y40zg57rxihn7c8ak09fy8vkia-throttled-0.13/bin/.throttled.py-wrapped", line 599, in run_dbus_loop
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     context = await setup_dbus_signal_handlers(config_or_state)
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/37r8i1y40zg57rxihn7c8ak09fy8vkia-throttled-0.13/bin/.throttled.py-wrapped", line 568, in setup_dbus_signal_handlers
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     upower_introspection = await bus.introspect(UPOWER_SERVICE, UPOWER_PATH)
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "/nix/store/s28xmsq0gj137a1psylx4skzq1clijv1-python3.14-dbus-fast-5.0.22/lib/python3.14/site-packages/dbus_fast/aio/message_bus.py", line 389, in introspect
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:     return await future
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:            ^^^^^^^^^^^^
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "src/dbus_fast/message_bus.py", line 292, in dbus_fast.message_bus.BaseMessageBus.introspect.reply_notify
Oct 25 20:48:13 nixos-x390 throttled.py[42021]:   File "src/dbus_fast/message_bus.py", line 784, in dbus_fast.message_bus.BaseMessageBus._check_method_return
Oct 25 20:48:13 nixos-x390 throttled.py[42021]: dbus_fast.errors.DBusError: The name is not activatable
Oct 25 20:48:13 nixos-x390 systemd[1]: throttled.service: Main process exited, code=exited, status=1/FAILURE
Oct 25 20:48:13 nixos-x390 systemd[1]: throttled.service: Failed with result 'exit-code'.

$ systemctl show throttled -p ActiveState -p SubState -p Result -p NRestarts \
  -p RestartUSec -p StartLimitIntervalUSec -p StartLimitBurst

ActiveState=activating
SubState=auto-restart
StartLimitIntervalUSec=10s
StartLimitBurst=5
RestartUSec=5s
Result=exit-code
NRestarts=2308
```
### Additional context

Upstream lists UPower as a runtime requirement (packaging/README.md):
"dbus-fast, a running system D-Bus, UPower, modprobe, and setpci".

Verified fix: services.upower.enable = true; — the unit reaches ActiveState=active
with NRestarts=0.

Disclosure: this report was drafted with an LLM-based AI tool, based on my own logs and manual verification of the fix.
I have reviewed and verified every claim above.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579007

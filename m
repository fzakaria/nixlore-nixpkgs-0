From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.dash
Date: Tue, 09 Sep 2025 18:07:06 +0000
Message-ID: <441542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441542
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

When building ```python3Packages.meshtastic``` ```python3Packages.dash``` is pulled in as dependency and failed with this error:
```
see below
```
adding ```psutil``` to ```nativeCheckInputs``` resolves the issue.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306861137

### Relevant log output
```console
error: builder for '/nix/store/6kyms0fg9vb4173g9wnn5qag68i9k3s0-python3.12-dash-3.2.0.drv' failed with exit code 2;
       last 25 log lines:
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > <frozen importlib._bootstrap>:1387: in _gcd_import
       >     ???
       > <frozen importlib._bootstrap>:1360: in _find_and_load
       >     ???
       > <frozen importlib._bootstrap>:1331: in _find_and_load_unlocked
       >     ???
       > <frozen importlib._bootstrap>:935: in _load_unlocked
       >     ???
       > /nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/assertion/rewrite.py:186: in exec_module
       >     exec(co, module.__dict__)
       > tests/background_callback/test_ctx_cookies.py:1: in <module>
       >     from tests.background_callback.utils import setup_background_callback_app
       > tests/background_callback/utils.py:9: in <module>
       >     import psutil
       > E   ModuleNotFoundError: No module named 'psutil'
       > =============================== warnings summary ===============================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/foo/.config/nix/nix.conf:/nix/store/5lzy99xz8499rqkswhq3y60jfdm5nxr0-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/nix/store/5lzy99xz8499rqkswhq3y60jfdm5nxr0-cinnamon-settings-daemon-6.4.3/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/foo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/foo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/foo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0drg3blhc081jn8cl8dc1zjvd2r2285h-lix-2.93.3/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

### Notify maintainers

@antoinerg
@TomaSajt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441542

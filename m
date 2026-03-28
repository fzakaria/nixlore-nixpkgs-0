From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.13-numpy: cannot import on `x86-64` (non `x86-64-v2`)
Date: Sat, 28 Mar 2026 00:46:09 +0000
Message-ID: <504266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504266
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

RuntimeError: NumPy was built with baseline optimizations:
(X86_V2) but your machine doesn't support:
(X86_V2).

### Steps to reproduce
```nix
(pkgs.python3.withPackages (python-pkgs: [
  python-pkgs.numpy
]))
```
```bash
$ python
Python 3.13.12 (main, Feb  3 2026, 17:53:27) [GCC 15.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import numpy
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import numpy
  File "/nix/store/h0kj0xlq97li9d832mj2sszksf205ccn-python3-3.13.12-env/lib/python3.13/site-packages/numpy/__init__.py", line 112, in <module>
    from numpy.__config__ import show_config
  File "/nix/store/h0kj0xlq97li9d832mj2sszksf205ccn-python3-3.13.12-env/lib/python3.13/site-packages/numpy/__config__.py", line 4, in <module>
    from numpy._core._multiarray_umath import (
    ...<3 lines>...
    )
  File "/nix/store/h0kj0xlq97li9d832mj2sszksf205ccn-python3-3.13.12-env/lib/python3.13/site-packages/numpy/_core/__init__.py", line 24, in <module>
    from . import multiarray
  File "/nix/store/h0kj0xlq97li9d832mj2sszksf205ccn-python3-3.13.12-env/lib/python3.13/site-packages/numpy/_core/multiarray.py", line 11, in <module>
    from . import _multiarray_umath, overrides
RuntimeError: NumPy was built with baseline optimizations: 
(X86_V2) but your machine doesn't support:
(X86_V2).
>>> 
```
### Expected behaviour
```
>>> import numpy
>>> 
```
### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

numpy 2.3.4 (present stable) works

### System metadata

fetching path input 'path:/nix/store/03d4shy8nbqgsrq7q3amqgc461lvds92-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260324.1073dad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merikei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merikei/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/merikei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merikei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merikei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/28ixcpvd5m011j5zi3zwz2n2lslb27hb-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/awp14xgxmvppj6yycj42zswalq2aazfa-lix-2.93.3/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/03d4shy8nbqgsrq7q3amqgc461lvds92-source`

### Notify maintainers

@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504266

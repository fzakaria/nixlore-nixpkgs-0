From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pynitrokey
Date: Fri, 29 Aug 2025 14:56:11 +0000
Message-ID: <438287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438287
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `pynitrokey` from unstable:
```console
nix-shell -p '(import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-unstable.tar.gz"; }) {}).pynitrokey'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306109848

### Relevant log output
```python
Successfully installed pynitrokey-0.10.0-py3-none-any.whl
Traceback (most recent call last):
Traceback (most recent call last):
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/bin/nitropy", line 5, in <module>
    from pynitrokey.cli import main
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py", line 18, in <module>
    from pynitrokey.cli.nethsm import nethsm
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py", line 30, in <module>
    def make_enum_type(enum_cls: EnumMeta) -> click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/bin/nitropy", line 5, in <module>
    from pynitrokey.cli import main
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py", line 18, in <module>
    from pynitrokey.cli.nethsm import nethsm
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py", line 30, in <module>
    def make_enum_type(enum_cls: EnumMeta) -> click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type 'Choice' is not subscriptable
TypeError: type 'Choice' is not subscriptable
Traceback (most recent call last):
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/bin/nitropy", line 5, in <module>
    from pynitrokey.cli import main
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py", line 18, in <module>
    from pynitrokey.cli.nethsm import nethsm
  File "/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py", line 30, in <module>
    def make_enum_type(enum_cls: EnumMeta) -> click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type 'Choice' is not subscriptable
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/jkc4na36ld3ql2p8br6xy7aqlcxmpjiq-python3.13-pynitrokey-0.10.0/share/bash-completion/completions/nitropy.bash' does not exist or has zero size
error: builder for '/nix/store/dv924023fvc595vpgf3i62i2vl6zphsi-python3.13-pynitrokey-0.10.0.drv' failed with exit code 1
```
### Additional context

Was updated 0.9.3 → 0.10.0 in #431304, which presumably introduced the failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.05 (Warbler), 25.05.808519.9cb344e96d5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/multisn8/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/multisn8/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/multisn8/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/multisn8/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/y4bqsq5qzmhif30yy3vxhrbvfnq2x164-lix-2.91.3/share`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

- @frogamic
- @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438287

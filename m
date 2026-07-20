From: "andrewmoise" <andrewmoise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.14-shaperglot-0.6.4
Date: Mon, 20 Jul 2026 19:47:44 +0000
Message-ID: <543959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543959
X-GitHub-Login: andrewmoise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I just did a rebuild, and what I got was this:
```
error: Cannot build '/nix/store/pdqb30f2slhl691jw3j2y2p73365xylm-python3.14-shaperglot-0.6.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cq6ki3x9gav80ybqh6xi8x434yv53iyi-python3.14-shaperglot-0.6.4
         /nix/store/mj102859523qj32wkml20zgymlbc3sgw-python3.14-shaperglot-0.6.4-dist
       Last 25 log lines:
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: shaperglot
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
       >   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
       >   File "/nix/store/cq6ki3x9gav80ybqh6xi8x434yv53iyi-python3.14-shaperglot-0.6.4/lib/python3.14/site-packages/shaperglot/__init__.py", line 1, in <module>
       >     from pkg_resources import DistributionNotFound, get_distribution
       > ModuleNotFoundError: No module named 'pkg_resources'
       For full logs, run:
         nix log /nix/store/pdqb30f2slhl691jw3j2y2p73365xylm-python3.14-shaperglot-0.6.4.drv
error: Cannot build '/nix/store/4fsq0k5yasa2wlfif81kw2h287f56a24-python3.14-fontbakery-1.1.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a4hr8lfkcys5vnyslxf8rpp18vxyv31q-python3.14-fontbakery-1.1.0
         /nix/store/fy690jfvpgkbbmx05966n38m2xhqjvls-python3.14-fontbakery-1.1.0-dist
error: Cannot build '/nix/store/vq61nla7mljhygczbgs3glpv0zn0liq8-fira-code-custom-custom.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pwj25d9drj816q8vfmbpd46x2dk5056q-fira-code-custom-custom
error: Cannot build '/nix/store/bg1j4da44kwbrnbdm1zjig0fhhkdyqfv-fc-00-nixos-cache.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yjq9v4g8fva342v6mk2jh4sqvk1nb3m6-fc-00-nixos-cache.conf
error: Cannot build '/nix/store/dx5x5hvlzvd744zvyk9fkcw92njyaxxr-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4kvpjaqi6lmpqqdwimz6nh40sr4ni5ai-system-path
error: Cannot build '/nix/store/as16bksn9i3lyh4677awdbmyhglrvd7l-nixos-system-kitchen-26.11.20260719.241313f.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jnipyhx21g25agj6l82kmw3fz7s4c7vw-nixos-system-kitchen-26.11.20260719.241313f
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."unstable".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336829848/nixlog/3

### Relevant log output
```console
Check whether the following modules can be imported: shaperglot
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/cq6ki3x9gav80ybqh6xi8x434yv53iyi-python3.14-shaperglot-0.6.4/lib/python3.14/site-packages/shaperglot/__init__.py", line 1, in <module>
    from pkg_resources import DistributionNotFound, get_distribution
ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@danc86

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543959

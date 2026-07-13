From: "todork" <todork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kikit: fails to install
Date: Mon, 13 Jul 2026 03:24:38 +0000
Message-ID: <541300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541300
X-GitHub-Login: todork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

kikit package fails to install with log:
```
error: Cannot build '/nix/store/6ia0rp44a2wz30ppga4i73krcxl5z59i-kikit-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r6lrzifm2lg6wqwn9baa60v732fg7pnj-kikit-1.8.0
         /nix/store/ymxzwfns4m2496q004bnm1jzxaq6kjrv-kikit-1.8.0-dist

```
### Steps to reproduce

nix-shell -p kikit

### Expected behaviour

kikit to be installed

### Screenshots

_No response_

### Relevant log output
```console
Check whether the following modules can be imported: solid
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
  File "/nix/store/cr00k4gbj2fibzxm7wqd6hzd6h36p5iy-python3.14-solidpython-1.1.3/lib/python3.14/site-packages/solid/__init__.py", line 4, in <module>
    from .solidpython import scad_render, scad_render_to_file
  File "/nix/store/cr00k4gbj2fibzxm7wqd6hzd6h36p5iy-python3.14-solidpython-1.1.3/lib/python3.14/site-packages/solid/solidpython.py", line 26, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
error: Cannot build '/nix/store/24csy79j7xaa58jfcq903xbr2h5rdg0c-python3.14-solidpython-1.1.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cr00k4gbj2fibzxm7wqd6hzd6h36p5iy-python3.14-solidpython-1.1.3
         /nix/store/pscb1889fphnyvhmp7z8jw7qbgw1xhmc-python3.14-solidpython-1.1.3-dist
       Last 25 log lines:
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: solid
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
       >   File "/nix/store/cr00k4gbj2fibzxm7wqd6hzd6h36p5iy-python3.14-solidpython-1.1.3/lib/python3.14/site-packages/solid/__init__.py", line 4, in <module>
       >     from .solidpython import scad_render, scad_render_to_file
       >   File "/nix/store/cr00k4gbj2fibzxm7wqd6hzd6h36p5iy-python3.14-solidpython-1.1.3/lib/python3.14/site-packages/solid/solidpython.py", line 26, in <module>
       >     import pkg_resources
       > ModuleNotFoundError: No module named 'pkg_resources'
       For full logs, run:
         nix log /nix/store/24csy79j7xaa58jfcq903xbr2h5rdg0c-python3.14-solidpython-1.1.3.drv
error: Cannot build '/nix/store/6ia0rp44a2wz30ppga4i73krcxl5z59i-kikit-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r6lrzifm2lg6wqwn9baa60v732fg7pnj-kikit-1.8.0
         /nix/store/ymxzwfns4m2496q004bnm1jzxaq6kjrv-kikit-1.8.0-dist
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre1032869.e7a3ca8092b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2r4ziwpljbys2ixaxla6hgay6vxznb9k-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541300

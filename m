From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python pysdl3: import attempts to write to nix store and the import is very slow
Date: Wed, 03 Jun 2026 14:13:46 +0000
Message-ID: <527580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527580
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pysdl3` attempts to generate docs in the read-only nix store when imported and fails. This emits an error when loading and, although this doesn't stop execution, it seems to account for a significantly longer load time than using `pysdl3` from a `venv`, or the previous version in nixpkgs.

This seems to affect `pysdl3 0.9.11b1` specifically. It does not seem to happen as bad with `0.9.11b0`

### Steps to reproduce

If you are updated to 0.9.11b1, you could run the following:
```
nix-shell -p python313 python313Packages.pysdl3
python -m timeit -n 1 -r 1 'import sdl3'
```
Output:
This delay may have been caused by the doc generation and version checks, which should have been disabled.
```
Error: Failed to write docs: [Errno 30] Read-only file system: '/nix/store/pcyqqcqwj8j7q0jxjra9wy52fjx34rxf-python3.13-pysdl3-0.9.11b1/lib/python3.13/site-packages/sdl3/__doc__.py'.
1 loop, best of 1: 2.99 sec per loop
```
---
### Compared to 0.9.11b0:
```
nix-shell -p python313 python313Packages.pysdl3
python -m timeit -n 1 -r 1 'import sdl3'
```
Output:
This delay may have been caused by the version check, which should have been disabled.
```
Warning: You are using an older version of PySDL3 (current: 0.9.11b0, latest: 0.9.11b1).
1 loop, best of 1: 1.11 sec per loop
```
---
### Compared to 0.9.11b1 in a venv:
Using a nix shell file:
```nix
# shell.nix
{ pkgs ? import <nixpkgs> { } }:
(pkgs.buildFHSEnv {
  name = "python-env";
  targetPkgs = pkgs: (with pkgs; [
    python313
    freetype
  ]);
  runScript = pkgs.writeScript "init.sh" ''
    python -m venv venv
    source venv/bin/activate
    pip install pysdl3
    exec bash
  '';
}).env
```
```
nix-shell
python -m timeit -n 1 -r 1 'import sdl3'
```
Output:
```
1 loop, best of 1: 408 msec per loop
```
### Expected behaviour

Import shouldn't emit any error or warning, and it shouldn't cause a significant delay to finish importing.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-zen1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`
```
### Notify maintainers

@jansol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527580

From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: optimum: wrong dependency for extra "onnxruntime"
Date: Sat, 21 Mar 2026 11:58:51 +0000
Message-ID: <501920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501920
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The optional dependencies for the [onnxruntime extra](https://github.com/NixOS/nixpkgs/blob/fea3b367d61c1a6592bc47c72f40a9f3e6a53e96/pkgs/development/python-modules/optimum/default.nix#L54-L59) don't point to the correct dependencies anymore.

As explained in the [optimum docs](https://github.com/huggingface/optimum?tab=readme-ov-file#onnx--onnx-runtime) there is now a separate package/repo for the onnxruntime exports: [optimum-onnx](https://github.com/huggingface/optimum-onnx/tree/main).
This repo is already used in the [setup.py](https://github.com/huggingface/optimum/blob/ee8a38018179bea0e1f986fd29acfb2549691532/setup.py#L45-L65) of the current version of optimum on nixpkgs (v2.0.0).

I do not understand why the build process does not complain about a missing module, but when running a project with:
```
from optimum.onnxruntime import <anything>
```
It will fail with:
```
ModuleNotFoundError: No module named 'optimum.onnxruntime'
```
The optimum-onnx package is not on nixpkgs, but it is on [pypi](https://pypi.org/project/optimum-onnx/).

### Steps to reproduce

shell.nix
```nix
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    packages = [
      (pkgs.python3.withPackages (
        python-pkgs:
          [
            python-pkgs.optimum
          ]
          ++ python-pkgs.optimum.optional-dependencies.onnxruntime
      ))
    ];
  }
```
commands
```sh
$  nix-shell shell.nix
this derivation will be built:
  /nix/store/xixs1ii910y9z0ax9aq3pvs5yz9ab81a-python3-3.13.12-env.drv
building '/nix/store/xixs1ii910y9z0ax9aq3pvs5yz9ab81a-python3-3.13.12-env.drv'...
created 535 symlinks in user environment

$  python
Python 3.13.12 (main, Feb  3 2026, 17:53:27) [GCC 15.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from optimum.onnxruntime import ORTModelForVision2Seq
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    from optimum.onnxruntime import ORTModelForVision2Seq
ModuleNotFoundError: No module named 'optimum.onnxruntime'
>>>
```
### Expected behaviour

Importing optimum.onnxruntime should work

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69-hardened1, NixOS, 26.05 (Yarara), 26.05.20260313.c06b4ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/2dq7fygjqxv4k5173kr1b6vimi38jjsb-source`

### Notify maintainers

@natsukium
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
GitHub: https://github.com/NixOS/nixpkgs/issues/501920

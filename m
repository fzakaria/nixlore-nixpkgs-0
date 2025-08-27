From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpio-utils: Build failure
Date: Wed, 27 Aug 2025 05:47:19 +0000
Message-ID: <437404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437404
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am unable to build the `gpio-utils` package since commit f71277d66db862f2cef133e9d63cb858f38d0a0c

Entering the preserved build directory (`nix-build -K`), and running `make` with the above build flags reproduces the same error. Removing the `--eval=undefine` flag however seems to fix the issue. As such, this is likely related to #423933 - the build  works prior to this PR being merged. Any commits after this, including prior to and after the `gpio-utils` package being migrated to by-name in #435514 - produce an error related to empty variables from `make`.

### Steps to reproduce

1. Checkout revision `f71277d66db862f2cef133e9d63cb858f38d0a0c`.
2. Build the `pkgs/os-specific/linux/kernel/gpio-utils.nix` package (has since been moved to by-name in #435514, and can also be reproduced on the by-name version). I used `nix-build -E "let nixpkgs = import ../../../.. {}; in nixpkgs.callPackage ./gpio-utils.nix {}"` from the kernel directory.
3. Observe the build error
4. `get checkout HEAD^1` to go back one commit in history
5. Rerun the build
6. Observe build success

This can also be observed currently (at least for me) by trying to install a NixOS system from current nixpkgs master with a system configuration depending on `gpio-utils`.

### Expected behaviour

`gpio-utils` should build without errors

### Screenshots

N/A

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p7bjcwb39ixlzdcz8vq33ng11irix2il-linux-6.12.42.tar.xz
source root is linux-6.12.42
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1755252854 of file "linux-6.12.42/virt/lib/irqbypass.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash O=\$\(buildRoot\) --eval=undefine modules ARCH=x86_64 CROSS_COMPILE=
make: *** empty variable name.  Stop.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250813.3385ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/cfzjjbkm6p6whq10ha83dqv6j0ipp8fn-source`
```

### Notify maintainers


@kwohlfahrt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437404

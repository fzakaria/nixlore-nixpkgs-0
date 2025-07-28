From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo: wrong rustc binary with pkgsCross.riscv64.cargo
Date: Mon, 28 Jul 2025 12:23:19 +0000
Message-ID: <429071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429071
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

cargo fails to call rustc on riscv device (exec format error)

### Steps to reproduce
```bash
nix profile add github:NickCao/nixpkgs/riscv#pkgsCross.riscv64.cargo --option system x86_64-linux
cargo init
cargo rustc
```
### Expected behaviour

It should executes properly

### Screenshots

https://github.com/user-attachments/assets/6a55646b-9832-483b-ac87-621c969ca39b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
root@revyos-lpi4a:~# nix-shell -p nix-info --run "nix-info -m"
this derivation will be built:
  /nix/store/lyfiidsnlwc37sn4pbd0xk118al1xgzq-nix-info.drv
building '/nix/store/lyfiidsnlwc37sn4pbd0xk118al1xgzq-nix-info.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/j4lk1cij380x7qn4phv82pz6acn2i12r-info.sh
source root is nix-info
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/5jpnbcybi708463a4sivgb0ncl508b14-nix-info
checking for references to /build/ in /nix/store/5jpnbcybi708463a4sivgb0ncl508b14-nix-info...
patching script interpreter paths in /nix/store/5jpnbcybi708463a4sivgb0ncl508b14-nix-info
/nix/store/5jpnbcybi708463a4sivgb0ncl508b14-nix-info/bin/nix-info: interpreter directive changed from "#!/bin/bash" to "/nix/store/y90sw8y6z2rl3dlifql5279r0bqd3mg3-bash-interactive-5.2p37/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/5jpnbcybi708463a4sivgb0ncl508b14-nix-info/bin
 - system: `"riscv64-linux"`
 - host os: `Linux 6.6.92-th1520, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.1`
 - channels(root): `"hydro, nixpkgs"`
 - nixpkgs: `/nix/store/jf0pp4d5xskzih4450wbc2nrf93sybgy-nixpkgs/nixpkgs`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429071

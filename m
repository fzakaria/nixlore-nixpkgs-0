From: "adrianopol" <adrianopol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-full: binary built w/o libsodium (E474: Invalid argument: cm=xchacha20v2)
Date: Tue, 01 Dec 2026 12:59:03 +0000
Message-ID: <596096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596096
X-GitHub-Login: adrianopol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

`vim-full` builds without libsodium (`-sodium`) even though full.nix enables it by default (`sodiumSupport = true`, `libsodium` in `buildInputs`, `features = "huge"`).

Root cause is upstream: Vim's `configure.ac` libsodium probe calls `printf()` without including `<stdio.h>`. On compilers that treat implicit function declarations as errors (modern GCC/Clang default), the probe fails to link, so configure silently falls back to no-sodium:
```
checking --enable-libsodium argument... yes
checking for libsodium... no; try installing libsodium-dev
```
This happens even with `libsodium` present and `pkg-config` wired correctly, and even when manually forcing `--enable-libsodium` via `overrideAttrs` -- the flag is accepted, but the probe itself can't compile.

Secondary nixpkgs nit: `full.nix` passes `--enable-sodium`, which isn't a real Vim option (the real one is `--enable-libsodium`/`--disable-libsodium`). Harmless here since the "huge"-features default already runs the (broken) probe regardless.

Impact: files encrypted with `cm=xchacha20`/`xchacha20v2` can no longer be opened (`E1193`), and `set cm=xchacha20v2` itself fails (`E474`) since those values require `+sodium`.

### Steps to reproduce

1. `nix build --impure --expr 'with import <nixpkgs> {}; vim-full'`
2. `result/bin/vim --version | grep -o '[+-]sodium'` -> `-sodium`
3. `nix log <drv> 2>&1 | grep 'for libsodium'` -> confirms the probe failure above
4. Workaround that fixes it (suppressing the implicit-declaration error for the probe):
   ```
   (vim-full.override {}).overrideAttrs (old: {
     env = (old.env or {}) // {
       NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=implicit-function-declaration";
     };
   })
   ```
   -> `checking for libsodium... yes`, `vim --version` -> `+sodium`.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { nixpkgs, ... }:
    let pkgs = import nixpkgs { system = "x86_64-linux"; };
    in { packages.x86_64-linux.default = pkgs.vim-full; };
}

nix build .#default
./result/bin/vim --version | grep -o '[+-]sodium'   # expect +sodium, get -sodium
```
Plain shell:
```
$ nix build -L --impure --no-substitute --expr 'with import <nixpkgs> {}; (vim-full)' 2>&1 | grep -i 'for libsodium'
vim-full> checking for libsodium... no; try installing libsodium-dev

$ nix build -L --impure --no-substitute --expr 'with import <nixpkgs> {}; (vim-full).overrideAttrs (o: { env = (o.env or {}) // { NIX_CFLAGS_COMPILE = (o.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=implicit-function-declaration"; }; })' 2>&1 | grep -i 'for libsodium'
vim-full> checking for libsodium... yes
```
### Expected behaviour

`vim-full` builds with `+sodium` by default, as it did on 26.05.

### Screenshots

_No response_

### Relevant log output
```console
checking --enable-libsodium argument... yes
checking for libsodium... no; try installing libsodium-dev
```
### Additional context

- Real fix belongs to Vim's upstream: `src/configure.ac`: `#include <stdio.h>` should be added to the libsodium `AC_LINK_IFELSE` test program (or `printf` call should be dropped).

- Secondary, independent nit in nixpkgs: full.nix passes `--enable-sodium`, which is not a Vim configure option; the real option is `--enable-libsodium` / `--disable-libsodium`. It happens to be harmless today only because the "maybe" -> "yes" default already triggers the (broken) probe regardless of the flag’s name.

Workaround until then: override `vim-full` with `NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration"`, or use `nixpkgs/nixos-26.05#vim-full`.

Relates to #567567 .

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.11 (Zokor), 26.11beta598.8ffbc60b79e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager-26.11.tar.gz, nixos-26.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/ngjlcrq03q9rfdgxvczlm4lg68f57c19-nixos-26.11/nixos`
```
### Notify maintainers

@equirosa , @philiptaron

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596096

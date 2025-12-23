From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup: updating system rustup causes toolchains in ~./.rustup/toolschain to point to the old rustup
Date: Tue, 23 Dec 2025 20:21:58 +0000
Message-ID: <473661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The bug happens because rustup installs the toolchains inside the home, and some of the files in the toolchain (for example `~/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld`) point to the rustup instance inside the nix store, (`/nix/store/xxxxxxx-rustup-xxxx/`). this path may go missing in case of garbage collection.

### Steps to reproduce

I don't have a working reproducible example but i can tell the steps in which this happened

OS: NixOS 25.11
1. Install rustup while having nixpkgs pinned to 25.05.
2. invoke `rustup default nightly` to install the nightly toolchain (this is what i used)
3. Update rustup with nixpkgs pinned to 25.11
4. Eventually, after some nixos generations, remove the rustup derivation that was installed in step 1
5. Try running `cargo build` on any rust project that depends on other crates

### Expected behaviour

Rustup toolchains in the home should remain coherent to the system's rustup instance

### Screenshots

_No response_

### Relevant log output

```console
sniper@t480  ~/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/lib/rustlib  cat x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld 
   1 #!/usr/bin/env bash
   2 set -eu -o pipefail +o posix
   3 shopt -s nullglob
   4 export PROG="/home/sniper/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld-unwrapped/ld.lld"
   5 "/nix/store/ka4jb1dby54qnd2rv7r4h5r7yl5dyrar-rustup-1.28.2/nix-support/ld-wrapper.sh" $@
```

### Additional context

Possibly related issue(s): https://github.com/NixOS/nixpkgs/issues/220717

Possible solutions i found are:
- Delete the old toolchain and reinstalling it

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`

My system is flake-based, so the channels(root) is old but the nixos system is built upon nixpkgs 25.11, as that is what my /etc/nixos/flake.nix contains

### Notify maintainers

@Mic92 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473661

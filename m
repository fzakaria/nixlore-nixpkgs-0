From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup: installed/patched binaries do not run on musl host
Date: Fri, 11 Dec 2026 03:47:01 +0000
Message-ID: <600611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600611
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211034701.kzAP4GyVCs8Mwi1Ez4STyxiPfXf9wk52QAgrbV-5pBA@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

On a musl host, the binaries installed by nixpkgs-patched rustup do not run because they end up trying to load a linker script "libc.so" instead of the actual-elf `libc.so.6`:

```
~❯ rustup --version
rustup 1.29.3 (1980-01-01)
info: This is the version for the rustup toolchain manager, not the rustc compiler.
info: the currently active `rustc` version is `(error reading rustc version)`

~❯ ldd /home/val/.rustup/toolchains/nightly-aarch64-unknown-linux-musl/bin/rustc
        /home/val/.rustup/toolchains/nightly-aarch64-unknown-linux-musl/lib/rustlib/nix-support/ld.so (0xff92cbff0000)
        librustc_driver-2556e8f3ccb6b163.so => /home/val/.rustup/toolchains/nightly-aarch64-unknown-linux-musl/bin/../lib/librustc_driver-2556e8f3ccb6b163.so (0xff92be9a0000)
        libc.so => /home/val/.rustup/toolchains/nightly-aarch64-unknown-linux-musl/lib/rustlib/nix-support/ld.so (0xff92cbff0000)
        libgcc_s.so.1 => /lib/libgcc_s.so.1 (0xff92be96f000)

# libgcc_s.so.1 from host system, that's not good

~❯ rustc
/home/val/.rustup/toolchains/nightly-aarch64-unknown-linux-musl/bin/rustc: error while loading shared libraries: /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/libc.so: invalid ELF header

~❯ head /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/libc.so
/* GNU ld script
   Use the shared library, but some functions are only in
   the static library, so try that secondarily.  */
OUTPUT_FORMAT(elf64-littleaarch64)
GROUP ( /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/libc.so.6 /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/libc_nonshared.a  AS_NEEDED ( /nix/store/kv7zvami754wva4ddszyy5p5dnzxa9jd-glibc-2.44-57/lib/ld-linux-aarch64.so.1 ) )
```

### Steps to reproduce

Run rustup from nixpkgs on a musl host, install toolchain with it, try to run any of its binaries

### Minimal reproducer

```nix

```

### Expected behaviour

It should work (duh)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 7.4.0-rc5-next-20261204-uwu+, Nura, edge, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-linux
Additional system types: x86_64-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/val/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9c8hla9zjx36r3j8dxrcm6acajhldi2c-lix-2.96.0/share`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600611

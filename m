From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup: should generate same `gcc-ld/ld.lld`
Date: Wed, 29 Apr 2026 09:59:01 +0000
Message-ID: <514695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514695
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

## actual

`gcc-ld/ld.lld` are different

when `export RUSTUP_HOME='/AAA'`, generate different `gcc-ld/ld.lld`

when `export RUSTUP_HOME='/BBB'`, generate different `gcc-ld/ld.lld`

## expected

`gcc-ld/ld.lld` are same

### Steps to reproduce

## actual

`gcc-ld/ld.lld` are different


when `export RUSTUP_HOME='/AAA'`, generate different `gcc-ld/ld.lld`

```sh
...
export PROG="/AAA/toolchains/XXX-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld-unwrapped/ld.lld"
...
```

when `export RUSTUP_HOME='/BBB'`, generate different `gcc-ld/ld.lld`

```sh
...
export PROG="/BBB/toolchains/XXX-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld-unwrapped/ld.lld"
...
```


### Expected behaviour

## expected

`gcc-ld/ld.lld` are same

when `export RUSTUP_HOME='/AAA'`, generate same `gcc-ld/ld.lld`

when `export RUSTUP_HOME='/BBB'`, generate same `gcc-ld/ld.lld`

```sh
...
PROG="$(${pkgs.coreutils}/bin/realpath "${BASH_SOURCE[0]}")"
export PROG
...
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

## related

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch#L41

https://www.shellcheck.net/wiki/SC2155

https://github.com/NixOS/nixpkgs/issues/473661

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a5g6nsf2iv7djiz5k9sv3wx7430vpnil-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/514695

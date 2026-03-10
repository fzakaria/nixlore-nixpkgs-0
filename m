From: "SZanko" <SZanko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-init: crash when try to package zaproxy
Date: Tue, 10 Mar 2026 11:07:10 +0000
Message-ID: <498513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498513
X-GitHub-Login: SZanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to run the nix-init via nixos and not via the nix-community flake the program crashes

### Steps to reproduce
```bash
RUST_BACKTRACE=full nix-init pkgs/zaproxy
Enter url
❯ https://github.com/zaproxy/zaproxy.git

thread 'main' (43486) panicked at library/core/src/slice/sort/shared/smallsort.rs:860:5:
user-provided comparison function does not correctly implement a total order
stack backtrace:
   0:     0x5626d52c52dc - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h7204adf1c6fdef2b
   1:     0x5626d4dc472f - core::fmt::write::h3d00f283bc304fde
   2:     0x5626d52aa22b - std::io::Write::write_fmt::h5db6a9a78fd129c0
   3:     0x5626d52d0526 - std::panicking::panic_with_hook::h9ea074a53b4fce1f
   4:     0x5626d52c5785 - std::panicking::panic_handler::{{closure}}::hf295b94ad9f5b1fe
   5:     0x5626d52c5719 - std::sys::backtrace::__rust_end_short_backtrace::h16141967bfc5ce64
   6:     0x5626d52cca5c - __rustc[efec867641465232]::rust_begin_unwind
   7:     0x5626d47d8def - core::panicking::panic_fmt::h481d4ab272fd0b5b
   8:     0x5626d47d92fa - core::slice::sort::shared::smallsort::panic_on_ord_violation::h7bb478be2dd2d509
   9:     0x5626d487a14c - core::slice::sort::shared::smallsort::small_sort_general::hce7fc938b61cfee1
  10:     0x5626d487da16 - core::slice::sort::unstable::quicksort::quicksort::h66db0d88b9224471
  11:     0x5626d48afac0 - <nix_init::fetcher::FetcherDispatch as nix_init::fetcher::Fetcher>::get_package_info::{{closure}}::hb5dbae820d23248a
  12:     0x5626d48da380 - nix_init::run::{{closure}}::h650b8d74c3afd217
  13:     0x5626d490175f - nix_init::main::h211e8d225a7d7bd5
  14:     0x5626d4854066 - std::sys::backtrace::__rust_begin_short_backtrace::h8236c7e4265d42cf
  15:     0x5626d4946395 - main
  16:     0x7f340f42b285 - __libc_start_call_main
  17:     0x7f340f42b338 - __libc_start_main_alias_2
  18:     0x5626d4817f45 - _start
  19:                0x0 - <unknown>
zsh: abort (core dumped)  RUST_BACKTRACE=full nix-init pkgs/zaproxy

nix-init --version
nix-init 0.3.3
```
However if the program is run via the nix-community/nix-init flake it works without any problem
```bash
nix run github:nix-community/nix-init -- pkgs/zaproxy
Enter url
❯ https://github.com/zaproxy/zaproxy.git
Enter tag or revision (defaults to v2.17.0)
❯ v2.17.0
Enter version
❯ 2.17.0
Enter pname
❯ zaproxy
How should this package be built?
❯ stdenv.mkDerivation
```
### Expected behaviour

program shouldn't crash

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260304.fabb8c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/qf3zncvvp5qzqybjashyy4nf73rh8nnz-nixpkgs/nixpkgs`

however I run nix-init on nixpkgs-unstable in a flake
[Flake](https://github.com/SZanko/nur-packages)

### Notify maintainers

@eclairevoyant
@figsoda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498513

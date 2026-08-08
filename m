From: "aquanjsw" <aquanjsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `rust-jemalloc-sys`: fix soname conflict with system-wide `jemalloc`
Date: Sat, 08 Aug 2026 15:29:58 +0000
Message-ID: <550516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550516
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Depends on #551961~

### Motivation

Currently, when enabling `environment.memoryAllocator.provider = "jemalloc"` in NixOS, running any Rust application built with `rust-jemalloc-sys` (like `ruff`, `yazi`, etc.) fails immediately with errors like:
```
ruff: symbol lookup error: ruff: undefined symbol: _rjem_malloc
```
This happens because `rust-jemalloc-sys` outputs `libjemalloc.so.2` (with prefix `_rjem_` configured) but keeps the standard soname. When NixOS preloads the standard `libjemalloc.so.2` via `/etc/ld.so.preload`, the dynamic linker skips loading the custom `_rjem_` version because of the matching soname, leading to unresolved symbols.

This PR changes `rust-jemalloc-sys` to use the static PIC library (`libjemalloc_pic.a`) instead of the shared library to isolate Rust apps from the system environment.

### Test Case

I've tested this change locally via an overlay in my NixOS configuration:
```nix
rust-jemalloc-sys = prev.rust-jemalloc-sys.overrideAttrs (prevAttrs: {
  setupHook = pkgs.writeText "setup-hook.sh" ''
    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc_pic.a"
  '';
});
```
`ruff` and `yazi` then became normal.

fix #550450

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550516
base-commit: d6b3e6987de7a651ae6627b4134a06cc7bf22c54

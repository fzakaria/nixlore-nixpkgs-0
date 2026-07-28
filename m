From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] advcpmv: init at 0.9-9.11
Date: Tue, 28 Jul 2026 16:49:46 +0000
Message-ID: <546751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546751
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `advcpmv`, GNU `cp`/`mv` with an added progress bar, exposed as `cpg` and `mvg`.

The package builds coreutils with `singleBinary = false` and applies the upstream advcpmv patch (`advcpmv-0.9-9.11.patch`), then wraps the patched `cp`/`mv` as `cpg`/`mvg` with `--progress-bar` always enabled. The other coreutils binaries are dropped so it coexists with the system coreutils.

The `0.9-9.11` patch (for coreutils 9.11) was authored by me and merged upstream into [jarun/advcpmv](https://github.com/jarun/advcpmv); the derivation pins that upstream patch by commit.

Also adds myself (`seanybaggins`) to the maintainer list as maintainer of this package.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546751
base-commit: f4799d049e9489f33c9dea37e771eaf5a4eac5e9

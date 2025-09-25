From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zuban: 0.0.23 -> 0.1.1
Date: Thu, 25 Sep 2025 11:25:36 +0000
Message-ID: <446009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446009
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zuban, a mypy-compatible linter & LSP written in Rust.

We need to get the submodules to get the specific `typeshed` commit used for zuban, and copy it in the final package.
(Zuban will try to find it based on its own binary path)

Previous description, or failing package
WIP because when I play with zuban I almost always get a crash like:
```
thread 'main' panicked at crates/zuban_python/src/sys_path.rs:301:13:
The Python environment lib folder "/nix/store/qyk15qaybm41ngrc3xra1sik1496lcin-zuban-0.0.24/lib" should be readable (No such file or directory (os error 2)).
                    You might want to set ZUBAN_TYPESHED.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
The `/nix/store/qyk15qaybm41ngrc3xra1sik1496lcin-zuban-0.0.24/` only has `bin/`, there is no `lib/` there.

Panic's source: https://github.com/zubanls/zuban/blob/ee7cf0d4b73a9260cbe650324ce67349728e266a/crates/zuban_python/src/sys_path.rs#L302

I'm wondering if it ever worked 🤔

@mcjocobe (as maintainer)
Do you use a Nix-built `zuban` on your projects?

I don't have time to look into it at the moment, but I'll try to fix it

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446009
base-commit: 3d6695b9e8b58ee7d3330a39e89124449d609b1c

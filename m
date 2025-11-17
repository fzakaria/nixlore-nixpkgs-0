From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magika-cli: init at 1.0.1
Date: Mon, 17 Nov 2025 19:29:34 +0000
Message-ID: <462668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462668
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/issues/289843

Introduce magika-cli.

This is the CLI for the [Magika](https://github.com/google/magika) project. The Python version of Magika is [already in](https://github.com/NixOS/nixpkgs/pull/291462) Nixpkgs.

It is useful for text files when the `file` or `xdg-mime` command can't correctly detect the language.

For example, a rust file saved with a wrong extension like `.md`.
```rust
fn main() {
    println!("This is a code example");
}
```
```console
> nix run nixpkgs/nixos-25.05#file -- pkgs/by-name/ma/magika-cli/test.md
pkgs/by-name/ma/magika-cli/test.md: C source, ASCII text

> xdg-mime query filetype pkgs/by-name/ma/magika-cli/test.md
text/markdown

> nix run .#magika-cli -- pkgs/by-name/ma/magika-cli/test.md
pkgs/by-name/ma/magika-cli/test.md: Rust source (code)
```
Since we require the runtime dependency `onnxruntime`, I added a simple package test to check actual behavior.
```console
> nix-build --attr pkgs.magika-cli.passthru.tests
/nix/store/j2xxxf6700w28f6f42sqqrkv58mcpqpy-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/462668
base-commit: edc7ec59bf8c2861469b6a0f6657280668abfe9e

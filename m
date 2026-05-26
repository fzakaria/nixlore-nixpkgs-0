From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Passage: Add plugin passthru
Date: Tue, 26 May 2026 11:32:02 +0000
Message-ID: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This pr adds the ability to use different age implementations that might differ in naming such as `rage`.
2. This pr adds an plugin passthru similar to the one in `pass`.
This passthru has been tested with the included patched `pass-otp` plugin.
This is not meant to be pushed to nixpkgs in this way, only to serve as an example to test the passthru with.

Remaining questions:
Plugins such as `pass-otp` are already packaged in nixpkgs but either the packaged version or upstream does not support `passage`. How should this be handled?
- Do we only package extensions supporting passage in the way this pr does in the extension directory and now have two entries in nixpkgs?
- Do we coordinate with the `pass` maintainers so that each pass-extension also works for passage?
- If so how do we implement a check that loudly fails if the user tries to use an unsupported extension for passage?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524417
base-commit: 6d1e6c7c61f91d1762349f4eccc7ec993ce88843

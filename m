From: "ppdms" <ppdms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ld64: fix undefined behavior in fixup iterators
Date: Mon, 20 Jul 2026 09:58:02 +0000
Message-ID: <543790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543790
X-GitHub-Login: ppdms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ld64` implements several `fixupsBegin()`/`fixupsEnd()` methods using
`&_fixups[0]` and `&_fixups[_fixups.size()]`. Both expressions can evaluate
out-of-bounds vector subscripts. With Clang 21, an affected `fixupsEnd()` is
compiled to an intentional `brk #1`.

This was observed while building Backrest 1.14.1 with its `tray` build tag on
`aarch64-darwin`. `ld64` crashed in
`ld::passes::stubs::Pass::process(ld::Internal&)` while processing synthesized
Objective-C atoms.

Use `vector::data()` to construct the iterator ranges and remove the package
comment requiring release mode because of this undefined behavior.

## Verification

- `nix build` of the patched `ld64` 957.1 on `aarch64-darwin`
  - builds successfully
  - passes the package's self-hosting LTO install check
- `nix build` of unmodified Backrest 1.14.1 against the patched linker on
  `aarch64-darwin`
  - builds with the `tray` tag enabled
  - passes its package tests and version check
- `git diff --check`

This PR was prepared with assistance from OpenAI Codex
(`gpt-5.6-sol high`) for root-cause analysis, patch preparation, and
verification. I reviewed and understand the submitted changes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543790
base-commit: ce8a82fb44caf6c885489dfdf3b47752cf9df4b6

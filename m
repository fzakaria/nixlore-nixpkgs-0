From: "athanclark" <athanclark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ltext: init at 0.2.2
Date: Thu, 12 Nov 2026 03:27:43 +0000
Message-ID: <587004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587004
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [λtext](https://github.com/ltext/ltext) (`ltext`), a templating utility for any text file. A file whose first line is a header like `{{ x y }}` is a function of `x` and `y`. An expression on the command line applies files to other files, and a Hindley-Milner type checker rejects ill-typed applications before anything is rendered. Release notes: https://github.com/ltext/ltext/releases/tag/v0.2.2

I'm the upstream author, and I'm adding myself as maintainer in a separate commit.

Notes:
- `postCheck` runs the upstream CLI golden corpus (88 cases) in addition to `cargo test`.
- `versionCheckHook` checks `ltext --version` (built from the tag tarball, it reports `0.2.2`).
- `__structuredAttrs = true`, as nixpkgs-vet requires for new packages (NPV-166).
- `haskellPackages.ltext` is the old Haskell implementation from Hackage. Upstream is now this Rust version.

**Automation disclosure:** this package expression, the maintainer entry, and this PR description were drafted with Claude Code (Claude Opus 5.5); the commits carry an `Assisted-by:` trailer. It was verified with a sandboxed `nix-build -A ltext` on x86_64-linux at the base commit, which ran the package's test suites and `versionCheckHook`. It also passed `nixfmt --check` and `nixpkgs-vet` against the base, `nixpkgs-review` against master (x86_64-linux, sandboxed), and `passthru.tests.render`. I've reviewed it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587004
base-commit: 29db1bfa896098db4493f94c611b4b16c664396f

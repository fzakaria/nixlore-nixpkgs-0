From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] changelog-merge: init at 0.1.0
Date: Mon, 19 Oct 2026 13:11:33 +0000
Message-ID: <575991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575991
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [changelog-merge](https://github.com/cachix/changelog-merge) 0.1.0 from crates.io, a semantic three-way merge tool for Keep a Changelog documents. Independent changelog entries merge together while incompatible edits produce Git conflict markers.

Includes pinned source and Cargo dependency hashes, Git for upstream integration tests, an installed-version check, and a nix-update script.

Validation:
- `nix-build -A changelog-merge --no-out-link` passed with sandboxing enabled on x86_64-linux.
- All 56 upstream tests passed, including Git integration and property tests.
- The installed version check passed.
- An installed-binary smoke test checked a changelog and merged independent additions, verifying each entry appeared once and input files were unchanged.
- `nixfmt --check`, metadata evaluation with `config.checkMeta = true`, and `git diff --check` passed.

AI disclosure: OpenAI Codex (GPT-6) assisted with the package definition, commit message, validation, and this PR description. Validation used Nix, the upstream test suite, nixfmt, and a short Python smoke-test driver invoking the installed executable. The commit includes an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575991
base-commit: 3f167c7628032c931599b3bfb06c3fdc6538a04e

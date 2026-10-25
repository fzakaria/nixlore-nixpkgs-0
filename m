From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vy: init at 0.1.0
Date: Sun, 25 Oct 2026 18:06:22 +0000
Message-ID: <578927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578927
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
I added [vy](https://github.com/ynqa/vy) ([docs](https://vy.ynqa.dev)), a terminal UI to explore and query JSON and YAML documents, with jq-style queries powered by [jaq](https://github.com/01mf02/jaq). MIT licensed. It is by @ynqa, the author of `jnv` and `sig`, both already in nixpkgs.

Two commits:

- `maintainers: add ManUtopiK`: adds me to the maintainer list. The same commit is part of #521236; whichever PR lands first, I'll rebase the other and drop it.
- `vy: init at 0.1.0`: plain `rustPlatform.buildRustPackage` at `pkgs/by-name/vy/vy/`, modeled on `jnv`. No native dependencies; the upstream test suite runs in `checkPhase` (297 passed, 1 ignored upstream), and `versionCheckHook` checks `vy --version`. `nix-update-script` is set for updates.

`meta.changelog` points to the GitHub release page, since `CHANGELOG.md` was added upstream after the v0.1.0 tag.

AI disclosure: the package expression and this description were drafted with Claude Code (claude-opus-5-5); I reviewed, built and tested them myself. The package commit carries an `Assisted-by:` trailer.

cc @nealfennimore @nshalman, as maintainers of `jnv` (same upstream author), in case you're interested.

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
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578927
base-commit: ffb036ef3db655db4f446dc79bd6c85ad1c6a7f7

From: "brennercruvinel" <brennercruvinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] urna: init at 0.5.6
Date: Wed, 14 Oct 2026 18:10:14 +0000
Message-ID: <574086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574086
X-GitHub-Login: brennercruvinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [urna](https://github.com/hoffresearch/urna) 0.5.6: an offline-first vector database in one file, whose CLI builds a corpus, answers queries from it with exact cosine scores, and returns a citation for each hit that can be verified against the file. MIT, Rust. I am its author, and the first commit adds me as a maintainer.

The package builds the `urna` crate of the workspace from the tag, runs its tests, and checks `urna --version` with `versionCheckHook`. `URNA_RELEASE_TAG` makes the binary identify as that release, so `urna setup` fetches the matching embedder payload from the GitHub release. `nix-update-script` keeps it current.

Prepared with Claude Code (claude-opus-5-5), as the `Assisted-by:` trailers say. I reviewed every line before marking it ready, per the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

On aarch64-linux (Ubuntu 24.04 with nix), at this PR's base revision: `nix-build -A urna` builds `/nix/store/bwyijv211aixaci82pw7095jifyps9ac-urna-0.5.6` with `__structuredAttrs`, its checkPhase runs 169 tests of the crate with none failing, and `versionCheckPhase` finds `0.5.6`; `nix-build lib/tests/maintainers.nix` passes; `nixfmt --check` passes on both files.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574086
base-commit: a9b81777a697e45855b9dd90fd90fc0818ba89d7

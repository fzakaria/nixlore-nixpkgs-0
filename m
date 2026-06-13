From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_ci:_npins_=E2=86=92_flake?=
Date: Sat, 13 Jun 2026 04:20:38 +0000
Message-ID: <531232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531232
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per my comments in https://github.com/NixOS/nixpkgs/pull/431124#pullrequestreview-3088020976, https://github.com/NixOS/nixpkgs-vet/pull/257, and https://github.com/NixOS/nixfmt/pull/416, this PR ports Nixpkgs' CI lockfile from an npins `pinned.json` to a flake `flake.lock`. This allows using nix's built-in (albeit experimental) tooling to manage locked inputs.

As `ci/` is primarily consumed without using flakes, we only use flake-aware tooling to _manage_ the lockfile, and never actually evaluate the flake itself. Instead, `ci/inputs.nix` is responsible for importing the `ci/flake.lock` as JSON and mapping the root node's inputs to fetchable store objects.

`ci/inputs` can be thought of as a _massively_ stripped down version of [flake-compat], tailored for Nixpkgs CI's needs.

Locked inputs and nar hashes are unchanged.

`ci/pinned.json` will need to be removed in a subsequent PR, as removing it in this PR will lead to many CI failures.

To allow for CI running against PRs with an outdated `base` (i.e. one without `ci/flake.lock`), .github/actions/checkout will fallback to `ci/pinned.json` when `ci/flake.lock` throws 404. We can remove that once base-branches without `ci/flake.lock` are so old that they would effectively require a rebase anyway.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - Ran `nix-shell --run treefmt` from the Nixpkgs root
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[flake-compat]: https://github.com/NixOS/flake-compat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531232
base-commit: 19ab5e13eccc9841ccce8619dd875956f5beb4a2

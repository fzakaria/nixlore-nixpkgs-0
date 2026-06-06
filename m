From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] libstemmer, pystemmer, snowballstemmer: version bumps and cleanup/modernization
Date: Sat, 06 Jun 2026 22:05:07 +0000
Message-ID: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does changes to 3 packages:
- `libstemmer`
- `python3Packages.pystemmer`
- `python3Packages.snowballstemmer`

In paticular:
- `pystemmer`, `snowballstemmer`: update homepage
- `pystemmer`, `snowballstemmer`: migrate to `pyproject` (#515974)
- `pystemmer`: use `finalAttrs`
- ~~`libstemmer`~~, `snowballstemmer`: enable `structuredAttrs`
- `libstemmer`, `snowballstemmer`: add changelog
- `libstemmer`, `pystemmer`: version bumps

About the specific versions:
- `pystemmer`: 3.1.0 is the newest available version
- `libstemmer`: 3.1.1 is the newest available version, ~~I bumped to 3.0.1 because `pystemmer` contains a test that fails with newer version as it compared the exact list of available stemmers. This has also been blocking a separate PR to bump `libstemmer` (#405568). It has already been updated upstream but is not yet included in a release.~~ `pystemmer` gets the upstream patch applied to stop complaining.
- `snowballstemmer`: ~~This comes from the same repository as `libstemmer`. It's newest version is therefore also 3.1.1. I decided to keep it on 3.0.1 for the time being, to keep it in sync with `libstemmer`.~~ Updated to 3.1.1 in #541370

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528957
base-commit: 397eb0b366ba11d7f002e2faac244ee386beeac1

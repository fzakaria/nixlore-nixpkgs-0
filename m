From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages: add ncaq as maintainer of packages authored by ncaq
Date: Fri, 13 Nov 2026 04:02:08 +0000
Message-ID: <587499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587499
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the upstream author of the following Hackage packages, so I would like to maintain them in Nixpkgs as well:

- debug-trace-var
- haskell-import-graph
- himari
- homura-stopwatch
- shakespeare-babel
- string-transform
- uniq-deep
- yesod-form-bootstrap4
- yesod-recaptcha2

This PR adds me to `maintainer-list.nix` (in a separate `maintainers: add ncaq` commit) and assigns the packages through `package-maintainers` in `configuration-hackage2nix/main.yaml`.

`hackage-packages.nix` was regenerated with `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`.
On current master the script also produced drift unrelated to this change, which I left out so that only the `maintainers` lines change:

- `HFuse`: gained `hydraPlatforms = lib.platforms.none`
- `libtorch-ffi`: `torch = null` became `inherit (pkgs) torch`
- `lua`: the `lua5_4` system dependency became `lua = null`

`haskell-import-graph`, `himari` and `shakespeare-babel` are currently marked broken.
This PR does not change that.
For `himari` I plan to follow up on `haskell-updates`, where a newer version is already present.

Only `meta.maintainers` changes, so no package is rebuilt.
I verified that `lib.maintainers.ncaq` evaluates, that `meta.maintainers` of all nine packages evaluates to `ncaq`, and that `nix fmt` reports no changes.

The commits are signed with the key listed in my maintainer entry.

LLM disclosure: I used Claude Code (claude-fable-5-2) to investigate, to make the edits, and to draft the commit messages and this description.
I reviewed all of it before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587499
base-commit: 5b65140b564ed793d605f36a91d4066251bca27c

From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tofi: 0.9.1 -> 0.9.1-unstable-2024-12-30
Date: Sat, 21 Nov 2026 18:58:16 +0000
Message-ID: <591419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591419
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tofi has had no release since v0.9.1 (April 2023), but upstream master has 23 commits on top of it, the last committed in December 2024. This moves the package to that commit.

Diff: https://github.com/philj56/tofi/compare/v0.9.1...1eb6137572ab6c257ab6ab851d5d742167c18120

Notable changes since 0.9.1:

- New options `matching-algorithm`, `print-index` and `physical-keybindings`. Configs that use them, which upstream's current docs describe, fail on 0.9.1 with `Unknown option`.
- More keybindings: Ctrl-f/b/g/h/m, Alt-h/j/k/l/n/p and Ctrl-[.
- **Behaviour change:** tofi now exits non-zero when closed without making a selection (philj56/tofi@9a80833). Scripts that check the exit code may notice.
- Error handling for `fopen()` on the drun cache (philj56/tofi@e2bed7e), and `access()` for executable checks (philj56/tofi@e918dd4).

I also added `passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };` so the bot can track master until the next tag.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing: built on x86_64-linux; a config using the new options is rejected by 0.9.1 and parsed by this build; I've been using this revision daily through an overlay. Not done: `nixpkgs-review`, aarch64.

AI disclosure: I used Claude Code (Claude Opus 5.5) to prepare the update. I reviewed the diff and tested it myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591419
base-commit: 03e979aeca1e4e4b4d05eae79a0e24191c70ac35

From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buzz-cli: 0.1.0-unstable-2026-09-02 -> 0.5.28
Date: Thu, 22 Oct 2026 21:26:00 +0000
Message-ID: <577535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577535
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `buzz-cli` from a `main` snapshot of 2026-09-02 to the Buzz 0.5.28 release (`desktop-v0.5.28`).

- **Source: the release tag.** The CLI crates have no releases of their own; Buzz releases ship them inside the desktop app. Building at a desktop release gives the same `buzz` that users of that release have.
- **Version `0.5.28`.** The crate version stays `0.1.0` in every release, so `0.1.0-unstable-<date>` would still say "untagged snapshot" for a tagged release. The package takes its version from the Buzz release, like `goose-desktop` from `goose-cli`.
- **Updates.** Mobile releases tag the same repository far more often, and the release feed `nix-update` reads by default shows only the newest ten, currently all mobile. The update script uses `--use-github-releases` with a `desktop-v` version regex instead.
- **`passthru.tests.persona-pack`.** `buzz pack` works without a relay: the test validates and inspects a minimal persona pack and checks that a broken one is rejected.
- **`meta.changelog`** points at the release's `CHANGELOG.md`.

The darwin fix from #574661 still applies: ring stays at 0.17.14.

Release notes: https://github.com/block/buzz/releases/tag/desktop-v0.5.28
Changelog: https://github.com/block/buzz/blob/desktop-v0.5.28/CHANGELOG.md
Changes: https://github.com/block/buzz/compare/47d068e2109d077414cbf2f4f1c927f6d051037a...desktop-v0.5.28

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`buzz pack validate`/`inspect`; a relay command against a closed port fails with a JSON error.)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (nixpkgs-review-gha: x86_64-linux and aarch64-linux in run 40116944476, `buzz-cli` is unchanged at this head; aarch64-darwin with the test in run 40226428747. The persona-pack test, now with `grep -F`, passes on all three.)
  - [x] [Package tests] at `passthru.tests`.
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

*Prepared with Claude Code (claude-opus-5-5, claude-fable-5-1); the commit carries `Assisted-by:` trailers.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577535
base-commit: e714a0ee84161599fc41e6715c893c434d0a32d4

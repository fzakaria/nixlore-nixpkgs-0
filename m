From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [26.05] atomgit-cli: init at 0.7.2
Date: Sun, 23 Aug 2026 15:24:08 +0000
Message-ID: <555775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555775
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the complete AtomGit CLI package history to the supported 26.05 release branch, resulting in version 0.7.2.

Backports:

- #542103
- #543404
- #550697
- #554628

All six commits were cherry-picked from `master` with `-x`, in their original order. This is suitable for the release branch because new packages and backwards-compatible package updates are explicitly accepted by the release policy. The resulting diff adds the original maintainer entry and `pkgs/by-name/at/atomgit-cli/package.nix`.

## Automation/AI disclosure

OpenAI Codex (GPT-5) was used to research the backport and automation/AI policies, perform the cherry-picks, draft this pull request description, and run and interpret the checks listed below. The pull request is intentionally submitted as a draft so the responsible human contributor can review the complete contribution before marking it ready.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional checks:

- `git diff --check upstream/release-26.05...HEAD`
- `nixfmt --check pkgs/by-name/at/atomgit-cli/package.nix`
- `nix-instantiate --eval -A atomgit-cli.version`
- `nix-build --option substituters https://cache.nixos.org -A atomgit-cli --no-out-link`
- `nixpkgs-review pr 555775 --eval local --no-shell -p atomgit-cli` (1 package built)
- `ag version` reports `v0.7.2`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555775
base-commit: 9854f5e5a66dc5e42acd8ad482cdb05d7ef0431a

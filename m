From: "Chemaclass" <Chemaclass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] phel: 0.51.0 -> 0.54.0, add Chemaclass as maintainer
Date: Wed, 28 Oct 2026 21:02:57 +0000
Message-ID: <580230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580230
X-GitHub-Login: Chemaclass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump phel to 0.54.0 and add myself as maintainer. I maintain Phel upstream.

Three commits, as requested in review:

1. `maintainers: add Chemaclass` (entry includes my GPG key fingerprint)
2. `phel: 0.51.0 -> 0.54.0`
3. `phel: add Chemaclass as maintainer`

Changelogs: [0.52.0](https://github.com/phel-lang/phel-lang/releases/tag/v0.52.0), [0.53.0](https://github.com/phel-lang/phel-lang/releases/tag/v0.53.0), [0.54.0](https://github.com/phel-lang/phel-lang/releases/tag/v0.54.0).

### Why the bot bumps failed

Phel requires PHP 8.5 since 0.53.0. r-ryantm's 0.53.0 and 0.54.0 bumps failed ([0.53.0 log](https://nixpkgs-update-logs.nix-community.org/phel/2026-09-26.log), [0.54.0 log](https://nixpkgs-update-logs.nix-community.org/phel/2026-10-17.log)) because the default `php` was still 8.4 and Composer's platform check rejected it. #575759 made `php` 8.5, so the plain bump now builds. The hashes match the ones in the 0.54.0 bot log.

### AI disclosure

I used Claude Code (claude-fable-5-2) to find why the bot update failed, prepare the commits, and draft this description. I reviewed the diff and the build results below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### How I tested

On aarch64-linux (the `nixos/nix` Docker image with `sandbox = true`), with this branch on top of 294fd7a70080:

- `nix-build -A phel`: builds, and `versionCheckHook` finds 0.54.0.
- `result/bin/phel --version` prints `Phel v0.54.0`.
- `phel eval '(str (map inc [1 2 3]))'` prints `"(2 3 4)"`.
- `phel run` on a small file that requires `phel.string` works.
- `nix-build lib/tests/maintainers.nix` and `nixfmt --check` on both changed files pass. These two ran before the `keys` fingerprint line was added to my maintainer entry; the package build is unaffected by that line.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580230
base-commit: 9302e4d997ae7871b081ee4aa9ed505ae3301fed

From: "tylerstyle" <tylerstyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iamb: install bundled themes
Date: Sun, 25 Oct 2026 14:24:50 +0000
Message-ID: <578820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578820
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iamb v0.0.13 added bundled themes (`:theme` command and `theme` config option, ulyssa/iamb#796). iamb looks them up in `$XDG_DATA_DIRS/iamb/themes`, so this installs `themes/*.toml` to `$out/share/iamb/themes`, as listed in upstream's [PACKAGING.md](https://github.com/ulyssa/iamb/blob/v0.13.1/PACKAGING.md).

Nothing puts `$out/share` on `XDG_DATA_DIRS` otherwise: not nix-shell, not macOS (usually unset there), and not NixOS profiles (`share/iamb` isn't in `environment.pathsToLink`). So the package wraps `iamb` to append it, like `kibi` does for its syntax files. Without the wrapper, `:theme` only offers `default`.

The version bump this PR started with landed in #579015, so it's rebased onto master.

AI disclosure: the commits and this description were prepared with Claude Code (Claude Opus 5.5), see the `Assisted-by:` trailers.

cc @meain

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578820
base-commit: 87996c5bd0e782e44f804a1989705250184bd317

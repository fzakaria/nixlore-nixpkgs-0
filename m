From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fasd: reinit at 2.0.0
Date: Sun, 23 Aug 2026 17:05:50 +0000
Message-ID: <555799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555799
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#553114 dropped fasd because its repo was archived.

This PR restores the package and switches to an actively maintained
fork.  It also updates the package to a newer version than before.

## Changes

Primarily, some config variables were added and some defaults changed.

- The default fasd data file now respects the XDG Base Directory
  specification, and lives at `$XDG_CACHE_HOME/fasd` or
  `$HOME/.cache/fasd` if `$XDG_CACHE_HOME` is not set.  It previously
  lived at `$HOME/.fasd`.  There is no automatic migration.

- The default fasd config file also moved from `$HOME/.fasdrc` to
  `$XDG_CONFIG_HOME/fasd/config` (plus fallbacks).  The old rc file is
  still read as a final fallback.

Two new config variables:

- `$_FASD_RESOLVE_SYMLINKS`: Set this option to 1 if you want fasd to
  resolve symbolic links. This is useful to prevent duplicates in the
  entry list. Defaults to 0.

- `$_FASD_NOCASE`: If set to any non-empty string, fasd will ignore
  case when matching.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555799
base-commit: c9360c32a7776f236c31319da32811998a826e04

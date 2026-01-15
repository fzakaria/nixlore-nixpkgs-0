From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telegram-desktop: migrate to by-name, switch to tag
Date: Thu, 15 Jan 2026 19:50:53 +0000
Message-ID: <480461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480461
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for `telegram-desktop` by moving its Nix expressions to the `pkgs/by-name/te/telegram-desktop` directory and updating its build inputs to consistently use `kdePackages` for all relevant Qt dependencies. It also improves platform handling and fixes a minor source attribute. The changes are primarily organizational and maintainability improvements, with some functional adjustments for better cross-platform support.

**Refactoring and directory reorganization:**
- Moved `telegram-desktop` package definitions from `pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/` to `pkgs/by-name/te/telegram-desktop/`, renaming files accordingly.

**Dependency and platform handling improvements:**
- Replaced individual Qt and KDE dependencies (`qtbase`, `qtsvg`, etc.) with references to `kdePackages` throughout both the wrapped and unwrapped package definitions, ensuring consistency and easier future maintenance.

- Improved platform-specific logic by introducing a derived `stdenv'` that uses `llvmPackages_19.stdenv` on Darwin (macOS) and consistently referencing `stdenv'` for platform checks and build logic.

**Minor fixes and cleanups:**
- Changed the source attribute from `rev` to `tag` in the `fetchFromGitHub` call for clarity and correctness.
- Removed the now-obsolete `telegram-desktop` entry from `pkgs/top-level/all-packages.nix` since the package is now handled via the by-name directory.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480461
base-commit: 56d010ae891b62e854e4e07e1ee80c7b5c6f2b9a

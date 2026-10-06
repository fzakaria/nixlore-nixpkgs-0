From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Get Lomiri off of __internalKF5.kcalendarcore
Date: Tue, 06 Oct 2026 17:47:57 +0000
Message-ID: <570955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570955
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfinished draft, had some energy to work on this.

Notes:

- Qt6 `mkcal` builds
- Qt6 `lomiri.lomiri-indicator-datetime` builds, but
  - wrong Qt version for the scope, -> `lomiri-qt6`
  - is used in things that are currently Qt5-only (LSS, Lomiri itself) so will cause Qt version mixing issues as-is, but I *think* those only need it to get its GSettings schema added to wrapping? could maybe hollow out the Qt5 build so it's *just* compiling & installing the schemas, then use Qt6 `lomiri-indicator-datetime` at runtime
- `qt6.qtpim` builds
  - not part of the release cycles, so `fetchFromGitHub`'d like in the Qt5 scope
  - can be pulled into separate PR
- Qt6 `qtorganizer-mkcal` needs more than `substituteInPlace`, seemingly not much publicly-submitted work on getting this built against Qt6 yet
- `lomiri-calendar-app` in general needs *loooooooots* more attention in general
  - new version released
    - `mkcal` backend merged, so can drop all of those patches
    - QtContacts-sqlite MR dropped in favour of some changes in `lomiri-addressbook-app`, so *really* need that one now
      #498884
    - Qt6 build blocked upstream by other stuff, need to check if we can help out there

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570955
base-commit: 44b359c55c7ece83079aa489e91c3082d8600bd3

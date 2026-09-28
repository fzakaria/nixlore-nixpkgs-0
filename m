From: "iridiae" <iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] pari: 2.17.3 -> 2.19.1
Date: Mon, 28 Sep 2026 21:46:11 +0000
Message-ID: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260928214611.AKzVmERcHSK4jhLHdGGMpmgQjFA6hMOG-WDM22LzkaE@z>

Pari has had a new stable release, and recommends updating to it.
The changelog can be found at [https://pari.math.u-bordeaux.fr/pub/pari/unix/pari-2.19.0.changelog](https://pari.math.u-bordeaux.fr/pub/pari/unix/pari-2.19.0.changelog)

More details are also available in the [announcement email](https://pari.math.u-bordeaux.fr/archives/pari-announce-26/msg00005.html)
The minor version bumps 2.17.3 -> 2.17.4; 2.19.0 -> 2.19.1 are bugfix releases without changes.

Since pari has deprecated some commands and changed the signature of `initprimetable`, the following updates were also done
- `lcalc`: Update 2.2.1 -> 2.2.2 [Changes](https://gitlab.com/sagemath/lcalc/-/compare/2.2.1...2.2.2?from_project_id=12934202)
- `python3Packages.cypari2`: Update 2.2.4 -> 2.2.9 
  - `python3Packages.cysignals`: Update 1.12.6 -> 1.13.1, as cypari2 now requires 1.13.X.
     - `python3Packages.tesserocr`: Update 2.11.0 -> 2.13.0, Since it depends on cysignals and was broken (and the upgrade fixes that)

The following packages needed changes:
- giac: Clarify that bitset means std:bitset and not the function from pari.h
- sage: Patches from upstream for removed functions, changed syntax, changed precision in pari 2.19.{0,1}

Since sage 10.10 was released days before, supporting pari 2.19 without upgrading sage plus some additional fixes seems infeasible; this pull request thus depends on https://github.com/NixOS/nixpkgs/pull/597062

---

Via the dependency chain `cysignals -> tesserocr -> scantpaper`,  scantpaper also buildfails; i hope that https://github.com/NixOS/nixpkgs/pull/588469 will fix this.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568034
base-commit: 1d787f0deb1d112c0d0620722894259878440084

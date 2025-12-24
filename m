From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 24 Dec 2025 05:55:11 +0000
Message-ID: <473776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [audiosource](https://github.com/gdzx/audiosource) package at version 1.4.

audiosource is a small bash script (with some stringified python) that connects to an Android phone with the audiosource apk running, allowing users to use their Android phone as a PC microphone.

The upstream script is designed to build the APK from source using Gradle. To keep the derivation maintainable and avoid a complex Android SDK build environment, this package uses the pre-compiled APK from the official GitHub release.

I have patched the wrapper script to:
  - Remove the local build/release logic.
  - Point the `install` command to the APK stored in the Nix store.
  - Fix some minor syntax issues with ADB flags.

I will likely submit the above mentioned ADB flag fix upstream soon.

The project has received no commits in the past ~five months, but that is most likely due to it being a simple and fully finished program. The person behind it has been active very recently as seen [here](https://git.dzx.fr/gdzx/kconf/commit/226b52fe32887de1c3674a4606f748f8c9a70444) so I doubt that upstream abandonment is going to be an issue in the nearest future.

This is my first real attempt at FOSS contributions, I hope I did everything as well as possible.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/473776
base-commit: 7f083deaf2bdbee2c1a17625efef67287a08cb55

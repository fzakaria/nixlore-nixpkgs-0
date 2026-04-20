From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] easyeffects: override speexdsp to disable fftw in build
Date: Mon, 20 Apr 2026 18:25:34 +0000
Message-ID: <511820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511820
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when the Speexdsp package was created, it included building with fftw3 for whatever reason (Most repositories don't do this) and as a result of this, the Speexdsp plugin can cause Easyeffects to crash. To fix this, an optional flag was created and the EE definition was overriden to disable this flag (https://github.com/NixOS/nixpkgs/pull/257996).

Later when the package was moved to the by-name structure, this override was refactored into the package (https://github.com/NixOS/nixpkgs/pull/322534).

However much later on, this override was removed due to the PR author supposedly being unable to reproduce it (https://github.com/NixOS/nixpkgs/pull/460185).

Recently, I started experiencing crashing and couldn't find a definitive cause. I opened a PR upstream (https://github.com/wwmm/easyeffects/issues/4978) and after a lot of discussion and testing, I've come to the conclusion that this flag/override being removed is the cause. I've tested it with the override returned and I've yet to experience any issues.

I'm still not sure why there was such a long time between the override being removed and the crashes coming back but it's possible that some changes upstream prevented these crashes and a newer update unintentionally allowed them to happen again.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511820
base-commit: 2b039905ac8d1893a29ef0fefab2078f9b27d970

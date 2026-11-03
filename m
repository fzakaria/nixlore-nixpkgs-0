From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [RFC] darwin.mkAppleDerivation: reduce closure size, meson: add mesonMinimal, python3: add withZlib flag
Date: Tue, 03 Nov 2026 16:16:38 +0000
Message-ID: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at #582242 I noticed that darwin.mkAppleDerivation depends on what feels like an excessively large amount of packages, and I've been looking into optimizing it a bit to reduce the need for stdenv rebuilds.
There's two interesting chains here:
- mkAppleDerivation → ninja → (re2c) → python3 → expat
- mkAppleDerivation → meson → python3 → expat

It's possible to build ninja without re2c and with python3Minimal. Since Python is only used to build ninja the change is rather trivial, ~~it's included in this PR for now but I'll create a separate PR for it in a moment~~ see PR #582739.

For meson, it's a bit more complicated since meson itself is a Python package. Out of the box, it's not possible to build meson with python3Minimal since the latter also disables the zlib dependency. pypaInstallHook (through its dependencies) requires a Python compiled with zlib though, and since most packages use pypaInstallHook it's not possible to actually build (most?) packages with python3Minimal. My suggestion is to add zlib to python3Minimal which would make it a lot more useful without adding too much cruft to python3Minimal.
To make testing this PR a bit easier for now, I've added `python3MinimalForMeson` instead of changing `python3Minimal` itself. This makes it possible to build `mesonMinimal` rather quickly. If there is some consensus that this PR is a good idea I'll go ahead and change the commit to modify python3Minimal itself.
FWIW, the withZlib flag is probably useful in itself, ~~I'll probably also create a separate PR for that~~ I've created a separate PR for that.

In summary, with this PR changes to e.g. expat or sqlite shouldn't cause darwin stdenv rebuilds anymore.

Edit: I think I might have missed a few more dependency chains, so this isn't sufficient to prevent stdenv rebuilds yet, but let's see.

Depends on:

- [ ] #582739
- [ ] #582740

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
GitHub: https://github.com/NixOS/nixpkgs/pull/582736
base-commit: e4b1d82e6c31216f7382e3b88ce75e9b78582716

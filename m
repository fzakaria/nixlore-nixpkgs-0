From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 19:06:24 +0000
Message-ID: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR rewrites the mullvad-browser package to be built from source. A great help was the [build script in guix](https://codeberg.org/guix/guix/src/branch/master/gnu/packages/tor-browsers.scm), seemingly the only other distro that builds this package from source.
The original package is renamed to `mullvad-browser-bin`. I thought people might want to keep it to ensure it matches upstream in all regards affecting browser fingerprinting. But we can also drop it.

It mostly just uses `buildMozillaMach` with settings that should mostly match upstream. To fix font rendering and use the font fingerprinting protection, all fonts are copied from the prebuilt release (retrieving them from the original sources is more work).
The update script works (with it, I made the update to 15.0.8 today), but it depends on a [freshly merged feature](https://github.com/Mic92/nix-update/pull/561) not yet available in a release nor nixpkgs.
I originally fetched the source tarball from cdn.mullvad.org and the other mirrors, but it complicates the update script, so it uses GitHub now.

This package lacks language support besides en-US. I attempted to provide the correct files, but was blocked by the seeming lack of support by `buildMozillaMach` for it.

This work is planned to be extended to also offer a source-built package for tor-browser. As such, I want to link the related issue: https://github.com/NixOS/nixpkgs/issues/188920.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503470
base-commit: 525e9cf0479f552383894204155aa69ad2a5c015

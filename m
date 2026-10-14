From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitwig-studio6: add updateScript
Date: Wed, 14 Oct 2026 16:30:38 +0000
Message-ID: <574055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574055
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Contingent on #573849 being merged.

---

## Overview

This adds an inline `passthru.updateScript` so [`r-ryantm`](https://github.com/r-ryantm) can automatically pick up new versions and update the package. I took inspiration from [Reaper's update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/re/reaper/updater.sh) for the creation of this, but made it explicitly for `x86_64-linux` since Bitwig Studio has not yet been packaged for other platforms.

## Version checking

I came up with a few ways to extract the latest version from [`https://bitwig.com/download`](https://bitwig.com/download):

1. `curl -Ls https://bitwig.com/download | grep -oE '[^/a-zA-Z]+/installer_linux' | head -n1 | cut -d '/' -f1`
2. `curl -Ls https://bitwig.com/download | grep -oE '/[^/a-zA-Z][0-9.]+/' | head -n1 | tr -d '/'`
3. `curl -Ls https://bitwig.com/download | grep -oE 'Bitwig Studio [0-9].+' | head -n1 | cut -d ' ' -f3`

I ended up going with option `2` since I viewed it as the most reliable method given they've had download links on the `/download` path for some time, along with the version number being in the download URIs for a while too. My regexp testing can be found on [`regex101`](https://regex101.com/r/P2Avbl/1)

## Avoiding major release updates

Historically, Bitwig stops updating a given major release once the next major release is out (e.g., Bitwig Studio 5 no longer receives updates due to 6 being out). Because of this, we create separate packages for each major release of Bitwig Studio in `nixpkgs`, so I thought it would be useful to add [`lines 152-156`](https://github.com/NixOS/nixpkgs/pull/574055/changes#diff-04c7b0ca6b4090df45d24484853c99290679654f2a36918e199baf73580bf007R152-R156) to cause [`nixpkgs-update`](https://nixos.github.io/nixpkgs-update/) to fail with exit code `1`, preventing [`r-ryantm`](https://github.com/r-ryantm) from opening automated PRs for major version bumps.

## Local testing

I successfully tested this locally by running `nix-shell maintainers/scripts/update.nix --argstr package bitwig-studio6` (as detailed in [the wiki](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates)). Throughout testing I:
- ensured that the automatic update to the latest version was successful regardless of declared version (given it's within the current major release series)

 Screenshot
https://github.com/user-attachments/assets/bc58d77b-94a9-47c7-947d-ecac381dbf57

-  ensured the major version check described above works successfully by hardcoding `bitwig_studio_version` to be >=`7` (with the current retrieved version being `6.1.4`)

  Screenshot
https://github.com/user-attachments/assets/cc805b30-2159-4d97-bf5f-6b4890a14268

---

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574055
base-commit: ef3f21f4b16eb3218fc9855d4e3aa873125131e2

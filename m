From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build in 2024)
Date: Wed, 05 Nov 2025 16:07:45 +0000
Message-ID: <458861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458861
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/issues/457852

Actions Taken:
- Identified unmaintained Darwin builds on Hydra that were last successful in 2024.
- Checked each identified build to see if it currently has any open Pull Requests.
- Verified whether the failures for these builds are due to being outdated.
```
ath9k-htc-blobless-firmware
ath9k-htc-blobless-firmware-unstable
avfs
chickenPackages_5.chickenEggs.iconv
coan
emboss
encfs
eureka-ideas
finalfrontier
garmintools
jose
libinfinity
packet-sd
polyml57
sic-image-cli
telepathy-mission-control
tulip
```
Given how cryptic and niche the troubleshooting for Darwin failures can be, and considering the extended period these builds have been failing, this PR marks them as broken.

This action is necessary to conserve compute resources and avoid further waste on inevitable build failures.

Hydra logs:
https://hydra.nixos.org/job/nixpkgs/trunk/ath9k-htc-blobless-firmware-unstable.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/ath9k-htc-blobless-firmware-unstable.aarch64-darwin (no last successful build)

https://hydra.nixos.org/job/nixpkgs/trunk/ath9k-htc-blobless-firmware.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/ath9k-htc-blobless-firmware.aarch64-darwin (no last successful build)

https://hydra.nixos.org/job/nixpkgs/trunk/avfs.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/avfs.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/chickenPackages_5.chickenEggs.iconv.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/chickenPackages_5.chickenEggs.iconv.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/coan.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/coan.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/emboss.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/emboss.aarch64-darwin (no last successful build)

https://hydra.nixos.org/job/nixpkgs/trunk/encfs.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/encfs.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/eureka-ideas.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/eureka-ideas.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/finalfrontier.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/finalfrontier.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/garmintools.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/garmintools.aarch64-darwin (already marked as broken)

https://hydra.nixos.org/job/nixpkgs/trunk/tulip.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/tulip.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/telepathy-mission-control.x86_64-darwin (aarch64 seems fine)

https://hydra.nixos.org/job/nixpkgs/trunk/jose.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/jose.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/libinfinity.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/libinfinity.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/packet-sd.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/packet-sd.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/sic-image-cli.x86_64-darwin (aarch64 seems fine)

https://hydra.nixos.org/job/nixpkgs/trunk/polyml57.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/polyml57.aarch64-darwin (already marked as broken)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/458861
base-commit: a2e52aea2611357e1eceb35b36a4d6cb9b578db1

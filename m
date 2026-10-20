From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cataclysm-dda: fix build with GCC 16; 0.I-2026-06-11-1250 -> 0.I-1
Date: Tue, 20 Oct 2026 20:44:36 +0000
Message-ID: <576540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576540
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build of `cataclysm-dda` and `cataclysm-dda-git`, which have been failing on Hydra since the switch to GCC 16 (https://hydra.nixos.org/build/349906323):
```
src/vehicle.h:818:7: error: defining 'vehicle', which previously failed to be complete in a SFINAE context [-Werror=sfinae-incomplete=]
```
GCC 16's new `-Wsfinae-incomplete` fires on forward-declared types used in SFINAE traits (e.g. `std::reference_wrapper<vehicle>`), and upstream builds with `-Werror`. Upstream demotes it to a warning in https://github.com/CleverRaven/Cataclysm-DDA/pull/86841, which is only on master: it's not in any 0.I release (including 0.I-1) nor in the pinned `cataclysm-dda-git` revision, and the Makefile hunk doesn't apply to either. So this adds `-Wno-error=sfinae-incomplete` to `NIX_CFLAGS_COMPILE` in `common.nix`, for GCC only (Darwin builds with clang).

**cataclysm-dda: 0.I-2026-06-11-1250 -> 0.I-1**

The 0.I-1 point release (https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/0.I-1). Changelog: https://github.com/CleverRaven/Cataclysm-DDA/blob/0.I-1/data/changelog.txt (bugfixes only, e.g. 100% CPU usage in the terminal version, zone-related crashes on load, item info panel scrolling).

This switches from the dated `cdda-0.I-*` branch tags to upstream's release tag, which points to the same commit as `cdda-0.I-2026-09-19-2324` and matches the version Repology reports. It also makes `meta.changelog` resolve again: it pointed at `blob/0.I-2026-06-11-1250`, which doesn't exist since the dated tags are prefixed with `cdda-`.

This change was prepared with the help of Claude Code (Claude Opus 5.5) and reviewed by me before submission; the commits carry an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576540
base-commit: c716f3e1f5d2ead2ce090c03c20405cef5c0e2e7

From: "BeLeap" <BeLeap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] joplin-desktop: 3.6.16 -> 3.7.18
Date: Sun, 13 Sep 2026 07:22:27 +0000
Message-ID: <562806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562806
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `joplin-desktop` from 3.6.16 to 3.7.18.

Joplin 3.7.18 updates Electron to 43.4.1. Its build task explicitly invokes Electron's networked `install.js`; nixpkgs provides Electron and the offline Yarn cache, so the package skips that installer task while using the nixpkgs-provided tools. The obsolete Yarn lockfile workaround is removed, and Joplin is directed to use nixpkgs' patched offline Yarn.

Upstream release: https://github.com/laurent22/joplin/releases/tag/v3.7.18

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Commits

- `8b9a673c1c8d`: update Joplin release data to 3.7.18 using `update.py`.
- `3767c91f9a81`: remove only the obsolete `postFetch` workaround.
- `29d2812b7e28`: use nixpkgs' patched offline Yarn and skip Joplin's networked Electron installer.

`nixpkgs-review` built `joplin-desktop` successfully on `aarch64-darwin` at `29d2812b7e28`.

### Automation disclosure

This PR was prepared with assistance from pi 0.85.1 using the openai-codex model. The changes were manually reviewed, and the package was built successfully with `nixpkgs-review`.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562806
base-commit: 815d65cd24dc2ba0e750d3a919e8aac6365b12a3

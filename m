From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kotatogram-desktop: restore tg_owt patches for older version
Date: Mon, 30 Mar 2026 00:06:47 +0000
Message-ID: <504847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504847
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

`kotatogram-desktop` overrides `tg_owt` to use version `0-unstable-2024-06-15`, because
>tg_owt's master tracks WebRTC from Chromium 123 while Kotatogram is still based on tdesktop version that was using tgcalls/tg_owt tracking WebRTC from Chromium 108.

which requires two patches that were removed from `telegram-desktop`'s `tg_owt` definition in #503544 after being fixed upstream in newer versions.

Since kotatogram-desktop uses an older `tg_owt` version that doesn't include these upstream fixes, the patches need to be maintained locally.

This PR restores the following patches to the exact state they were before #503544, but now are only applied to `kotatogram-desktop` package:
- `abseil-202508.patch`: fixes build with abseil 202508, based on upstream PR:
desktop-app/tg_owt#164
- `cstring-includes.patch`: fixes build with glibc by adding missing `<cstring>` includes, based on upstream PR:
desktop-app/tg_owt#172

Resolves #504273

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/504847
base-commit: de2caaec7bdfcdb5ef63c422dfb5ce3057216b21

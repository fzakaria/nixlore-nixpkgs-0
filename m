From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [staging-25.11] avahi: Handle 5 security findings + 1 NixOS mitigation
Date: Mon, 01 Jun 2026 18:18:28 +0000
Message-ID: <526815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526815
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #508012 to `staging-25.11`.

### Scope reduced from the master PR:
Dropped the `services.avahi.wideArea` default flip and the related description tweak, since changing a default is a backwards-incompatible behavior change unsuitable for a stable release branch (per `CONTRIBUTING.md`). The release-notes entry from `48f7a8d22332` was also skipped (it targeted `rl-2605.section.md`).

The runtime warning (`f715bbf5a4de`) is kept: on 25.11 the vulnerable default remains, so users need a nudge to opt out (`services.avahi.wideArea = false` or upstream's `enable-wide-area=no`). Per `GHSA-x6vp-f33h-h32g`, the impact is limited to systems actively using wide-area DNS.

The package file path differs (`pkgs/development/libraries/avahi/default.nix` on 25.11 vs `pkgs/by-name/av/avahi/package.nix` on master after `117015d37322`); git's rename detection handled this automatically during cherry-pick.

### Question for maintainers:
Is the scope reduction the right call, or would you prefer something different? Specifically:

1. The `wideArea` default flip is a behavior change — keeping the master defaults on 25.11 felt wrong for a stable release. Happy to include it if you disagree.
2. The runtime warning is kept so users in the vulnerable default get a nudge; let me know if you'd rather drop it to keep the backport silent.
3. No release-notes entry was added. If you'd like one in `rl-2511.section.md` as a late addendum, I can add it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526815
base-commit: ac308c2172673d5ae830f89bcd6fa22b846cbc58

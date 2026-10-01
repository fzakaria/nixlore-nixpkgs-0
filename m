From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.8.0
Date: Thu, 01 Oct 2026 12:52:33 +0000
Message-ID: <569023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569023
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/GNOME/libsoup/-/compare/3.6.6...3.8.0
Changelog: https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.8.0/NEWS

https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/515 is a potential breaking change, but we don't build with NTLM support, so we shouldn't be affected by this. The remaining changes that could be considered breaking are security-related from what I can tell and it's getting too difficult to manually backport the security fixes to 3.6 due to conflicts (we'd have to manually backport because upstream [rarely backports any fixes to 3.6](https://gitlab.gnome.org/GNOME/libsoup/-/commits/libsoup-3-6?ref_type=heads)), so I suggest we backport this update to stable.

This fixes the following security issues:

CVE-2026-3633
CVE-2026-15709 (https://github.com/NixOS/nixpkgs/issues/544160)
CVE-2026-66338 (https://github.com/NixOS/nixpkgs/issues/545683)
CVE-2026-66337 (https://github.com/NixOS/nixpkgs/issues/545680)
CVE-2026-66339 (https://github.com/NixOS/nixpkgs/issues/545678)
CVE-2026-85197 (https://github.com/NixOS/nixpkgs/issues/560171)
CVE-2026-102555 (https://github.com/NixOS/nixpkgs/issues/568624)
CVE-2026-102556
CVE-2026-102557 (https://github.com/NixOS/nixpkgs/issues/568640)
CVE-2026-102558 (https://github.com/NixOS/nixpkgs/issues/568638)
CVE-2026-102559 (https://github.com/NixOS/nixpkgs/issues/568632)
CVE-2026-102560 (https://github.com/NixOS/nixpkgs/issues/568619)
CVE-2026-103399 (https://github.com/NixOS/nixpkgs/issues/569071)

## Things done

- Built on platform:
  - [x] x86_64-linux — `libsoup_3`, `gvfs`, `libshumate`, `nghttp2`, `gnome-maps`
  - [x] aarch64-linux — `libsoup_3`, `gvfs`, `libshumate`, `nghttp2`, `gnome-maps`
  - [x] aarch64-darwin — `libsoup_3`, `libshumate`, `nghttp2`
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `gnome-maps` on `x86_64-linux`: parts that use libsoup
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569023
base-commit: 8a8a7727634eed00a00c33579afae0a5821fdb0b

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ruffle: drop openh264 override; add x11 argument; fix version
Date: Sun, 05 Oct 2025 18:55:20 +0000
Message-ID: <448931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes the typo made in a previous PR in which the "-" character was not removed resulting in 404'd changelog links.
- Changes the version prefix to 0.2.0 to match what is in the root `Cargo.toml`
- Add `withX11` custom argument to allow for not evaluating x11 dependencies and adding them as runtime dependencies which optionally removes xwayland and xorg support. This is set to **true** by default.
- Drop openh264 override and patch ruffle to always use the nixpkgs version. The reason there was no movement on the ruffle side was because they were waiting for a open264 2.5.2 release since 2.6.0 broke ABI and flatpak dropped it.

Testing should be emphasized to ensure that this new version doesn't lead to any performance regressions that we can fix. Otherwise, this resolves the security vulnerability [CVE-2025-27091]( https://nvd.nist.gov/vuln/detail/CVE-2025-27091) though it wasn't a priority issue since ruffle is an emulator that would run old Flash programs that couldn't take advantage of this CVE but seeing that we can't rely on Cisco to cut releases we need to take matters into our own hands.

When running ruffle, you should not have ruffle download openh264 into `$XDG_CACHE_HOME` and it should use your system version.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448931
base-commit: 90744b3eca9f46f4e795e586adf8c6e3b5a11e68

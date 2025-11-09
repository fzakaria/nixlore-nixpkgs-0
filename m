From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] budgie-desktop: 10.9.3-unstable-2025-09-13 -> 10.9.4
Date: Sun, 09 Nov 2025 15:33:05 +0000
Message-ID: <460083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460083
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long story short if you are not following the GNOME 49 PR:

- PyGObject switched to `girepository-2.0` (done in GNOME 49 PR).
- ... so we [need to](https://gitlab.gnome.org/GNOME/libpeas/-/issues/58) break `libpeas-1.0` ABI and switch to `girepository-2.0` (done in GNOME 49 PR).
- ... so we [need to](https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749) break budgie-desktop ABI and switch to `libpeas-2` (done in GNOME 49 PR).
- ... upstream wants to bump budgie-desktop ABI version (**this PR**).

Desktop environments [have exceptions](https://github.com/NixOS/rfcs/blob/master/rfcs/0085-nixos-release-stablization.md) on breaking changes per RFC-0085 mostly because we are rushing GNOME updates in :upside_down_face:

Ofborg can fail to build budgie's VM tests on aarch64 with kvm failing to initialize, that is unrelated to this PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/460083
base-commit: 0d7a62e369ba2103de0451574ed73f6cff0127cb

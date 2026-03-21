From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {openexr_2,ilmbase}: Replace meta.insecure with meta.knownVulnerabilities
Date: Sat, 21 Mar 2026 12:18:48 +0000
Message-ID: <501924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501924
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`meta.insecure` is not a thing, and has never properly warned users about these packages being insecure.~~
`meta.insecure` is always overwritten to be based on `meta.knownVulnerabilities` being non-empty (input `meta.insecure` is not considered), so this doesn't prevent these packages from being built and used.

https://github.com/NixOS/nixpkgs/blob/23f10970547b5c953f4d2a95d308f8f51a7e1f81/pkgs/stdenv/generic/check-meta.nix#L641
https://github.com/NixOS/nixpkgs/blob/23f10970547b5c953f4d2a95d308f8f51a7e1f81/pkgs/stdenv/generic/check-meta.nix#L138

These attributes were added in #367406 before 25.05, so needs backporting to stable. `openexr_2` is still being pulled into current `gimp` via `gegl`, so switch that one to the unpinned `openexr`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501924
base-commit: e126e8db3935fc3cbc7c4253fd49196ad248a611

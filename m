From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fuzzel: search for pixmaps in /run/current-system
Date: Mon, 11 May 2026 15:03:39 +0000
Message-ID: <519051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519051
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 1.12.0, fuzzel no longer looks for icons in the pixmaps sub-directory of each XDG data dir[^1][^2].

This commit appends /run/current-system/sw/share/pixmaps to the list of searched directories, so that NixOS' pixmaps icons can be displayed along with the ones from non-NixOS distros.

---

Demo:
```console
$ ls -l /run/current-system/sw/share/pixmaps/
[...] proton-vpn-logo.svg -> /nix/store/4hq5h8jcrq82r12fa7cz9jp2nhgy60bk-proton-vpn-4.15.3/share/pixmaps/proton-vpn-logo.svg
```
https://github.com/user-attachments/assets/66211906-fe22-4807-83f4-1c856aada096

[^1]: https://codeberg.org/dnkl/fuzzel/commit/e071a61937234e27af20b06170d0c36a67d3203d
[^2]: https://codeberg.org/dnkl/fuzzel/commit/07d77fd0ffce39c81fd315b7db4ac79fb5ecf356

---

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519051
base-commit: 6443f9dfb27aa6defabd6104784332020a319af1

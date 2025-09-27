From: "lucaSartore" <lucaSartore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libmysqlclient: move .so to /lib folder for compatibility with nix-ld
Date: Sat, 27 Sep 2025 09:57:26 +0000
Message-ID: <446597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446597
X-GitHub-Login: lucaSartore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## libmysqlclient: move `.so` to `/lib` for nix-ld compatibility

I recently ran into an issue running an unpatched binary that required `libmariadb.so.3`.
Normally, this can be resolved by using [nix-ld](https://github.com/nix-community/nix-ld) when a patched binary isn’t available.

The problem was that `libmysqlclient` installs its shared objects under `lib/mysql` and `lib/mariadb`, while `nix-ld` expects them directly under `lib`.

This change adds symbolic links in `lib` so that `nix-ld` can locate the libraries correctly.

This is my first contribution to nixpkgs, so please let me know if anything needs adjustment. I’m happy to learn and improve.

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
  NOTE:  I tryed running nixpkgs-review, but my pc runs out of ram...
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
GitHub: https://github.com/NixOS/nixpkgs/pull/446597
base-commit: cd57a7125df4fc594f1e295920141994848c98f7

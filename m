From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Wed, 25 Mar 2026 13:39:55 +0000
Message-ID: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds glycin-thumbnailer, a component of [glycin](https://gitlab.gnome.org/GNOME/glycin) that hasn't been packaged yet. It provides thumbnailers for the image formats supported by [glycin-loaders](https://gitlab.gnome.org/GNOME/glycin/-/tree/main/glycin-loaders).

The necessary `.thumbnailer` files are currently installed by the glycin-loaders component, but it's not clear to me why upstream made that choice. These `.thumbnailer` files require the thumbnailer executable they reference to exist, but this excutable is not installed if the Meson flag `glycin-thumbnailer` is set to `false`, which is currently the case. Therefore, the `.thumbnailer` files installed by glycin-loaders are currently not functional.

This PR would change that by

- Not installing the `.thumbnailer` files for glycin-loaders
- Adding glycin-thumbnailer, which builds the required thumbnailer executable, and letting it install the `.thumbnailer` files

This PR also adds a package test for glycin-thumbnailer, which tests the thumbnailer executable on a range of test images. I think that's important because failing thumbnailers are usually not something you immediately notice.

The thumbnailer executable in `$out/bin` can be tested on files of the respective formats using variations of the following command:
```bash
glycin-thumbnailer -i file://<input_file> -o <output_file> -s <size>
```
If you test the thumbnailer directly in a file manager, make sure to clear your thumbnail cache first.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503377
base-commit: 56c315f08829fa61c48320e4e4371ef4177d1e5a

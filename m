From: "7591yj" <7591yj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gexiv2_0_16: init at 0.16.0
Date: Sun, 22 Mar 2026 12:29:56 +0000
Message-ID: <502190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502190
X-GitHub-Login: 7591yj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://gitlab.gnome.org/GNOME/gexiv2/-/blob/master/NEWS

This PR adds a new package alongside `gexiv2` (0.14.x) due to API break, as suggested in #501263
The `pkgconfig` file changed from `gexiv2.pc` to `gexiv2-0.16.pc`, breaking downstream reverse dependencies

Packaging changes from `gexiv2`:
- switched doc toolchain from `gtk-doc`/`docbook-xsl-nons`/`docbook_xml_dtd_43` to `gi-docgen`
- fixed library symlink name in `preCheck` to match new SONAME (`libgexiv2-0.16.so.4`)
- added `GI_TYPELIB_PATH` export in `preCheck`
- added `postFixup` to correctly place docs into `$devdoc`

verified `.pc` file (`gexiv2-0.16.pc`) and `.so` present in output.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502190
base-commit: 0009d960acfb7692d013e965a658d33223057b65

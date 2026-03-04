From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qman: init at 1.5.1
Date: Wed, 04 Mar 2026 00:38:32 +0000
Message-ID: <496407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496407
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qman calls itself "A more modern man page viewer for our terminals". Details available at https://github.com/plp13/qman.

The default qman install process installs a sample config file at `/etc/xdg/qman/qman.conf` and a set of theme files at `/etc/xdg/qman/themes/`. This derivation changes this so the themes are installed into `$out/share/config/qman/themes/` and the sample config file is removed entirely. Reading the qman source, it will check `/etc/xdg/qman/qman.conf` for a global config file even with the `configdir` changed like this.

qman itself has support for mandb, mandoc, freebsd, and darwin man formats (controlled through the config file). I've altered the default paths for man/apropos/whatis to point at the `man` package, which appears to be mandb, which is also the default format that qman expects in the absence of configuration. I tested this on darwin, where `qman` worked fine without any configuration. I have not tested qman on any other platform, though I did build it for aarch64-linux using a remote builder.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`. (tested on darwin, but not linux)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/496407
base-commit: dd2fd7126724f04ab4796304106d47fe15113360

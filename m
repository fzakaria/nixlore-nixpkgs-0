From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qbittorrent: drop GUI and build-only runtime dependencies from -nox
Date: Mon, 07 Dec 2026 09:21:36 +0000
Message-ID: <598671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598671
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbittorrent-nox currently bundles desktop dependencies in the closure. This PR puts these dependencies after `guiSupport` guards.

I have been using this for a few days with my `qbittorrent-nox` deployment.

Some comparison on `x86_64-linux`:

| Attribute | Before | After | Delta | Removed direct references |
| --- | ---: | ---: | ---: | --- |
| `qbittorrent-nox` | 835.9 MiB | 602.4 MiB | -233.5 MiB | `gtk+3`, `librsvg`, `gsettings-desktop-schemas`, `dconf`, `qtsvg`, `qttools`, `qtdeclarative` |
| `qbittorrent` | 847.3 MiB | 818.0 MiB | -29.3 MiB | `qttools` |
| `qbittorrent-enhanced` | 846.1 MiB | 816.8 MiB | -29.3 MiB | `qttools` |
| `qbittorrent-enhanced-nox` | 834.9 MiB | 601.4 MiB | -233.5 MiB | `gtk+3`, `librsvg`, `gsettings-desktop-schemas`, `dconf`, `qtsvg`, `qttools`, `qtdeclarative` |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598671
base-commit: 4fd56b20bc3bdcfd0a14163ee48e71644e63c0b4
